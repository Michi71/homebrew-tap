cask "tonewerk" do
  version "0.7.0"
  sha256 "9a2b79b15d09511ddd79f9c8822bc7ca2d4f19021aa9eeda8bf0c496d31edc0d"

  url "https://github.com/Michi71/ToneWerk/releases/download/v#{version}/ToneWerk-#{version}-macOS.zip"
  name "ToneWerk"
  desc "Electric and acoustic keyboard instruments plugin"
  homepage "https://github.com/Michi71/ToneWerk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Standalone/ToneWerk.app"
  audio_unit_plugin "AU/ToneWerk.component"
  vst3_plugin "VST3/ToneWerk.vst3"
  artifact "CLAP/ToneWerk.clap", target: "#{Dir.home}/Library/Audio/Plug-Ins/CLAP/ToneWerk.clap"

  uninstall quit: "de.michi71.tonewerk"

  # The user's own presets (in Music or Documents) are left alone on purpose.
  zap trash: [
    "~/Library/Application Support/ToneWerk.settings",
    "~/Library/Preferences/de.michi71.tonewerk.plist",
  ]
end
