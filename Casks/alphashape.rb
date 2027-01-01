cask "alphashape" do
  version "0.10.0"
  sha256 "b88d4f9b80c3124c6787745b9c5ec443954c357ec7c68a214db582553ecfe863"

  url "https://github.com/aniketpratapsingh/alphashape/releases/download/v#{version}/alphashape-v#{version}-macos-arm64.dmg",
      verified: "github.com/aniketpratapsingh/alphashape/"
  name "alphashape"
  desc "Open-source photogrammetry application"
  homepage "https://github.com/aniketpratapsingh/alphashape"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "alphashape.app"
  binary "#{appdir}/alphashape.app/Contents/MacOS/alphashape-cli"

  zap trash: [
    "~/Library/Caches/alphashape",
    "~/Library/Preferences/com.alphashape.alphashape.plist",
    "~/Library/Preferences/com.alphashape.plist",
    "~/Library/Preferences/org.alphashape.app.plist",
    "~/Library/Saved Application State/org.alphashape.app.savedState",
  ]

  caveats <<~EOS
    alphashape is ad-hoc signed but not notarised, so macOS blocks it on first launch.
    Open it once with right-click -> Open, or allow it in
    System Settings -> Privacy & Security -> Open Anyway, or run:
      xattr -dr com.apple.quarantine /Applications/alphashape.app
  EOS
end
