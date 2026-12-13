class Gitlane < Formula
  desc "Local web UI for a git commit graph with colored lanes and Monaco diffs"
  homepage "https://github.com/eightHundreds/gitlane"
  version "1.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874921703",
          header: "Accept: application/octet-stream"
      sha256 "41c06e75b910c9ad4fccb3fb080e56555e348fbe9112bd0edf3b4a8165d7c5ab"
    else
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874921709",
          header: "Accept: application/octet-stream"
      sha256 "bcd2ca7787cfdda22f0a6931d340b5b9c7404cbec817687228fe09a1b631b9d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874921697",
          header: "Accept: application/octet-stream"
      sha256 "b72ca28e9eefc5d10d241e746357ca20a8582b8801d0220a7ab0e108e9e81a3d"
    else
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874921698",
          header: "Accept: application/octet-stream"
      sha256 "8fcaf8428aedb5c7521790b4e4a33d2200ca4653fcbf466138702d88a9245eae"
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
