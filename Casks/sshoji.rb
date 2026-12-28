cask "sshoji" do
  version "0.1.0"
  sha256 "4470798de1934d1e2c61c2b5e95bbc6959a5bd12b234a355d019f0848617da46"

  url "https://github.com/alonsonetworkllc/sshoji/releases/download/v#{version}/sshoji_#{version}_universal.dmg"
  name "sshoji"
  desc "Manage OpenSSH hosts, keys, files and port forwards"
  homepage "https://github.com/alonsonetworkllc/sshoji"

  depends_on macos: :sonoma

  app "sshoji.app"
  binary "#{appdir}/sshoji.app/Contents/Resources/launcher", target: "sshoji"

  uninstall quit: "dev.sshoji.desktop"

  zap trash: [
    "~/Library/Application Support/dev.sshoji.desktop",
    "~/Library/Caches/dev.sshoji.desktop",
    "~/Library/Preferences/dev.sshoji.desktop.plist",
    "~/Library/Saved Application State/dev.sshoji.desktop.savedState",
    "~/Library/WebKit/dev.sshoji.desktop",
  ]
end
