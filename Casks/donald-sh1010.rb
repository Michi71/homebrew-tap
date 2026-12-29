cask "donald-sh1010" do
  version "0.5.3"
  sha256 "f5c7dcb42fbb8cbfdc53c04ba78af0a6c504f8d97229ce6f82f75de55ad03f53"

  url "https://github.com/Michi71/Donald_SH1010/releases/download/v#{version}/DonaldSH1010-#{version}-macOS.zip"
  name "Donald SH1010"
  desc "Virtual-analogue synthesizer plugin"
  homepage "https://github.com/Michi71/Donald_SH1010"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Standalone/Donald SH1010.app"
  audio_unit_plugin "AU/Donald SH1010.component"
  vst3_plugin "VST3/Donald SH1010.vst3"
  artifact "CLAP/Donald SH1010.clap", target: "#{Dir.home}/Library/Audio/Plug-Ins/CLAP/Donald SH1010.clap"

  uninstall quit: "de.michi71.donaldsh1010"

  # The user's own presets (in Music or Documents) are left alone on purpose.
  zap trash: [
    "~/Library/Application Support/Donald SH1010.settings",
    "~/Library/Preferences/de.michi71.donaldsh1010.plist",
  ]
end
