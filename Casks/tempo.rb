cask "tempo" do
  version "2.4"
  sha256 "99d4393d0c98743283b40b4ac8684110b3628219caebc360bfa1544916dddaba"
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
