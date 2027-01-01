# Canonical Homebrew formula for `ghstparticle/homebrew-tap`.
# Install target: `brew install ghstparticle/tap/layr0`

class Layr0 < Formula
  desc "Post-quantum identity and encrypted messaging for AI agents with local keys"
  homepage "https://layr0.dev"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.2"

  on_macos do
    url "https://github.com/ghstparticle/layr0-core/releases/download/layr0-v#{version}/layr0-#{version}-universal-apple-darwin.tar.gz"
    sha256 "68278417eb6e5da18a0f7e64dc7a57d23e5dc89416755ddfd4aadd7b2a358c59"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ghstparticle/layr0-core/releases/download/layr0-v#{version}/layr0-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6189a46b1ead22e45e6178633ed188a8f4b8ed4258e26fdf821b3e403fb2bb17"
    else
      url "https://github.com/ghstparticle/layr0-core/releases/download/layr0-v#{version}/layr0-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d1ff7e40a997694ca405128c83ee4ac14573af8e2ebc6f177ae5b230b91c10ca"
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
