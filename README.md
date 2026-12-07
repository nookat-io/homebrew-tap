# Nookat Homebrew tap

The [Homebrew](https://brew.sh/) cask for [Nookat](https://github.com/nookat-io/nookat), a lightweight container management app.

## Install

```sh
brew install --cask nookat-io/tap/nookat
```

Homebrew 6 and later load casks from taps outside Homebrew only after you trust them.
Installing by the full name `nookat-io/tap/nookat` trusts this one cask, and after that the short name `nookat` works.

Nookat is not notarized by Apple yet, so macOS blocks its first launch.
Allow it once as the [Nookat README](https://github.com/nookat-io/nookat#macos-first-launch) describes.

## Upgrade

```sh
brew upgrade --cask nookat
```

**Check for updates** in Nookat's **Settings > General** updates the app too.

## Uninstall

```sh
brew uninstall --cask nookat
```

Add `--zap` to also delete Nookat's settings, logs, caches, its start-at-login agent and the managed engine in `~/.nookat`.
The zap leaves the Colima VM in `~/.colima` alone, because a Colima you installed yourself shares it.

## How the cask is updated

Publishing a Nookat release runs [`homebrew-tap.yaml`](https://github.com/nookat-io/nookat/blob/main/.github/workflows/homebrew-tap.yaml) in the Nookat repository, which pushes the new version and checksum here.
Every push and pull request runs `brew test-bot`, which audits, installs and uninstalls the cask on macOS, and every push to `main` also installs it the way the commands above do.

Report problems in [nookat-io/nookat](https://github.com/nookat-io/nookat/issues).
