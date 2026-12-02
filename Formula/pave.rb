class Pave < Formula
  desc "Personal AI Virtual Environment - AI agent framework"
  homepage "https://github.com/cnrai/openpave"
  version "0.11.128"
  license "MIT"

  # SpiderMonkey provides the js command for secure sandbox execution.
  # The sandbox runs AI-generated scripts in an isolated SpiderMonkey
  # compartment with strict permission controls.
  depends_on "spidermonkey"

  on_macos do
    url "https://github.com/cnrai/pave-dist/releases/download/v0.11.128/pave-darwin-arm64.tar.gz"
    sha256 "45bf11d839e847ba4b9a4dbe2a99354a6742d3bca22b978db9589e9f27311b0a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cnrai/pave-dist/releases/download/v0.11.128/pave-linux-arm64"
      sha256 "071c86f5a78afe20cde087368a32b3f1a56c9f6df633df18c8ec8eabd2267535"
    else
      url "https://github.com/cnrai/pave-dist/releases/download/v0.11.128/pave-linux-x64"
      sha256 "6ff0b6b9c221858c051326ed486444a13de03cf0884acddcce182c2d1f976b68"
    end
  end

  def install
    if OS.mac?
      bin.install "pave-darwin-arm64" => "pave"
      libexec.install "portable-git"
    else
      bin.install Dir["pave-linux-*"].first => "pave"
    end
  end

  test do
    assert_match "PAVE", shell_output("#{bin}/pave --version")
  end
end
