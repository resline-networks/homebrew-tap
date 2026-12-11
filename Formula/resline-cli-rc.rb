# 由 resline 仓的 user-cli 发版 job 生成，勿手改（v0.1.0-rc.1）
class ReslineCliRc < Formula
  desc "Sign in to resline.cc and set up a Resline router"
  homepage "https://github.com/resline-networks/resline-cli"
  version "0.1.0-rc.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.1/resline-cli-darwin-arm64.gz"
      sha256 "2530bdcedcdd9b8190352b7c3655b830b3b7219c9abd194493ca0f8bae331942"
    end
    if Hardware::CPU.intel?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.1/resline-cli-darwin-x64.gz"
      sha256 "487f2139fdd5f81435f7dcc00d44c1cfdac7909ad82a1ec0c0afea1e14d5dc39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.1/resline-cli-linux-arm64-glibc.gz"
      sha256 "2d852c52210462541f8c6356049d6dcc3ae851f37c5ab8866d03683e24ecdbcd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0-rc.1/resline-cli-linux-x64-glibc-baseline.gz"
      sha256 "e8806adae47310fbec5ed5801f0a00a92bb821f551bc4e1b6b6de07486891262"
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
