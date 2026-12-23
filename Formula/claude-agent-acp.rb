class ClaudeAgentAcp < Formula
  desc "Use Claude Agent SDK from ACP-compatible clients"
  homepage "https://github.com/agentclientprotocol/claude-agent-acp"
  url "https://registry.npmjs.org/@agentclientprotocol/claude-agent-acp/-/claude-agent-acp-0.119.2.tgz"
  sha256 "98b288d44e8027b68342326e588cf50f1e64c971dd650b2f02bade8851a29cdb"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/SMillerDev/homebrew-tap/releases/download/claude-agent-acp-0.119.0"
    sha256                               arm64_tahoe:  "81ee0c9295fc721f159e6387a4612274d791ea1d84d2623dea4a1131e538642f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e8795f28fe0769cefabe4096c52afad461d47c86c050e676d16f0b77ca06f267"
  end

  depends_on "homebrew/core/node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    output = pipe_output("#{bin}/claude-agent-acp 2>&1", "{}")
    assert_match "Invalid request", output
  end
end
