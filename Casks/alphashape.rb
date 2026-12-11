cask "alphashape" do
  version "0.6.0"
  sha256 "c4026493a6c3ab20d68cace5d56045dde5a3b9332874490f9cdf88f7a0bcd743"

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
