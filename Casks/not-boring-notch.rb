cask "not-boring-notch" do
  version "1.5.2"
  sha256 "49e11214737986bd0d64473f2dcc9a7fdd005aa0e1a57a0971a52543aa4f2bf8"

  url "https://github.com/AllenReder/not-boring-notch/releases/download/v#{version}/Not-Boring-Notch-v#{version}.dmg"
  name "Not Boring Notch"
  desc "Notch companion with Liquid Glass, media controls, calendar and a file shelf"
  homepage "https://github.com/AllenReder/not-boring-notch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Not Boring Notch.app"

  zap trash: [
    "~/Library/Application Scripts/com.allenreder.notboringnotch",
    "~/Library/Containers/com.allenreder.notboringnotch",
    "~/Library/Preferences/com.allenreder.notboringnotch.plist",
  ]

  caveats <<~EOS
    Not Boring Notch is ad-hoc signed and not notarized, so macOS Gatekeeper
    blocks the first launch. Clear the quarantine flag once:

      xattr -dr com.apple.quarantine "/Applications/Not Boring Notch.app"
  EOS
end
