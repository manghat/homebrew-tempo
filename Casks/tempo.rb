cask "tempo" do
  version "2.5"
  sha256 "bbc292fa75a206931416cd6fce813f0dbb8420ce983d4c1231f97d51dfefa511"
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
