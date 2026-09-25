class Kit < Formula
  desc "Lightweight developer CLI tool for GitHub workflows"
  homepage "https://github.com/coccinella-labs/go-kit"
  version "1.0.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/coccinella-labs/go-kit/releases/download/v#{version}/kit-darwin-arm64"
    sha256 "204ffebe21d70bc9aec2b994530dde2b635bdc4074d5b510e41c5758772c2893"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/coccinella-labs/go-kit/releases/download/v#{version}/kit-darwin-amd64"
    sha256 "2fe3182db40504499c7217bad36066dbc17636eda6fbaf1c974bc2d58e7d5c8b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/coccinella-labs/go-kit/releases/download/v#{version}/kit-linux-amd64"
    sha256 "f78974388148214f31340a8e4aefe1377129314167d808d8778d9ba1e3f2b863"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/coccinella-labs/go-kit/releases/download/v#{version}/kit-linux-arm64"
    sha256 "8a350dc8edf16ca7998686110cf6813419cc15124c37b002510f6691919fc55a"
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
