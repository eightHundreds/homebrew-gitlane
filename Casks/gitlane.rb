cask "gitlane" do
  version "1.3.1"

  on_arm do
    sha256 "41c06e75b910c9ad4fccb3fb080e56555e348fbe9112bd0edf3b4a8165d7c5ab"
    url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874921703",
        header: "Accept: application/octet-stream"
  end

  on_intel do
    sha256 "bcd2ca7787cfdda22f0a6931d340b5b9c7404cbec817687228fe09a1b631b9d0"
    url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874921709",
        header: "Accept: application/octet-stream"
  end

  name "Gitlane"
  desc "Local web UI for a git commit graph"
  homepage "https://github.com/eightHundreds/gitlane"

  preflight do
    source = "#{staged_path}/gitlane-#{version}-darwin-#{Hardware::CPU.arm? ? "arm64" : "amd64"}"
    target = "#{staged_path}/clean"
    FileUtils.cp_r(source, target)
    system_command "/usr/bin/xattr",
                   args: ["-cr", target]
  end

  binary "#{staged_path}/clean/bin/gitlane", target: "gitlane"
end
