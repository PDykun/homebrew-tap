cask "fbc-gui" do
  arch arm: "arm64", intel: "x64"

  version "2.21.462"
  sha256 arm:   "bdb20f0ea1a7dcb236236850111fc2e2d8f5391c8e1feddaea958aac732b2df6",
         intel: "eb833bb7b1218ebcdea692cb91fe835e912b2852b8311bc9e5449c484b7c3b94"

  url "https://github.com/PDykun/fbc-gui/releases/download/v2.21/FBC_GUI_v2.21_macos_#{arch}.dmg",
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
