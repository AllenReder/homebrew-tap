cask "not-boring-notch" do
  version "1.5.1"
  sha256 "42a98353da7094396f94867d42ccea915d384e46450fbb1a636557989f91605f"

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
