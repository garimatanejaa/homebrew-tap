# garimatanejaa/tap

Homebrew formulae and casks for my tools.

    brew tap garimatanejaa/tap

| Name | Type | Install | What |
|---|---|---|---|
| [pocket-box](https://github.com/garimatanejaa/pocket-box) | formula | `brew install garimatanejaa/tap/pocket-box` | Tiny terminal games + pets to play while your coding agent works |
| [owlery](https://github.com/garimatanejaa/owlery) | formula | `brew install garimatanejaa/tap/owlery` | News in your Claude Code and Codex status line, to read while they work |
| [quell](https://github.com/garimatanejaa/quell) | cask | `brew install --cask garimatanejaa/tap/quell` | Turn noisy logs into patterns your coding agent can debug with |

Update with `brew upgrade pocket-box owlery` or `brew upgrade --cask quell`.

## How updates land

- **pocket-box and owlery:** `bump.yml` runs hourly and updates their files in `Formula/` to the latest release, from npm for pocket-box and from GitHub releases for owlery. `test.yml` installs them on macOS after every change.
- **quell:** each `v*` tag on the quell repo runs GoReleaser, which builds the binaries and pushes `Casks/quell.rb` here. Don't edit that file by hand: the next release overwrites it.
