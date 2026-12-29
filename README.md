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

The release workflow of each plugin does it: on a `v*` tag it runs `update-cask.sh`, which puts the version and the checksum
of the macOS zip into the cask and pushes. Pre-releases (a tag with a hyphen) are left out. The workflows push with a
deploy key of this repository, stored as the secret `HOMEBREW_TAP_KEY` in each plugin's repository.

By hand, in a clone of this repository:

```sh
./update-cask.sh kong-m100 1.4.8 KongM100-1.4.8-macOS.zip
```

`./test-update-cask.sh` checks the script against a throwaway remote.
