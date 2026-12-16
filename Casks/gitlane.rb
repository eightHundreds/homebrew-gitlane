cask "gitlane" do
  version "1.3.3"

  on_arm do
    sha256 "31691afb06bbf19106648c766a490fbcdf226992d9e8e148dbdf87f1c34d73ba"
    url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/883758864",
        header: "Accept: application/octet-stream"
  end

  on_intel do
    sha256 "a876706dbebb437dc1497ee70e390531b8d1323d0a4e18d945d378393fe536b9"
    url "https://api.github.com/repos/eightHundreds/gitlane/releases/assets/883758875",
        header: "Accept: application/octet-stream"
  end

  name "Gitlane"
  desc "Local web UI for a git commit graph"
  homepage "https://github.com/eightHundreds/gitlane"

  preflight_steps do
    move "gitlane-#{version}-darwin-*", "clean", source_glob: true
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}/clean"]
  end

  binary "#{staged_path}/clean/bin/gitlane", target: "gitlane"
end
