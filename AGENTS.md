# infinity-word-chain-public

무한끝말잇기 (Infinity Word Chain), an offline Korean word-chain game for iPhone (SwiftUI, iOS 18+). Public GitHub repo (`mhju0/infinity-word-chain`).

Execution: LOCAL

## Layout
- `app/WordChainKit` is the game rules, opponent and pacing as a Swift package.
- `app/InfinityWordChain` is the SwiftUI app; `app/project.yml` is the XcodeGen spec (the `.xcodeproj` and `Info.plist` are generated and git-ignored).
- `app/InfinityWordChainUITests` is the UI test target.
- `content/` is the dictionary pipeline, bundled data (`content/data/`) and validation tests.
- `docs/` holds pacing notes and README screenshots; `.github/workflows/ci.yml` is the CI.

## Commands
- Generate project: `cd app && xcodegen generate`
- Rules tests: `WORD_CHAIN_CONTENT_DIR="$PWD/content/data" swift test --package-path app/WordChainKit`
- Dictionary tests: `python3 -m unittest discover -s content/tests -v`

## Verify
- `scripts/check.sh` (full) and `scripts/check.sh --fast` (WordChainKit tests only, no simulator); ends with `GATE: PASS`.
- CI (`ci.yml`) runs the same steps on macos-26.
- Xcode builds/tests and simulator boots via `~/.agents/bin/heavy xcode -- <cmd>`; one simulator at a time; never the user's own simulators.

## Gotchas
- The repo is public: no private context, personal data, or secrets in tracked files.
- The dictionary is a beta snapshot with proper-name and sensitive-homograph review open; do not call it release-reviewed.
- Pretendard fonts and NIKL dictionary data carry licenses/credits (`app/InfinityWordChain/Fonts/OFL.txt`, `content/data/DictionaryCredits.txt`).

## Docs
- `README.md`, `content/README.md` (dictionary methodology), `docs/ADAPTIVE_PACING_FOLLOWUP.md`
