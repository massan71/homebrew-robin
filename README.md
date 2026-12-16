# Homebrew tap for Robin

[Robin](https://github.com/apurvsinghgautam/robin) is an AI-powered dark web OSINT tool.
This tap installs **Robin for macOS**, a native app built from [massan71/robin](https://github.com/massan71/robin/tree/macos-app) that runs Tor and Robin in the background and shows Robin in its own window.

## Install

```bash
brew tap massan71/robin
brew trust --cask massan71/robin/robin
brew install --cask robin
```

Homebrew only loads casks from taps outside its own after you trust them; `brew trust --cask` trusts just this one cask. This also installs `tor` and `uv`, which the app needs. Requires Apple silicon and macOS 14 or later.

The app is ad-hoc signed and not notarized, so macOS blocks the first launch: open **System Settings → Privacy & Security** and click **Open Anyway** next to Robin. The first launch then sets up a Python environment (a few minutes, once).

## Update and uninstall

```bash
brew upgrade --cask robin
brew uninstall --cask robin          # keeps your investigations
brew uninstall --zap --cask robin    # also deletes ~/Library/Application Support/Robin
```

For lawful investigative and educational use only.
