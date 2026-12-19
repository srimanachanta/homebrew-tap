cask "stasis" do
  version "0.3.1"
  sha256 "68d3bc4b943d8b64d3b11efa98c23bad3d529bd59f474e84b38de8918476e1af"

  url "https://github.com/srimanachanta/Stasis/releases/download/v#{version}/Stasis.zip"
  name "Stasis"
  desc "Battery management and dashboard for Apple Silicon"
  homepage "https://github.com/srimanachanta/Stasis"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Stasis.app"

  uninstall quit:      "com.srimanachanta.Stasis",
            launchctl: "com.srimanachanta.stasis.charging-helper"

  zap trash: "~/Library/Preferences/com.srimanachanta.Stasis.plist"
end
