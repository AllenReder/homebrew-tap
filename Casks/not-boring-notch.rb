cask "not-boring-notch" do
  version "1.5.0"
  sha256 "1963b0f6a7f9967056889e24c3a8df3de25e7e4115f947cbe0bda1a96752e395"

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
    blocks the first launch after a normal install. Either install without the
    quarantine flag:

      brew install --cask --no-quarantine AllenReder/tap/not-boring-notch

    or clear it afterwards:

      xattr -dr com.apple.quarantine "/Applications/Not Boring Notch.app"
  EOS
end
