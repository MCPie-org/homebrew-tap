class Mcpie < Formula
  desc "Contributor CLI for the MCPie public records network"
  homepage "https://mcpie.xyz/contribute"
  version "0.4.14"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://downloads.mcpie.xyz/v0.4.14/mcpie-v0.4.14-macos-arm64.tar.gz"
    sha256 "d64f18b36fb91a988248de4366e3609e9ed4677b6f4e0b97653515c25da78152"
  end

  on_intel do
    url "https://downloads.mcpie.xyz/v0.4.14/mcpie-v0.4.14-macos-x64.tar.gz"
    sha256 "efa800eb956d56c1038a5a3f05b08cdae95b177817ad1a99b71cbd052fa35748"
  end

  def install
    bin.install "mcpie"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mcpie --version").strip
  end
end
