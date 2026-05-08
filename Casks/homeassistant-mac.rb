cask "homeassistant-mac" do
  version "2.0.0"
  sha256 "76781f606f048161a7bd62a7de40ab866b63faec71cafcf8e3ea204836ca71e7"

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
