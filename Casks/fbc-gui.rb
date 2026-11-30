cask "fbc-gui" do
  arch arm: "arm64", intel: "x64"

  version "2.16"
  sha256 arm:   "fb6129bfdc804291bba29a94409b888af28a8d2bf408adc16b7ddeff894f3c20",
         intel: "213a13c919a436388d9ca2824adef954e2615a20d36f9ef26abae159144f6936"

  url "https://github.com/PDykun/fbc-gui/releases/download/v#{version}/FBC_GUI_v#{version}_macos_#{arch}.dmg",
      verified: "github.com/PDykun/fbc-gui/"
  name "FBC GUI"
  desc "Desktop FB2/EPUB/MOBI converter, visual CSS & E Ink studio, INPX library and e-reader hub"
  homepage "https://pashka.eu/fbc_gui/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "libmtp"
  depends_on macos: ">= :ventura"

  app "FBC GUI.app"
end
