# homebrew-alphashape

Homebrew tap for [alphashape](https://github.com/aniketpratapsingh/alphashape), an open-source photogrammetry application.

## Install

```sh
brew install --cask aniketpratapsingh/alphashape/alphashape
```

This installs `alphashape.app` into `/Applications` and puts `alphashape-cli` on your `PATH`.
Apple Silicon (arm64) only.

## First launch

The app is ad-hoc signed but **not notarised**, so macOS blocks it the first time. Either right-click the app and choose Open, allow it under System Settings -> Privacy & Security -> Open Anyway, or run:

```sh
xattr -dr com.apple.quarantine /Applications/alphashape.app
```

## Updates

A daily GitHub Actions workflow (`bump.yml`) checks the latest stable (non-pre-release, `vX.Y.Z`) release of the main repository and updates `version` and `sha256` in the cask from the release's `SHA256SUMS`. Then run `brew upgrade --cask alphashape`.

## License

GPL-3.0-or-later, same as the main project.
