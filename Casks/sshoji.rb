cask "sshoji" do
  version "0.2.0"
  sha256 "fc987bdf37d92bee75226fb8c9aa769ed98f986bea8be72f9373671bcb56e596"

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
