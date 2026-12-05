<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/OpenCult/opencult/main/brand/assets/logo/lockup-white.svg">
  <img src="https://raw.githubusercontent.com/OpenCult/opencult/main/brand/assets/logo/lockup.svg" alt="OpenCult" width="228" height="48">
</picture>

# OpenCult Homebrew tap

The [Homebrew](https://brew.sh) formula for the [`opencult` CLI](https://github.com/OpenCult/opencult), for macOS and Linux on Intel and ARM.

## Install

```sh
brew install opencult/tap/opencult
```

## Upgrade

```sh
brew upgrade opencult
```

## Uninstall

```sh
brew uninstall opencult
brew untap opencult/tap
```

## How the formula is updated

The [release workflow](https://github.com/OpenCult/opencult/blob/main/.github/workflows/release.yml) in OpenCult/opencult updates `Formula/opencult.rb` with the new version and checksums each time a version is tagged. The formula installs the prebuilt binaries from the [GitHub releases](https://github.com/OpenCult/opencult/releases), so nothing is compiled on your machine.

## Problems

Report problems with the CLI or this formula in [OpenCult/opencult issues](https://github.com/OpenCult/opencult/issues).

## License

[MIT](LICENSE)
