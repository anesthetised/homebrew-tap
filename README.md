# Homebrew tap

Homebrew formulae for command-line tools. Each formula builds tagged source
locally. On macOS, this avoids requiring a paid Apple Developer ID signature
or a quarantine-removal hook for downloaded binaries. Local compilation takes
longer than installing a prebuilt archive.

## Install

### acplause

[acplause](https://github.com/anesthetised/acplause) is an experimental ACP v2
agent for OpenAI-compatible APIs. The build requires Go.

```sh
brew install anesthetised/tap/acplause
```

### Palimpsest

[Palimpsest](https://github.com/anesthetised/palimpsest) gives AI agents
local, versioned memory. The build requires Rust and includes E5 support.
[Model files and ONNX Runtime](https://github.com/anesthetised/palimpsest/blob/main/docs/embeddings.md)
are optional and installed separately.

```sh
brew install anesthetised/tap/palimpsest
```

## Upgrade

**Before upgrading Palimpsest from v0.7.0**, stop the store owner and
export a copy with the old binary. After upgrading, restore the snapshot
into a new directory. The [v0.8.0 upgrade guide](https://github.com/anesthetised/palimpsest/blob/v0.8.0/docs/releases/v0.8.0.md#upgrading-an-existing-store)
includes the commands and a link to the old binary if you already upgraded.

Run `brew update`, then `brew upgrade acplause` or `brew upgrade palimpsest`.

The acplause release workflow updates its formula and source checksum after
publishing each GitHub Release. The Palimpsest release bundle provides a
formula pinned to the published source archive.
