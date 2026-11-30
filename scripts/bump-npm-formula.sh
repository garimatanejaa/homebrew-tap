#!/usr/bin/env bash
# Point an npm-backed formula at the newest release on npm.
#   scripts/bump-npm-formula.sh Formula/pocket-box.rb pocket-box
# Prints what it did; leaves the file untouched when already current.
set -euo pipefail
FORMULA="${1:?formula file}"
PKG="${2:?npm package}"

LATEST="$(curl -fsSL "https://registry.npmjs.org/${PKG}/latest" | python3 -c 'import json,sys; print(json.load(sys.stdin)["version"])')"
CURRENT="$(sed -nE "s|.*/-/${PKG}-([^\"]+)\\.tgz\".*|\\1|p" "$FORMULA")"

if [[ "$LATEST" == *-* ]]; then echo "${PKG}: skipping prerelease ${LATEST}"; exit 0; fi
if [[ "$LATEST" == "$CURRENT" ]]; then echo "${PKG}: up to date (${CURRENT})"; exit 0; fi

URL="https://registry.npmjs.org/${PKG}/-/${PKG}-${LATEST}.tgz"
SHA="$(curl -fsSL "$URL" | shasum -a 256 | cut -d' ' -f1)" # fails (and retries next run) until npm's CDN has it
sed -i.bak -E "s|^  url \".*\"|  url \"${URL}\"|; s|^  sha256 \".*\"|  sha256 \"${SHA}\"|" "$FORMULA"
rm -f "$FORMULA.bak"
echo "${PKG}: ${CURRENT} -> ${LATEST}"
