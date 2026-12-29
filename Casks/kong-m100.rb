cask "kong-m100" do
  version "1.4.8"
  sha256 "f609ce8337d6a6c62bb9a3c693b4449fa30881d3255c693fcd3c8634f834912d"

  url "https://github.com/Michi71/Kong_M100/releases/download/v#{version}/KongM100-#{version}-macOS.zip"
  name "Kong M100"
  desc "Sample-and-synthesis workstation synthesizer plugin"
  homepage "https://github.com/Michi71/Kong_M100"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Standalone/Kong M100.app"
  audio_unit_plugin "AU/Kong M100.component"
  vst3_plugin "VST3/Kong M100.vst3"
  artifact "CLAP/Kong M100.clap", target: "#{Dir.home}/Library/Audio/Plug-Ins/CLAP/Kong M100.clap"

  uninstall quit: "de.michi71.kongm100"

  # The user's own presets (in Music or Documents) are left alone on purpose.
  zap trash: [
    "~/Library/Application Support/Kong M100.settings",
    "~/Library/Preferences/de.michi71.kongm100.plist",
  ]
end
