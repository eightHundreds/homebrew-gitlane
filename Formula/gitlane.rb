class Gitlane < Formula
  desc "Local web UI for a git commit graph with colored lanes and Monaco diffs"
  homepage "https://github.com/eightHundreds/gitlane"
  version "1.3.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/883758864",
          header: "Accept: application/octet-stream"
      sha256 "31691afb06bbf19106648c766a490fbcdf226992d9e8e148dbdf87f1c34d73ba"
    else
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/883758875",
          header: "Accept: application/octet-stream"
      sha256 "a876706dbebb437dc1497ee70e390531b8d1323d0a4e18d945d378393fe536b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/883758867",
          header: "Accept: application/octet-stream"
      sha256 "84527db06b06025bdfe8a6134fb28534989a315a2b14c416b7cd6748160ce1c3"
    else
      url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/883758861",
          header: "Accept: application/octet-stream"
      sha256 "b807582ad56022debed75d6314ddfc761d9cdbb003f91f04215fe55c08bb0c59"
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
