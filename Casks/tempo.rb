cask "tempo" do
  version "2.3"
  sha256 "d2a7873243c013d671e102757e7c1b8a6e5317f44e4cbb95d0aa77fffa52e252"
  url "https://github.com/manghat/tempo/releases/download/v#{version}/Tempo.zip"
  name "Tempo"
  desc "Timer you drive with plain text: write your day, it runs itself"
  homepage "https://tempo-xi-livid.vercel.app"
  depends_on macos: ">= :ventura"
  auto_updates true
  app "Tempo.app"
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Tempo.app"]
  end
  uninstall quit: "app.tempo.timer"
  zap trash: "~/Library/Application Support/Tempo"
end
