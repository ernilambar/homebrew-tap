# homebrew-tap

## Exec helpers

The `bin/` directory contains helper scripts for managing formulae and casks:

- `bin/add-formula <name> <owner/repo> <version> <desc>` — Creates a new formula from a GitHub release. Fetches asset hashes (from GitHub digests or by downloading), detects the repo license, and writes `Formula/<name>.rb` from the standard template. Formulae are arm64-only: top-level `url`/`sha256` for the `<name>-darwin-arm64` asset plus `depends_on arch: :arm64` and `depends_on :macos`. Never wrap `url` in `on_macos`/`on_arm` — `brew tap` validates every OS/arch and rejects a formula with no URL on any of them.
- `bin/release-formula <formula> <new_version>` — Bumps an existing formula to a new version. Downloads each release asset to a temp directory, hashes it, and rewrites the version/url/sha256 fields in place. Rewrites every `url`/`sha256` pair it finds; the version line is optional (falls back to the URL tag).
- `bin/release-cask <cask> <new_version>` — Bumps an existing cask in `Casks/` to a new version. Downloads the release asset, hashes it, and rewrites the version/sha256 fields in place. Requires a single `version`/`sha256` pair and a `url` that interpolates `#{version}`.
- `bin/add-cask <name> <owner/repo> <version> <desc> [min_macos]` — Creates a new cask from a GitHub release. Downloads the `*-macos-arm64.zip` asset, hashes it, reads the app name and `LSMinimumSystemVersion` from the bundle inside, and writes `Casks/<name>.rb` from the standard template. Leaves a TODO where `zap trash:` goes. `min_macos` is only needed when the bundle's minimum macOS cannot be read.
- `bin/update-readme-version <formula|cask> <name> <version>` — Updates the Version cell for that row in `README.md`. Warns and skips if the row is missing; aborts on a malformed row.

The four release/add scripts strip a leading `v` from the version argument, and `update-readme-version` accepts one too. The release/add scripts exit non-zero if `brew style` fails; `add-cask`, `release-cask` and `release-formula` abort if a downloaded file's sha256 differs from GitHub's published digest.

## Automated bumps

`.github/workflows/bump.yml` runs `bin/release-formula` (or `bin/release-cask` with `kind=cask`) on `workflow_dispatch`, updates the matching version in `README.md`, and pushes a `Bump <name> to <version>` commit to `main`. Project release workflows trigger it with `gh workflow run bump.yml --repo ernilambar/homebrew-tap -f formula=<name> -f version=<version>`, using a fine-grained PAT (`HOMEBREW_TAP_TOKEN`, Actions: read and write on this repo only). It only updates existing files; adding a formula or cask stays manual (`bin/add-*`). See docs/development.md#automated-releases.

## Commit messages

Never add `Co-Authored-By:` trailers, or any attribution to AI assistants or third parties, to commit messages in this repo. GitHub credits `Co-Authored-By` addresses as co-authors and lists them in the repository's Contributors sidebar.

A plain subject line (and body, when useful) is enough. No trailers, no `Generated with ...` footers.

## SHA256 for prebuilt binaries

**Never compute sha256 by piping curl to shasum.** curl decompresses HTTP transport encoding on the fly, which can differ from what Homebrew writes to disk.

Always download to a file first:

```bash
curl -sLo /tmp/binary-name "https://github.com/OWNER/REPO/releases/download/vTAG/darwin-arm64"
shasum -a 256 /tmp/binary-name
```

Or use `brew fetch` after setting the formula url/sha256 to a placeholder — Homebrew will report the correct hash in the error output.
