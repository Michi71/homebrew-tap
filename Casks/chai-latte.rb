cask "chai-latte" do
  version "0.1.4"
  sha256 "ea0ec61ddf0a2fc9afcf69473d4d234698e1510a2281ece0975f7dc07dfb0e46"

  url "https://github.com/Michi71/ChaiLatte/releases/download/v#{version}/ChaiLatte-#{version}-macOS.zip"
  name "Chai Latte"
  desc "String machine plugin"
  homepage "https://github.com/Michi71/ChaiLatte"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Standalone/Chai Latte.app"
  audio_unit_plugin "AU/Chai Latte.component"
  vst3_plugin "VST3/Chai Latte.vst3"
  artifact "CLAP/Chai Latte.clap", target: "#{Dir.home}/Library/Audio/Plug-Ins/CLAP/Chai Latte.clap"

  uninstall quit: "de.michi71.chailatte"

  # The user's own presets (in Music or Documents) are left alone on purpose.
  zap trash: [
    "~/Library/Application Support/Chai Latte.settings",
    "~/Library/Preferences/de.michi71.chailatte.plist",
  ]
end
