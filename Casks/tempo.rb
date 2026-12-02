cask "tempo" do
  version "2.2"
  sha256 "95baeed91d9649332bf307bd0b646d67bb7bedc51b585ad586942b4839ecb1b8"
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
