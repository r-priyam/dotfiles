#!/usr/bin/env python3
"""Keep the shareable part of ~/.claude/settings.json in this repo.

  claude/settings.py apply   write the repo's keys into ~/.claude/settings.json
  claude/settings.py save    copy those same keys from ~/.claude/settings.json back here

Hooks that rtk and codebase-memory-mcp add themselves are left out of `save`.
Only keys already in claude/settings.json move either way. Everything else in
~/.claude/settings.json (autoMode, remote, ...) stays on this Mac: the repo is
public. To share a new key, add it to claude/settings.json once, then `save`.
"""

import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.join(HERE, "settings.json")
LIVE = os.path.expanduser("~/.claude/settings.json")
OWN_INSTALLER = ("rtk hook", "codebase-memory-mcp")


def own_hooks(hooks):
    kept = {}
    for event, groups in hooks.items():
        for group in groups:
            mine = [
                h
                for h in group["hooks"]
                if not any(name in h.get("command", "") for name in OWN_INSTALLER)
            ]
            if mine:
                kept.setdefault(event, []).append({**group, "hooks": mine})
    return kept


def write(path, data):
    tmp = path + ".tmp"
    with open(tmp, "w") as f:
        f.write(json.dumps(data, indent=2, ensure_ascii=False) + "\n")
    os.replace(tmp, path)  # never leave Claude Code a half-written file


def main():
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    with open(REPO) as f:
        repo = json.load(f)
    try:
        with open(LIVE) as f:
            live = json.load(f)
    except FileNotFoundError:
        live = {}
    if cmd == "apply":
        changed = [k for k in repo if live.get(k) != repo[k]]
        os.makedirs(os.path.dirname(LIVE), exist_ok=True)
        write(LIVE, {**live, **repo})
        print(f"~/.claude/settings.json: {', '.join(changed) or 'already up to date'}")
    elif cmd == "save":
        shared = {k: live[k] for k in repo if k in live}
        if "hooks" in shared:
            shared["hooks"] = own_hooks(shared["hooks"])
        write(REPO, shared)
        print(f"saved {len(shared)} keys to claude/settings.json")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main()
