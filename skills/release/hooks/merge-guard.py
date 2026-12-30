#!/usr/bin/env python3
"""Deny raw PR merges so they go through the release skill's merge-pr.sh.

Agents merged approved PRs with a bare `gh pr merge` and skipped the release
skill's issue and review gates (#985). This pre-tool-use hook denies a shell
command that runs `gh pr merge` or `gh api .../pulls/N/merge` and names the
release step to resume. merge-pr.sh runs gh as a subprocess, which no hook
sees, so the scripted path is unaffected. It matches command text, which
catches forgetting, not deliberate evasion.

stdin : one hook JSON object with `tool_name` and `tool_input`.
stdout: nothing.
stderr: the denial reason, or a diagnostic when the input is unreadable.
exit  : 2 to deny; 0 to allow, including on unreadable input, so a broken
        hook never blocks every tool call.
"""
import json
import re
import sys

# A merge at a command position: line start or after ; & | ( ` $( and
# optional VAR=value prefixes. Text inside quotes or a pattern argument does
# not sit at a command position.
_PREFIX = r"(?:^|[;&|(`]|\$\()\s*(?:[A-Za-z_][A-Za-z0-9_]*=\S*\s+)*"
MERGE = re.compile(
    _PREFIX + r"gh\s+(?:pr\s+merge\b(?P<args>[^;&|\n]*)"
    r"|api\b[^;&|\n]*?pulls/(?P<api_pr>\d+)/merge\b)",
    re.MULTILINE,
)
# A here-document body: from the line after `<<TAG` to the line holding TAG.
HEREDOC = re.compile(
    r"<<-?\s*(['\"]?)([A-Za-z_][A-Za-z0-9_]*)\1[^\n]*\n.*?^\s*\2\s*$",
    re.MULTILINE | re.DOTALL,
)
# Tools whose `command` field carries a patch or file text, not a shell command.
NON_SHELL_TOOLS = {"apply_patch"}


def commands(payload):
    """Shell command strings in the tool input."""
    if payload.get("tool_name") in NON_SHELL_TOOLS:
        return []
    tool_input = payload.get("tool_input")
    if not isinstance(tool_input, dict):
        return []
    return [v for k, v in tool_input.items()
            if isinstance(v, str) and "command" in k.lower()]


def expanded_heredocs(text):
    """Unquoted here-document bodies that hold a command substitution.

    The shell runs those, and parsing them is not worth it, so the guard
    checks them unchanged, as it did before blanking (conservative).
    """
    return [m.group(0) for m in HEREDOC.finditer(text)
            if not m.group(1) and ("$(" in m.group(0) or "`" in m.group(0))]


def code_only(text):
    """`text` without data: here-document text, quoted text and comments are blanked.

    A multi-line argument such as an issue body otherwise puts its lines at a
    line start. Command substitutions in double quotes still run, so they stay.
    """
    text = HEREDOC.sub(lambda m: m.group(0).split("\n", 1)[0], text)
    out, quote, i = [], "", 0
    while i < len(text):
        char = text[i]
        if quote == "'":
            if char == "'":
                quote = ""
                out.append(char)
            else:
                out.append(" ")
        elif quote == '"':
            if char == "\\" and i + 1 < len(text):
                out.append("  ")
                i += 1
            else:
                if char == '"':
                    quote = ""
                out.append(" " if char == "\n" else char)
        elif char == "\\":
            out.append("  ")
            i += 1
        elif char == "#" and (i == 0 or text[i - 1] in " \t\n;&|("):
            end = text.find("\n", i)
            end = len(text) if end < 0 else end
            out.append(" " * (end - i))
            i = end
            continue
        else:
            if char in "'\"":
                quote = char
            out.append(char)
        i += 1
    return "".join(out)


def merge_target(text):
    """The PR number or '' for a raw merge in `text`; None when there is none."""
    match = None
    for part in (code_only(text), *expanded_heredocs(text)):
        match = MERGE.search(part)
        if match:
            break
    if not match:
        return None
    if match.group("api_pr"):
        return match.group("api_pr")
    number = re.search(r"(?:^|\s)#?(\d+)\b", match.group("args") or "")
    return number.group(1) if number else ""


def main():
    try:
        payload = json.load(sys.stdin)
    except (json.JSONDecodeError, UnicodeDecodeError) as error:
        print(f"merge guard: unreadable hook input ({error}); allowing", file=sys.stderr)
        return 0
    if not isinstance(payload, dict):
        return 0
    for text in commands(payload):
        pr = merge_target(text)
        if pr is None:
            continue
        target = f"PR #{pr}" if pr else "the PR"
        print(
            f"Merges go through the release skill. Re-invoke it for {target} and "
            "continue at Steps 5-7: save the ready watch snapshot, read all its "
            "feedback, then merge with skills/release/merge-pr.sh <owner> "
            "<repo> <pr> <snapshot-file>.",
            file=sys.stderr,
        )
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
