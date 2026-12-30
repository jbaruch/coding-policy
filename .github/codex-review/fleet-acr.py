"""Materialize fleet ACR authority and validate the detached package before review.

Read the trusted base selection on stdin. Return only selected instruction paths,
immutable identities, limitations and bounded native validation evidence as JSON.
All native projects and state live under the driver-owned scratch directory.
"""

import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile


POLICY = "jbaruch/coding-policy"


class Unavailable(ValueError):
    """The native tool could not establish this evidence."""


def output(command, cwd, env, stdin=subprocess.DEVNULL):
    # A package file inventory or a diagnostic can be large. Bound the bytes
    # decoded into the review process. Only install errors expose a redacted excerpt.
    with tempfile.TemporaryFile(dir=env["TMPDIR"]) as out, tempfile.TemporaryFile(dir=env["TMPDIR"]) as err:
        try:
            proc = subprocess.run(command, cwd=cwd, env=env, stdin=stdin,
                                  stdout=out, stderr=err, timeout=120)
        except (OSError, subprocess.TimeoutExpired) as exc:
            raise Unavailable("restore the pinned tool and its public GitHub access") from exc
        stream = err if proc.returncode else out
        if stream.tell() > 1024 * 1024:
            raise Unavailable("native evidence exceeded the review size limit")
        stream.seek(0)
        try:
            body = json.load(stream)
        except (ValueError, RecursionError) as exc:
            raise Unavailable(f"native tool exited {proc.returncode} without a readable JSON result; "
                              "check the pinned tool, package availability and runner connectivity") from exc
    if not isinstance(body, dict):
        raise Unavailable("the tool returned an unexpected evidence shape")
    return proc.returncode, body


def native_error(body, token):
    """Return acr's own bounded, credential-free error text, or an empty string."""
    error = body.get("error")
    message = error.get("message") if isinstance(error, dict) else None
    if not isinstance(message, str):
        return ""
    if token:
        message = message.replace(token, "[redacted]")
    message = re.sub(r"(?:gh[pousr]_|github_pat_)[A-Za-z0-9_]+", "[redacted]", message)
    message = " ".join(re.sub(r"[^\x20-\x7e]", " ", message).split())
    return message[:300]


def materialize(root, env, name, requested):
    project = root / "providers" / name
    project.mkdir(parents=True)
    source = "github:" + name
    # Anonymous release resolution is limited to 60 requests an hour per shared
    # runner IP. Only the mandatory policy repository is known to be in the installation.
    token = os.environ.get("GH_TOKEN", "")
    rc, body = output(["acr", "install", f"{source}@{requested}", "--agent", "codex", "--freshness", "none",
                       "--non-interactive", "--project", str(project), "--json"], project,
                      {**env, "GH_TOKEN": token} if token and name == POLICY else env)
    match rc, body:
        case 0, {"ok": True, "result": {"dependencies": [dict() as lock]}}:
            version, commit = lock.get("packageVersion"), lock.get("commit")
        case _:
            detail = native_error(body, token) or f"exit {rc}, expected an installation result with one dependency"
            raise Unavailable("check the base request and public package availability"
                              + f" (acr: {detail})")
    if (lock.get("source") != source or lock.get("requested") != requested
            or not isinstance(commit, str) or not re.fullmatch(r"[a-f0-9]{40}", commit)
            or not isinstance(version, str) or not re.fullmatch(r"[0-9A-Za-z.+-]{1,128}", version)):
        raise Unavailable("the installation did not identify the requested package and commit")

    if name == POLICY:
        tag = lock.get("tag")
        if (lock.get("kind") != "release" or tag != requested or tag != "v" + version or
                not re.fullmatch(r"sha256:[a-f0-9]{64}", lock.get("contentHash", ""))):
            raise Unavailable("the mandatory resolution must identify a published release")
        # This ACR version accepts releases without the publisher's metadata.
        # Check the publisher's receipt for the centrally stamped tag.
        try:
            rc, asset = output(["curl", "-qfsSL", "--proto", "=https", "--max-filesize", "1048576",
                                f"https://github.com/{POLICY}/releases/download/{tag}/acr-package.json"], project, env)
        except Unavailable as exc:
            raise Unavailable("check that acr-package.json is published and accessible") from exc
        expected = {"metadataVersion": 1, "name": POLICY, "version": version, "tag": tag,
                    "commit": lock["commit"], "contentHash": lock["contentHash"]}
        if rc or any(asset.get(key) != value for key, value in expected.items()):
            raise Unavailable("restore matching acr-package.json publication evidence")

    # Realize's JSON plan contains every native target, including hooks. Only
    # the instruction host and this single provider's skills belong in review.
    try:
        subprocess.run(["acr", "realize", "--project", str(project), "--agent", "codex", "--json"],
                       cwd=project, env=env, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                       stderr=subprocess.DEVNULL, check=True, timeout=120)
    except (OSError, subprocess.SubprocessError) as exc:
        raise Unavailable("restore the package's Codex realization") from exc
    rules, skills = project / "AGENTS.md", project / ".codex/skills"
    has_rules = rules.is_file() and not rules.is_symlink() and rules.stat().st_size > 0
    has_skills = any(path.is_file() for path in skills.glob("*/SKILL.md"))
    if name == POLICY and not (has_rules and has_skills and any(
            line.startswith(b"### Rule: ") for line in rules.read_bytes().splitlines())):
        raise Unavailable("restore the mandatory Coding Policy rules and skill contracts")
    if not has_rules and not has_skills:
        raise Unavailable("the realization supplied no rules or skill contracts. Check that the provider version "
                          "selected in the base agents.yaml supplies Codex rules or skills, then rerun the review")
    return {"provider": name, "requested": requested, "version": version, "commit": lock["commit"],
            "rules": str(rules) if has_rules else None, "skills": str(skills) if has_skills else None}


def validate(checkout, head, root, env):
    manifest = checkout / "agent-plugin.yaml"
    if not manifest.is_symlink() and not manifest.exists():
        return None
    evidence = {"head": head, "status": "unavailable"}
    if manifest.is_symlink() or not manifest.is_file():
        return evidence
    try:
        rc, result = output(["acr", "validate", str(checkout), "--project", str(root), "--json"], root, env)
    except Unavailable:
        return evidence
    if result.get("command") != "validate":
        return evidence
    match rc, result:
        case 0, {"ok": True, "result": {"valid": True, "name": str(name), "version": str(version), "files": list(files)}}:
            if (re.fullmatch(r"[a-z0-9.-]+/[a-z0-9._-]+", name)
                    and re.fullmatch(r"[A-Za-z0-9.+-]{1,128}", version)):
                evidence.update(status="valid", name=name, version=version, files=len(files))
        case 1, {"ok": False, "error": {"code": str(code)} as error} if re.fullmatch(r"[a-z_]{1,64}", code):
            evidence["code"] = code
            # Only native manifest validation issues have an associated field.
            field = error.get("field")
            if isinstance(field, str) and re.fullmatch(r"[A-Za-z0-9_.\[\]-]{1,128}", field):
                evidence.update(status="invalid", field=field)
    return evidence


def main():
    root, checkout = map(Path, sys.argv[1:3])
    home = root / "home"
    home.mkdir()
    env = {"PATH": os.environ["PATH"], "HOME": str(home), "TMPDIR": str(root),
           "ACR_STATE_HOME": str(root / "state"), "GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_GLOBAL": os.devnull,
           "GIT_TERMINAL_PROMPT": "0"}
    providers, limitations = [], []
    decoder = Path(os.environ.get("ACR_METADATA_DECODER", ""))
    if not decoder.is_absolute():
        sys.exit("error: build the central ACR metadata decoder before selecting mandatory Coding Policy")
    # The normal publisher advances this manifest in the trusted driver checkout.
    try:
        with (Path(__file__).resolve().parents[2] / "agent-plugin.yaml").open("rb") as manifest:
            rc, stamp = output([str(decoder), "central-stamp"], root, env, manifest)
    except (OSError, Unavailable) as exc:
        sys.exit(f"error: cannot read the central Coding Policy release stamp; restore the manifest and decoder: {exc}")
    version = stamp.get("version")
    if (rc or stamp.get("name") != POLICY or not isinstance(version, str)
            or not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version)):
        sys.exit("error: restore the central Coding Policy manifest with its exact published version")
    for name, requested in [(POLICY, "v" + version), *json.load(sys.stdin)["acr"]]:
        try:
            providers.append(materialize(root, env, name, requested))
        except Unavailable as exc:
            if name == POLICY:
                sys.exit(f"error: ACR did not install mandatory {POLICY}@{requested}; no verdict: {exc} and rerun")
            limitations.append(f"ACR authority unavailable for {name}; {exc}.")
    validation = validate(checkout, sys.argv[3], root, env)
    if validation and validation["status"] == "unavailable":
        limitations.append("Exact-head acr validate unavailable; check the validator, committed manifest and Git evidence.")
    print(json.dumps({"providers": providers, "validation": validation, "limitations": limitations}))


if __name__ == "__main__":
    main()
