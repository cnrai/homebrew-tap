class Pave < Formula
  desc "Personal AI Virtual Environment - AI agent framework"
  homepage "https://github.com/cnrai/openpave"
  version "0.11.127"
  license "MIT"

  # SpiderMonkey provides the js command for secure sandbox execution.
  # The sandbox runs AI-generated scripts in an isolated SpiderMonkey
  # compartment with strict permission controls.
  depends_on "spidermonkey"

  on_macos do
    url "https://github.com/cnrai/pave-dist/releases/download/v0.11.127/pave-darwin-arm64.tar.gz"
    sha256 "18bc378985923e68b8700527d002c6e930bb0fb1cb4c8acbb97d856153ff832b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cnrai/pave-dist/releases/download/v0.11.127/pave-linux-arm64"
      sha256 "d0507084e783f9899d23af7a554bf78dd873ee1426700d06a08f5e40f3c6d88d"
    else
      url "https://github.com/cnrai/pave-dist/releases/download/v0.11.127/pave-linux-x64"
      sha256 "3d9f35aacbfb341643cde7ddff9bebfc2dae739b1f26a7e700c88325487548f8"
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
