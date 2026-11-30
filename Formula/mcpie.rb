class Mcpie < Formula
  desc "Contributor CLI for the MCPie public records network"
  homepage "https://mcpie.xyz/contribute"
  version "0.4.16"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://downloads.mcpie.xyz/v0.4.16/mcpie-v0.4.16-macos-arm64.tar.gz"
    sha256 "d62d59731d6b34a10871a070bc045921f95a78f8c6cc416e0c082cf8fbbbc82e"
  end

  on_intel do
    url "https://downloads.mcpie.xyz/v0.4.16/mcpie-v0.4.16-macos-x64.tar.gz"
    sha256 "ced93cf8c923f5785d7e6b6da84cc3a226ebc3554d474f22227e514e6da97c97"
  end

  def install
    bin.install "mcpie"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mcpie --version").strip
  end
end
