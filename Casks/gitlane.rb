cask "gitlane" do
  version "1.3.0"

  on_arm do
    sha256 "cc4b3a970242984a8bba26861b0d518a9dfa44b341a3dfc4e191e0a42fa4a280"
    url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874743472",
        header: "Accept: application/octet-stream"
  end

  on_intel do
    sha256 "26b783993b1a62a26dfbfe1b6d5f2cd8dfacd8a8465255bfd1c3e00f5252f7c2"
    url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/874743468",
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
