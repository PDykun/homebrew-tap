cask "fbc-gui" do
  arch arm: "arm64", intel: "x64"

  version "2.19.385"
  sha256 arm:   "625c7ee0de412dbf222488ceae224607903675b52b2d796462dc51862a6029fb",
         intel: "c6bcfd4624cb2bb9c3cba7d2ea9d23ad2a0b369f1791ebe1f35d362e1323aa22"

  url "https://github.com/PDykun/fbc-gui/releases/download/v2.19/FBC_GUI_v2.19_macos_#{arch}.dmg",
      verified: "github.com/PDykun/fbc-gui/"
  name "FBC GUI"
  desc "Desktop FB2/EPUB/MOBI converter, visual CSS & E Ink studio, INPX library and e-reader hub"
  homepage "https://pashka.eu/fbc_gui/"

  livecheck do
    url "https://github.com/PDykun/fbc-gui/releases/latest/download/version.json"
    strategy :json do |json|
      next if json["version"].blank? || json["build"].blank?

      "#{json["version"]}.#{json["build"]}"
    end
  end

  depends_on formula: "libmtp"
  depends_on macos: ">= :ventura"

  app "FBC GUI.app"
end
