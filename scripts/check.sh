#!/bin/bash
# Single verify entry point.
#   scripts/check.sh          full: WordChainKit tests with the generated dictionary + simulator-free app build check
#   scripts/check.sh --fast   WordChainKit tests only (no simulator, no network)
set -eu
cd "$(dirname "$0")/.."

heavy() { local h="$HOME/.agents/bin/heavy"; if [ -x "$h" ]; then "$h" "$@"; else shift; [ "${1-}" = -- ] && shift; "$@"; fi; }

FAST=0
case "${1-}" in
  "") ;;
  --fast) FAST=1 ;;
  *) echo "usage: scripts/check.sh [--fast]" >&2; exit 2 ;;
esac

trap 'rc=$?; if [ "$rc" -eq 0 ]; then echo "GATE: PASS"; else echo "GATE: FAIL"; fi' EXIT

ROOT="$PWD"
echo "==> WordChainKit swift test (WORD_CHAIN_CONTENT_DIR=content/data)"
WORD_CHAIN_CONTENT_DIR="$ROOT/content/data" swift test --package-path app/WordChainKit

if [ "$FAST" -eq 0 ]; then
  echo "==> python3 -m unittest content/tests"
  python3 -m unittest discover -s content/tests -v
  echo "==> xcodegen + simulator build"
  (cd app && xcodegen generate >/dev/null)
  heavy xcode -- xcodebuild build -project app/InfinityWordChain.xcodeproj -scheme InfinityWordChain \
    -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO
fi
