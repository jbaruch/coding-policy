"""Select fleet review installs and limitations from one captured Git commit."""

import json
import os
import re
import subprocess
import sys
import unicodedata


ROOT = "tessl.json"
LIST = ".github/fleet-review-manifests"
NUMBER = r"(?:0|[1-9][0-9]*)"
PRE = rf"(?:{NUMBER}|[0-9]*[A-Za-z-][0-9A-Za-z-]*)"
BUILD = r"[0-9A-Za-z-]+"
SEMVER = re.compile(rf"{NUMBER}\.{NUMBER}\.{NUMBER}(?:-{PRE}(?:\.{PRE})*)?(?:\+{BUILD}(?:\.{BUILD})*)?")


class ManifestError(ValueError):
    """Committed configuration needs repair."""


def git(command: str, *args: str) -> bytes:
    try:
        result = subprocess.run(["git", command, *args], capture_output=True, check=False)
    except OSError:
        sys.exit("error: cannot run Git to read review manifests — restore Git and rerun the review")
    if result.returncode:
        sys.exit(f"error: git {command} failed while reading review manifests — restore the fetched objects and rerun")
    return result.stdout


def blob(commit: str, path: str) -> bytes | None:
    entry = git("ls-tree", "--full-tree", "--format=%(objectmode) %(objectname)", commit, "--", path)
    if not entry:
        return None
    mode, oid = entry.split()
    if mode not in (b"100644", b"100755"):
        raise ManifestError("use a regular committed file")
    return git("cat-file", "blob", oid.decode("ascii"))


def unique_object(pairs: list) -> dict:
    result = dict(pairs)
    if len(result) != len(pairs):
        raise ValueError("duplicate JSON key")
    return result


def invalid_constant(_value: str) -> None:
    raise ValueError("invalid JSON literal")


def dependencies(data: bytes) -> dict:
    message = "declare one JSON object with a valid dependencies map"
    try:
        doc = json.loads(data.decode("utf-8"), object_pairs_hook=unique_object, parse_constant=invalid_constant)
    except (ValueError, RecursionError):
        raise ManifestError(message) from None
    deps = doc.get("dependencies", {}) if isinstance(doc, dict) else None
    if not isinstance(deps, dict):
        raise ManifestError(message)
    for name, record in deps.items():
        if (not re.fullmatch(r"[A-Za-z0-9._-]+/[A-Za-z0-9._-]+", name)
                or name.startswith("-") or any(part in (".", "..") for part in name.split("/"))
                or not isinstance(record, dict) or not record or record.keys() - {"version", "source"}
                or not all(isinstance(value, str) and value
                           and all(unicodedata.category(char) != "Cc" for char in value)
                           for value in record.values())):
            raise ManifestError(message)
    return deps


def acr_dependencies(base: str) -> list:
    body = blob(base, "agents.yaml")
    if body is None:
        return []
    decoder = os.environ.get("ACR_METADATA_DECODER", "")
    if not os.path.isabs(decoder):
        sys.exit("error: build the central ACR metadata decoder before selecting dependencies")
    try:
        result = subprocess.run([decoder, "dependencies"], input=body, capture_output=True)
    except OSError:
        sys.exit("error: restore the central ACR metadata decoder and rerun")
    if result.returncode == 2:
        raise ManifestError("repair the committed ACR project declaration")
    if result.returncode:
        sys.exit("error: the central ACR metadata decoder failed; rebuild it and rerun")
    return json.loads(result.stdout) or []


def selection(base: str, head: str) -> dict:
    limitations = []
    manifests = {ROOT: ROOT}
    try:
        listing = blob(base, LIST)
    except ManifestError as error:
        limitations.append(f"{LIST}: {error} on the base.")
        listing = None
    for number, raw in enumerate(listing.split(b"\n") if listing is not None else (), 1):
        location = f"{LIST} line {number}"
        entry = raw.strip()
        if b"\0" not in raw and (not entry or entry.startswith(b"#")):
            continue
        if (not re.fullmatch(rb"[A-Za-z0-9._/-]+", entry)
                or any(part in (b"", b".", b"..") for part in entry.split(b"/"))):
            limitations.append(f"{location}: use a repository-relative path such as tessl-workspace/tessl.json.")
            continue
        manifests.setdefault(entry.decode("ascii"), location)

    installs = {}
    conflicts = set()
    for path, location in manifests.items():
        try:
            data = blob(base, path)
            if data is None:
                if path != ROOT:
                    limitations.append(f"{location}: the listed manifest is missing on the base; commit it there.")
                continue
            deps = dependencies(data)
        except ManifestError as error:
            if path == ROOT:
                try:
                    if not git("diff", "--name-only", f"{base}...{head}", "--", ROOT):
                        raise error
                    repaired = blob(head, ROOT)
                    if repaired is not None:
                        dependencies(repaired)
                except ManifestError as repair_error:
                    sys.exit(f"error: could not parse dependencies from base {ROOT} — {repair_error}. "
                             f"Commit a valid replacement or delete {ROOT} before reviewing.")
                limitations.append(f"The base {ROOT} was unusable and was omitted for this repair review.")
            else:
                limitations.append(f"{location}: {error} on the base.")
            continue
        for name, record in sorted(deps.items()):
            if "source" in record:
                limitations.append(f"{location}, {name}: declare a registry version in place of source.")
                continue
            version = record["version"]
            if name == "jbaruch/nanoclaw-core" and not (version == "latest" or SEMVER.fullmatch(version)):
                # Any declared version enrolls Core; an empty spec selects the materializer's fallback pin.
                spec = ""
            elif version == "latest" and name.startswith("jbaruch/"):
                spec = name
            elif SEMVER.fullmatch(version):
                spec = f"{name}@{version}"
            else:
                limitations.append(f"{location}, {name}: declare an exact SemVer such as 1.2.3.")
                continue
            # The reviewer installs coding-policy separately.
            if name.lower() == "jbaruch/coding-policy":
                continue
            if name == "jbaruch/nanoclaw-core" and installs.setdefault(name, spec) != spec:
                # Disagreeing manifests keep Core enrolled under the fallback pin.
                if name not in conflicts:
                    conflicts.add(name)
                    limitations.append(f"{location}, {name}: conflicting versions; reviewing with the fallback Core pin.")
                installs[name] = ""
                continue
            if installs.setdefault(name, spec) != spec and name not in conflicts:
                conflicts.add(name)
                limitations.append(f"{location}, {name}: conflicting versions; use one pin across base manifests.")
    try:
        declarations = acr_dependencies(base)
    except ManifestError as error:
        limitations.append(f"agents.yaml: {error} on the base.")
        declarations = []

    acr = {}
    for index, entry in enumerate(declarations, 1):
        source, requested = entry["source"], entry["requested"]
        if not re.fullmatch(r"github:[a-z0-9](?:[a-z0-9-]{0,37}[a-z0-9])?/"
                            r"[a-z0-9](?:[a-z0-9._-]{0,98}[a-z0-9])?", source):
            limitations.append(f"agents.yaml dependency {index}: use a canonical GitHub source.")
            continue
        name = source.removeprefix("github:")
        if name == "jbaruch/coding-policy" or (name == "jbaruch/nanoclaw-core" and name in installs):
            continue  # The reviewer owns mandatory Coding Policy and legacy Core enrollment.
        if (not entry["plain"] or not (SEMVER.fullmatch(requested.removeprefix("v"))
                or re.fullmatch(r"[0-9a-fA-F]{7,40}", requested)
                or (name.startswith("jbaruch/") and requested == "latest"))):
            limitations.append(f"agents.yaml, {name}: use a GitHub release or commit pin, or first-party latest, without overrides.")
            acr[name] = None
            continue
        if acr.setdefault(name, requested) != requested:
            acr[name] = None
            limitations.append(f"agents.yaml, {name}: conflicting requests; select one base pin.")

    # Prefer ACR for equivalent declarations. Conflicts authorize neither copy.
    for legacy, spec in list(installs.items()):
        name = legacy.lower()
        if name not in acr:
            continue
        del installs[legacy]
        legacy_request = "latest" if spec == legacy else spec.split("@", 1)[1]
        request = acr[name]
        if request and (legacy in conflicts or request.removeprefix("v") != legacy_request):
            limitations.append(f"{name}: conflicting base declarations; align the ACR and Tessl requests.")
            acr[name] = None
    return {
        "acr": [[name, request] for name, request in acr.items() if request],
        "installs": [[name, spec] for name, spec in installs.items()
                     if name not in conflicts or name == "jbaruch/nanoclaw-core"],
        "limitations": limitations,
    }


if __name__ == "__main__":
    print(json.dumps(selection(sys.argv[1], sys.argv[2])))
