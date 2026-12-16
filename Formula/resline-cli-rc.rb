# 由 resline 仓的 user-cli 发版 job 生成，勿手改（v0.1.0-rc.2）
class ReslineCliRc < Formula
  desc "Sign in to resline.cc and set up a Resline router"
  homepage "https://github.com/resline-networks/resline-cli"
  version "0.1.0-rc.2"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.2/resline-cli-darwin-arm64.gz"
      sha256 "21ed16c2f1d239329a270a0e414cd66e9b85e5977da1bca54eb1776efbf9136f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.2/resline-cli-darwin-x64.gz"
      sha256 "d4e38d28b81b340000105b2c36aae37c25be6276c219d6848fa33bfc56660194"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.2/resline-cli-linux-arm64-glibc.gz"
      sha256 "4b43b1dc177c4da437d899ad36e556ccf30dd5ac4696454fa435a557c508884e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.2/resline-cli-linux-x64-glibc-baseline.gz"
      sha256 "1cafcc1ddf06fd46b5d4e80c59e351e12bc0faedb8c6251a8065417965bd65ad"
    end
  end

  conflicts_with "resline-cli", because: "both install the `resline-cli` executable"

  def install
    bin.install Dir["resline-cli-*"].first => "resline-cli"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/resline-cli --version").strip
  end
end
