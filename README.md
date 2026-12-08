# garimatanejaa/tap

Homebrew formulae and casks for my tools.

    brew tap garimatanejaa/tap

| Name | Type | Install | What |
|---|---|---|---|
| [pocket-box](https://github.com/garimatanejaa/pocket-box) | formula | `brew install garimatanejaa/tap/pocket-box` | Tiny terminal games + pets to play while your coding agent works |
| [quell](https://github.com/garimatanejaa/quell) | cask | `brew install --cask garimatanejaa/tap/quell` | Turn noisy logs into patterns your coding agent can debug with |

Update with `brew upgrade pocket-box` or `brew upgrade --cask quell`.

## How updates land

- **pocket-box:** `bump.yml` checks npm hourly and updates `Formula/pocket-box.rb` to the latest release; `test.yml` installs it on macOS after every change.
- **quell:** each `v*` tag on the quell repo runs GoReleaser, which builds the binaries and pushes `Casks/quell.rb` here. Don't edit that file by hand: the next release overwrites it.
