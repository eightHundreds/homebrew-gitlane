class Gitlane < Formula
  desc "Local web UI for a git commit graph with colored lanes and Monaco diffs"
  homepage "https://github.com/eightHundreds/gitlane"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eightHundreds/gitlane/releases/download/v#{version}/gitlane-#{version}-darwin-arm64.tar.gz"
      sha256 "cc4b3a970242984a8bba26861b0d518a9dfa44b341a3dfc4e191e0a42fa4a280"
    else
      url "https://github.com/eightHundreds/gitlane/releases/download/v#{version}/gitlane-#{version}-darwin-amd64.tar.gz"
      sha256 "26b783993b1a62a26dfbfe1b6d5f2cd8dfacd8a8465255bfd1c3e00f5252f7c2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eightHundreds/gitlane/releases/download/v#{version}/gitlane-#{version}-linux-arm64.tar.gz"
      sha256 "e1f5a6a94830c72bc667b854161f0932298b69af714df8051583c1b892abd2b2"
    else
      url "https://github.com/eightHundreds/gitlane/releases/download/v#{version}/gitlane-#{version}-linux-amd64.tar.gz"
      sha256 "3ea1da3018f79d023acaea9677a1b12f03e9caf9050e86f7169d2080a81cbd68"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/gitlane"
  end

  test do
    assert_match "Usage: gitlane", shell_output("#{bin}/gitlane --help")
  end
end
