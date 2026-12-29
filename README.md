# Homebrew tap for Michi71's audio plugins

| Plugin | Install |
|---|---|
| [Chai Latte](https://github.com/Michi71/ChaiLatte) | `brew install --cask michi71/tap/chai-latte` |
| [Donald D500](https://github.com/Michi71/Donald_D500) | `brew install --cask michi71/tap/donald-d500` |
| [Donald SH1010](https://github.com/Michi71/Donald_SH1010) | `brew install --cask michi71/tap/donald-sh1010` |
| [Kong M100](https://github.com/Michi71/Kong_M100) | `brew install --cask michi71/tap/kong-m100` |
| [ToneWerk](https://github.com/Michi71/ToneWerk) | `brew install --cask michi71/tap/tonewerk` |

Each installs the AU, VST3 and CLAP for the current user and the standalone app in `/Applications`.
`brew upgrade` updates them, `brew uninstall --cask <name>` removes them and keeps your presets.

If you copied a plugin into place by hand before, Homebrew stops because the files already exist. Add `--force`
to replace them.

## Updating a cask after a release

Set `version` and `sha256` (from `shasum -a 256` of the macOS zip) in `Casks/<name>.rb`, then:

```sh
brew style michi71/tap
brew audit --cask --online michi71/tap/<name>
```
