# homebrew-tap

Homebrew tap for CLI tools and macOS apps.

All formulae and casks are Apple Silicon (arm64) only; Intel Macs are not supported.

## Tap

```bash
brew tap ernilambar/tap
brew trust ernilambar/tap
```

## Formulae

| Formula | Description |
|---------|-------------|
| [depknot](https://github.com/ernilambar/depknot) | Dependency update advisor for Composer, npm, and pnpm. |
| [domradar](https://github.com/ernilambar/domradar) | CLI tool to check domain name availability. |
| [epfix](https://github.com/ernilambar/epfix) | Fix episode names in place. |
| [eyep](https://github.com/ernilambar/eyep) | Inspect geographical and network details for an IP address or local machine. |
| [glot](https://github.com/ernilambar/glot-cli) | CLI tool for translating WordPress `.po` files using any OpenAI-compatible backend. |
| [hutch](https://github.com/ernilambar/hutch) | Turn a GitHub pull request into a local review bundle and an agent-ready prompt. |
| [komit](https://github.com/ernilambar/komit) | AI commit messages from your staged diff. |
| [skycast](https://github.com/ernilambar/skycast) | Terminal weather app. |
| [uplet](https://github.com/ernilambar/uplet) | Checks if a URL is up and the page actually exists, not just a soft 404. |
| [wxbot](https://github.com/ernilambar/wxbot) | AI weather assistant in your terminal. |
| [zaid](https://github.com/ernilambar/zaid) | AI-powered CLI toolkit. |

## Casks

| Cask | Description |
|------|-------------|
| [chatmio](https://github.com/ernilambar/chatmio) | Desktop client for OpenAI-compatible chat APIs. |
| [heycast](https://github.com/ernilambar/heycast) | Keyboard-driven launcher palette. |
| [kaze](https://github.com/ernilambar/kaze) | Lightweight code and plain text editor. |
| [stade](https://github.com/ernilambar/stade) | Run background scripts as launch agents. |
| [teak](https://github.com/ernilambar/teak) | Fast, lightweight text editor. |
| [termiz](https://github.com/ernilambar/termiz) | Clean, configurable terminal. |
| [verdy](https://github.com/ernilambar/verdy) | Fixes your grammar fast and makes your writing better. |

A plain `brew uninstall --cask <name>` leaves app settings alone. Adding `--zap`
removes them too. For editors such as [kaze](https://github.com/ernilambar/kaze)
that includes hand-edited config (`~/Library/Application Support/Kaze`:
`settings.json`, `keybindings.json`, `themes/`), and kaze has no settings sync,
so back that folder up before zapping.

## Install

```bash
brew install ernilambar/tap/glot
brew install --cask ernilambar/tap/teak
```

## Development

See [docs/development.md](docs/development.md) for the release workflow and for adding or bumping a formula or cask.
