# homebrew-tap

Homebrew tap for CLI tools and macOS apps.

All formulae and casks are Apple Silicon (arm64) only; Intel Macs are not supported.

## Tap

```bash
brew tap ernilambar/tap
brew trust ernilambar/tap
```

## Formulae

| Formula | Version | Description |
|---------|---------|-------------|
| [depknot](https://github.com/ernilambar/depknot) | 0.1.1 | Dependency update advisor for Composer, npm, and pnpm. |
| [domradar](https://github.com/ernilambar/domradar) | 1.0.2 | CLI tool to check domain name availability. |
| [epfix](https://github.com/ernilambar/epfix) | 0.1.4 | Fix episode names in place. |
| [eyep](https://github.com/ernilambar/eyep) | 1.3.0 | Inspect geographical and network details for an IP address or local machine. |
| [glot](https://github.com/ernilambar/glot-cli) | 2.0.0 | CLI tool for translating WordPress `.po` files using any OpenAI-compatible backend. |
| [hutch](https://github.com/ernilambar/hutch) | 0.1.4 | Turn a GitHub pull request into a local review bundle and an agent-ready prompt. |
| [komit](https://github.com/ernilambar/komit) | 0.1.18 | AI commit messages from your staged diff. |
| [skycast](https://github.com/ernilambar/skycast) | 1.1.0 | Terminal weather app. |
| [uplet](https://github.com/ernilambar/uplet) | 1.0.1 | Checks if a URL is up and the page actually exists, not just a soft 404. |
| [wxbot](https://github.com/ernilambar/wxbot) | 0.3.4 | AI weather assistant in your terminal. |
| [zaid](https://github.com/ernilambar/zaid) | 3.0.5 | AI-powered CLI toolkit. |

## Casks

| Cask | Version | Description |
|------|---------|-------------|
| [chatmio](https://github.com/ernilambar/chatmio) | 0.1.4 | Desktop client for OpenAI-compatible chat APIs. |
| [heycast](https://github.com/ernilambar/heycast) | 0.2.11 | Keyboard-driven launcher palette. |
| [kaze](https://github.com/ernilambar/kaze) | 0.1.12 | Lightweight code and plain text editor. |
| [mitika](https://github.com/ernilambar/mitika) | 0.1.1 | Nepali date and calendar in the menu bar. |
| [stade](https://github.com/ernilambar/stade) | 0.1.1 | Run background scripts as launch agents. |
| [teak](https://github.com/ernilambar/teak) | 0.2.10 | Fast, lightweight text editor. |
| [termiz](https://github.com/ernilambar/termiz) | 0.1.2 | Clean, configurable terminal. |
| [verdy](https://github.com/ernilambar/verdy) | 0.1.1 | Fixes your grammar fast and makes your writing better. |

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
