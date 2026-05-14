# brew.fish

> Homebrew aliases and shortcuts for [fish shell](https://fishshell.com), ported from the [oh-my-zsh brew plugin](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/brew).

## Requirements

- [fish](https://fishshell.com) 3.0+
- [Homebrew](https://brew.sh) installed and available on `$PATH`

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install k00laidIT/brew.fish
```

## Abbreviations

These abbreviations expand inline as you type. Press <kbd>Space</kbd> or <kbd>Enter</kbd> to expand.

| Abbreviation | Command | Description |
|---|---|---|
| `ba` | `brew autoremove` | Remove unnecessary formulae |
| `bcfg` | `brew config` | Show Homebrew and system configuration |
| `bci` | `brew info --cask` | Show information about a cask |
| `bcin` | `brew install --cask` | Install a cask |
| `bcl` | `brew list --cask` | List installed casks |
| `bcn` | `brew cleanup` | Remove stale lock files and outdated packages |
| `bco` | `brew outdated --cask` | List outdated casks |
| `bcrin` | `brew reinstall --cask` | Reinstall a cask |
| `bcup` | `brew upgrade --cask` | Upgrade all outdated casks |
| `bdr` | `brew doctor` | Check your system for potential problems |
| `bfu` | `brew upgrade --formula` | Upgrade only formulae (not casks) |
| `bi` | `brew install` | Install a formula |
| `bih` | `brew install --HEAD` | Install a formula from HEAD |
| `bl` | `brew list` | List installed formulae |
| `bo` | `brew outdated` | List outdated formulae and casks |
| `br` | `brew reinstall` | Reinstall a formula |
| `brewp` | `brew pin` | Pin a formula to prevent upgrades |
| `brewsp` | `brew list --pinned` | List pinned formulae |
| `brh` | `brew reinstall --HEAD` | Reinstall a formula from HEAD |
| `bs` | `brew search` | Search for formulae and casks |
| `bsl` | `brew services list` | List all running services |
| `bsoff` | `brew services stop` | Stop a service |
| `bsoffa` | `brew services stop --all` | Stop all services |
| `bson` | `brew services start` | Start a service |
| `bsona` | `brew services start --all` | Start all services |
| `bsr` | `brew services run` | Run a service without registering at login |
| `bsra` | `brew services run --all` | Run all services |
| `bu` | `brew update` | Update Homebrew and all formulae |
| `bup` | `brew upgrade` | Upgrade outdated formulae and casks |
| `buz` | `brew uninstall --zap` | Remove all files associated with a cask |

## Functions

These run as commands (not inline abbreviations):

| Function | Equivalent | Description |
|---|---|---|
| `brews` | — | List leaf formulae with dependencies, then installed casks |
| `bubo` | `brew update && brew outdated` | Update, then list outdated |
| `bubu` | `bubo && brew upgrade` | Update, list outdated, then upgrade |
| `bugbc` | `brew upgrade --greedy && brew cleanup` | Greedy upgrade, then cleanup |
| `bubug` | `bubo && bugbc` | Update, list outdated, greedy upgrade, cleanup |
| `bcubc` | `brew upgrade --cask && brew cleanup` | Upgrade casks, then cleanup |
| `bcubo` | `brew update && brew outdated --cask` | Update, then list outdated casks |

## Alias Hints

When you type a full command that has a shortcut, the plugin reminds you before it runs:

```
$ brew install ripgrep
Found existing alias for "brew install". You should use: "bi ripgrep"
```

This is **on by default**. To disable, add to your `~/.config/fish/config.fish`:

```fish
set -g BREW_ALIAS_HINT 0
```

## Credits

This plugin is a fish shell port of the [oh-my-zsh brew plugin](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/brew) (see the [original README](https://github.com/ohmyzsh/ohmyzsh/blob/master/plugins/brew/README.md)).
The abbreviation set and `brews` function are derived from that work.
