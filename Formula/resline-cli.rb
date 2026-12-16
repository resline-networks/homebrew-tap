# 由 resline 仓的 user-cli 发版 job 生成，勿手改（v0.1.0）
class ReslineCli < Formula
  desc "Sign in to resline.cc and set up a Resline router"
  homepage "https://github.com/resline-networks/resline-cli"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0/resline-cli-darwin-arm64.gz"
      sha256 "46e2f783627d8edf3611fc4c2510cfd19ee81a16d15599c7842d8d80cc6c8191"
    end
    if Hardware::CPU.intel?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0/resline-cli-darwin-x64.gz"
      sha256 "9813654d32baf07d092a9ac5d89a047f1b47c70afb45a14b0cb05a1a0315311d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0/resline-cli-linux-arm64-glibc.gz"
      sha256 "f4a22be677c30fe7337f4451a75b5fd068b919010d64ee1dd8be882532c1894c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/resline-networks/resline-cli/releases/download/v0.1.0/resline-cli-linux-x64-glibc-baseline.gz"
      sha256 "534cc69c92deb0b8676cb76711d4e414d14115f6b7f9eb7599cda6b3c27eafee"
    end
  end

  conflicts_with "resline-cli-rc", because: "both install the `resline-cli` executable"

  def install
    bin.install Dir["resline-cli-*"].first => "resline-cli"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/resline-cli --version").strip
  end
end
