cask "donald-d500" do
  version "0.7.0"
  sha256 "6ffd3cb1a6bbc9a0f391f3316ed231045bda416850136aa0c361f6d29ae29b28"

  url "https://github.com/Michi71/Donald_D500/releases/download/v#{version}/DonaldD500-#{version}-macOS.zip"
  name "Donald D500"
  desc "Linear Arithmetic synthesizer plugin"
  homepage "https://github.com/Michi71/Donald_D500"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Standalone/Donald D500.app"
  audio_unit_plugin "AU/Donald D500.component"
  vst3_plugin "VST3/Donald D500.vst3"
  artifact "CLAP/Donald D500.clap", target: "#{Dir.home}/Library/Audio/Plug-Ins/CLAP/Donald D500.clap"

  uninstall quit: "de.michi71.donaldd500"

  # The user's own presets (in Music or Documents) are left alone on purpose.
  zap trash: [
    "~/Library/Application Support/Donald D500.settings",
    "~/Library/Preferences/de.michi71.donaldd500.plist",
  ]
end
