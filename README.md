<p align="center">
  <img src="https://raw.githubusercontent.com/Coccinella-Labs/homebrew-kit/main/.github/assets/thumbnail.png" alt="homebrew-kit" width="100%">
</p>

# homebrew-kit

Homebrew tap for the [Kit](https://github.com/coccinella-labs/go-kit) CLI.

## Install

```bash
brew tap coccinella-labs/kit
brew install coccinella-labs/kit/kit
```

Use the fully-qualified `coccinella-labs/kit/kit` so Homebrew resolves this formula unambiguously.

## Formula

`kit.rb` installs the prebuilt `kit` binary from the [latest release](https://github.com/coccinella-labs/go-kit/releases/latest), selecting the correct asset for macOS (`arm64`/`amd64`) and Linux (`amd64`/`arm64`).

## Verify

```bash
kit version
```