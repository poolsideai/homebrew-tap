# Poolside Homebrew tap

The official Homebrew tap for [Poolside](https://poolside.ai) CLI tools.

## Install

```sh
brew tap poolsideai/tap
brew install pool
```

The `pool` formula installs the same signed CLI archives published at
https://downloads.poolside.ai/pool (currently v1.0.16). Linux and macOS,
amd64 and arm64 are covered.

The curl installer remains supported:

```sh
curl -fsSL https://downloads.poolside.ai/pool/install.sh | sh
```

`livecheck` reads `https://downloads.poolside.ai/pool/pool-latest-version.txt`.
