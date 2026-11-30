cask "fbc-gui" do
  arch arm: "arm64", intel: "x64"

  version "2.16"
  sha256 arm:   "74659b3f086e696f82bc753904e600c193532856b404b7335d9ec55315b8c3b5",
         intel: "54318d374c928e313ca0cd9aaf91e6334c4c121e393e1406bba669fcc2400cea"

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
