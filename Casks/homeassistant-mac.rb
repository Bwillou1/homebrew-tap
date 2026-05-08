cask "homeassistant-mac" do
  version "1.0.0"
  sha256 "ce133f3faefe62d3cc39ce48fd70f9d6ff608d78e63c90d7624521fa6a0e546f"

  url "https://github.com/Bwillou1/HomeAssistant-macOS-Installer/releases/download/v#{version}/HomeAssistant-macOS-#{version}.pkg"
  
  name "Home Assistant Desktop"
  desc "Native macOS installer for Home Assistant Server"
  homepage "https://github.com/Bwillou1/HomeAssistant-macOS-Installer"

  pkg "HomeAssistant-macOS-#{version}.pkg"

  uninstall pkgutil:   "org.homeassistant.desktop",
            launchctl: "org.homeassistant.daemon.plist",
            delete:    [
              "/opt/homeassistant",
              "/Library/LaunchDaemons/org.homeassistant.daemon.plist"
            ]

  zap trash: [
    "/Library/Application Support/HomeAssistant",
    "/Library/Logs/HomeAssistant"
  ]
end
