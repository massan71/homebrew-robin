cask "robin" do
  version "1.0.0"
  sha256 "6bf3a391ce52a721f6893eca54b56f91bd53e8402b99eb2c2f9b91929f769a59"

  url "https://github.com/massan71/robin/releases/download/robin-mac-v#{version}/Robin-#{version}-arm64.zip"
  name "Robin"
  desc "AI-powered dark web OSINT tool"
  homepage "https://github.com/massan71/robin/tree/macos-app"

  livecheck do
    url :url
    regex(/^robin-mac-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on formula: "tor"
  depends_on formula: "uv"
  depends_on macos: :sonoma

  app "Robin.app"

  zap trash: [
    "~/Library/Application Support/Robin",
    "~/Library/Caches/local.robin.mac",
    "~/Library/HTTPStorages/local.robin.mac",
    "~/Library/Preferences/local.robin.mac.plist",
    "~/Library/Saved Application State/local.robin.mac.savedState",
    "~/Library/WebKit/local.robin.mac",
  ]

  caveats <<~EOS
    Robin is ad-hoc signed and not notarized by Apple, so macOS blocks the
    first launch. Open System Settings > Privacy & Security and click
    "Open Anyway" next to Robin, then open it again.

    The first launch sets up a Python environment, which takes a few minutes.
    API keys are kept in your login Keychain under "local.robin.mac.apikeys";
    `brew uninstall --zap` does not remove them.
  EOS
end
