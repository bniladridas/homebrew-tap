class Kit < Formula
  desc "Lightweight developer CLI tool for GitHub workflows"
  homepage "https://github.com/bniladridas/kit"
  version "1.0.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bniladridas/kit/releases/download/v#{version}/kit-darwin-arm64"
    sha256 "<darwin_arm64_sha256>"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/bniladridas/kit/releases/download/v#{version}/kit-darwin-amd64"
    sha256 "<darwin_amd64_sha256>"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bniladridas/kit/releases/download/v#{version}/kit-linux-amd64"
    sha256 "<linux_amd64_sha256>"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/bniladridas/kit/releases/download/v#{version}/kit-linux-arm64"
    sha256 "<linux_arm64_sha256>"
  end

  def install
    binary_name = if OS.mac? && Hardware::CPU.arm?
      "kit-darwin-arm64"
    elsif OS.mac? && Hardware::CPU.intel?
      "kit-darwin-amd64"
    elsif OS.linux? && Hardware::CPU.intel?
      "kit-linux-amd64"
    elsif OS.linux? && Hardware::CPU.arm?
      "kit-linux-arm64"
    end
    bin.install binary_name => "kit"
  end

  test do
    system "#{bin}/kit", "version"
  end
end
