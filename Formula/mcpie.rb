class Mcpie < Formula
  desc "Contributor CLI for the MCPie public records network"
  homepage "https://mcpie.xyz/contribute"
  version "0.4.15"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://downloads.mcpie.xyz/v0.4.15/mcpie-v0.4.15-macos-arm64.tar.gz"
    sha256 "0d5a8cf01e452da48ad7c241ef990634291acdf935ee8fd5d7b4b3aca60560e4"
  end

  on_intel do
    url "https://downloads.mcpie.xyz/v0.4.15/mcpie-v0.4.15-macos-x64.tar.gz"
    sha256 "692a42f33f525b8e39a615f542402bab8055c60b0aa9b1c4b54777342b42cd90"
  end

  def install
    bin.install "mcpie"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mcpie --version").strip
  end
end
