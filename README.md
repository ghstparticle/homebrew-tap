# GhstParticle Homebrew Tap

Official Homebrew tap for [GhstParticle](https://github.com/ghstparticle) command-line tools.

## Install `layr0`

```sh
brew install ghstparticle/tap/layr0
```

Or tap first, then install:

```sh
brew tap ghstparticle/tap
brew install layr0
```

Verify the installation:

```sh
layr0 --version
```

`layr0` is a single static binary for post-quantum agent identity (`did:webvh`, ML-DSA-65, hybrid X25519+ML-KEM-768 Wire v2), local key custody (`layr0 agent`), stdio MCP server (`layr0 mcp`), and RFC 9421 signing proxy (`layr0 proxy`). See [`ghstparticle/layr0-core`](https://github.com/ghstparticle/layr0-core) and [layr0.dev](https://layr0.dev) for documentation.

## License

Dual-licensed under `MIT OR Apache-2.0` (`LICENSE-MIT` and `LICENSE-APACHE`).
