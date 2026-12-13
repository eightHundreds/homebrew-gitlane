# Homebrew tap for Gitlane

```bash
brew tap eightHundreds/gitlane
brew trust eightHundreds/gitlane   # Homebrew 7+
brew install gitlane
```

Installs the native Gitlane backend (no Node runtime). The UI and Monaco assets
ship inside the same archive, so `gitlane /path/to/repo` works out of the box.

Upgrade:

```bash
brew upgrade gitlane
```
