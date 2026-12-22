#!/usr/bin/env python3
"""Move Casks/claude-code.rb to the latest Claude Code release.

Prints the new version when the cask changed, and nothing when it is current.
"""
import json
import re
import sys
import urllib.request

BASE = "https://downloads.claude.ai/claude-code-releases"
PLATFORMS = {
    "arm": "darwin-arm64",
    "x86_64": "darwin-x64",
    "arm64_linux": "linux-arm64",
    "x86_64_linux": "linux-x64",
}


def fetch(url):
    with urllib.request.urlopen(url, timeout=30) as response:
        return response.read().decode()


def main(path):
    cask = open(path).read()
    current = re.search(r'^  version "([^"]+)"$', cask, re.M)[1]
    latest = fetch(f"{BASE}/latest").strip()
    if not re.fullmatch(r"\d+(\.\d+)+", latest):
        sys.exit(f"unexpected latest version: {latest!r}")
    if latest == current:
        return
    manifest = json.loads(fetch(f"{BASE}/{latest}/manifest.json"))
    if manifest.get("version") != latest:
        sys.exit(f"manifest version {manifest.get('version')!r} is not {latest}")
    cask = cask.replace(f'version "{current}"', f'version "{latest}"', 1)
    for key, platform in PLATFORMS.items():
        checksum = manifest["platforms"][platform]["checksum"]
        if not re.fullmatch(r"[0-9a-f]{64}", checksum):
            sys.exit(f"bad checksum for {platform}: {checksum!r}")
        cask, count = re.subn(rf'(\b{key}:\s+)"[0-9a-f]{{64}}"', rf'\g<1>"{checksum}"', cask)
        if count != 1:
            sys.exit(f"found {count} sha256 entries for {key}")
    open(path, "w").write(cask)
    print(latest)


main(sys.argv[1])
