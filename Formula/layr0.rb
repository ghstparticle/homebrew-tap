# Canonical Homebrew formula template for `ghstparticle/homebrew-tap`.
# Install target: `brew install ghstparticle/tap/layr0`
#
# Populate the three SHA-256 placeholders from the corresponding `.sha256`
# assets attached to a `layr0-v<version>` GitHub Release before publishing to
# `ghstparticle/homebrew-tap` (see `packaging/homebrew/README.md`).

class Layr0 < Formula
  desc "Post-quantum agent identity, local custody daemon, stdio MCP server, and RFC 9421 proxy"
  homepage "https://layr0.dev"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.1"

  on_macos do
    url "https://github.com/ghstparticle/layr0-core/releases/download/layr0-v#{version}/layr0-#{version}-universal-apple-darwin.tar.gz"
    sha256 "136ce051960af764e1204097f8d5c75fe03f836bfeb757ca4428f0138ff648cf"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ghstparticle/layr0-core/releases/download/layr0-v#{version}/layr0-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b7aad87ad4f24dcf1460d3033087ef0e183687b78585ae46d3aac3e8de09f3d"
    else
      url "https://github.com/ghstparticle/layr0-core/releases/download/layr0-v#{version}/layr0-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c0fe9b1950ea950bcacd10df1b529c7aa38674ec80a9e53edc02c98039649de9"
    end
  end

  def install
    bin.install "layr0"
  end

  def caveats
    <<~EOS
      Layr0 keeps all private keys strictly in local custody (`layr0 agent`).
      Quick start:
        1. Initialize identity:  layr0 init --scid-path
        2. Publish did:webvh:    layr0 publish
        3. Start custody daemon: layr0 agent &
        4. Wire stdio MCP:       layr0 mcp
    EOS
  end

  test do
    assert_match "layr0 #{version}", shell_output("#{bin}/layr0 --version")
  end
end
