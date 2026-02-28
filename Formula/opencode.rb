class Opencode < Formula
  desc "Open-source AI coding assistant"
  homepage "https://opencode.ai"
  version "0.0.0" # updated by CI

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CommerceOS/opencode/releases/download/v#{version}/opencode-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # updated by CI
    else
      url "https://github.com/CommerceOS/opencode/releases/download/v#{version}/opencode-darwin-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # updated by CI
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/CommerceOS/opencode/releases/download/v#{version}/opencode-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # updated by CI
    else
      url "https://github.com/CommerceOS/opencode/releases/download/v#{version}/opencode-linux-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # updated by CI
    end
  end

  def install
    bin.install "bin/opencode"
  end

  test do
    system "#{bin}/opencode", "--version"
  end
end
