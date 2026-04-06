class Qit < Formula
  desc "Quick Git for normal folders"
  homepage "https://github.com/gitqit/qit"
  version "0.1.6"
  license "MIT OR Apache-2.0"

  depends_on "git"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gitqit/qit/releases/download/v#{version}/qit-v#{version}-macos-ARM64.tar.gz"
      sha256 "7ec7b9c852ed72ef6174ebf0c97c3ca9713fedfbe074564506d68c1f412e1b91"
    else
      url "https://github.com/gitqit/qit/releases/download/v#{version}/qit-v#{version}-macos-X64.tar.gz"
      sha256 "e82075eb4610b9993ce8834f95420be4112ecda61dfc0363a84d129bacb0641c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gitqit/qit/releases/download/v#{version}/qit-v#{version}-linux-ARM64.tar.gz"
      sha256 "e28d07b421b06d1683763e34c781f1a0e97434353ff410de28f5893d0d9b8292"
    else
      url "https://github.com/gitqit/qit/releases/download/v#{version}/qit-v#{version}-linux-X64.tar.gz"
      sha256 "9a794d828c99c58421be98a8e4afa3d813ff4301ac224451ca15f351ccb560e2"
    end
  end

  def install
    bin.install "qit"
  end

  test do
    assert_match "Host a folder as an authenticated Git remote.", shell_output("#{bin}/qit --help")
  end
end
