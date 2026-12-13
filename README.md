# Homebrew tap for Gitlane

```bash
brew tap eightHundreds/gitlane
brew trust eightHundreds/gitlane   # Homebrew 7+
```

macOS (downloads the prebuilt binary, no compiler or Xcode requirement):

```bash
brew install --cask gitlane
```

Linux, or macOS with a current Command Line Tools install:

```bash
brew install gitlane
```

Both install the native Gitlane backend (no Node runtime). The UI and Monaco
assets ship inside the same archive, so `gitlane /path/to/repo` works out of the box.

Upgrade:

```bash
brew upgrade gitlane
```
