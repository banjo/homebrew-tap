# Tinycast kept at 0.22.0, the last version that runs Raycast extensions (0.23.0 drops them).
# Temporary: remove when the extensions in use have a Tinycast replacement.
cask "tinycast@0.22" do
  version "0.22.0"
  sha256 "efa55575f1ae3dd80d7dbf5ace7bf10303ee3b1a1001ade8a02c9258a2c222f8"

  url "https://github.com/abue-ammar/tinycast/releases/download/v#{version}/Tinycast-#{version}.dmg"
  name "Tinycast"
  desc "Application launcher, kept at 0.22 for Raycast extensions"
  homepage "https://tinycast.dev/"

  livecheck do
    skip "Kept at 0.22"
  end

  auto_updates true
  conflicts_with cask: "tinycast"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tinycast.app"

  uninstall quit: "com.abueammar.tinycast"
end
