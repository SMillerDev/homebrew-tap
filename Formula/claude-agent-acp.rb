class ClaudeAgentAcp < Formula
  desc "Use Claude Agent SDK from ACP-compatible clients"
  homepage "https://github.com/agentclientprotocol/claude-agent-acp"
  url "https://registry.npmjs.org/@agentclientprotocol/claude-agent-acp/-/claude-agent-acp-0.118.1.tgz"
  sha256 "a10882f537929c6dd27214d4a6791ef3c5a7b663c3f4e1ac8c072780c44332f9"
  license "Apache-2.0"
  revision 1

  bottle do
    root_url "https://github.com/SMillerDev/homebrew-tap/releases/download/claude-agent-acp-0.118.1_1"
    sha256                               arm64_tahoe:  "71ab0504a669da46e10d46b742a8400df3984fd3dadb8c6bc7de976e8d2b708c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1942d5487f2f6b1c5d00c485ced88ecf71ee6668209cd50b64ccfc132fd239db"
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
