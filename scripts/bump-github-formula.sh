#!/usr/bin/env bash
# Point a formula at the newest GitHub release of its repo.
#   scripts/bump-github-formula.sh Formula/owlery.rb garimatanejaa/owlery
# Prints what it did; leaves the file untouched when already current.
set -euo pipefail
FORMULA="${1:?formula file}"
REPO="${2:?owner/repo}"
NAME="${REPO#*/}"

# releases/latest redirects to the newest release (never a prerelease), with no API rate limit.
PAGE="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/${REPO}/releases/latest")"
LATEST="${PAGE##*/tag/v}"
if [[ ! "$LATEST" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then echo "${NAME}: no release like v1.2.3 found (${PAGE})" >&2; exit 1; fi
CURRENT="$(sed -nE 's|.*/refs/tags/v([^"]+)\.tar\.gz".*|\1|p' "$FORMULA")"
if [[ "$LATEST" == "$CURRENT" ]]; then echo "${NAME}: up to date (${CURRENT})"; exit 0; fi

URL="https://github.com/${REPO}/archive/refs/tags/v${LATEST}.tar.gz"
SHA="$(curl -fsSL "$URL" | shasum -a 256 | cut -d' ' -f1)"
sed -i.bak -E "s|^  url \".*\"|  url \"${URL}\"|; s|^  sha256 \".*\"|  sha256 \"${SHA}\"|" "$FORMULA"
rm -f "$FORMULA.bak"
echo "${NAME}: ${CURRENT} -> ${LATEST}"
