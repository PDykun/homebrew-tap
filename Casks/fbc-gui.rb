cask "fbc-gui" do
  arch arm: "arm64", intel: "x64"

  version "2.20.434"
  sha256 arm:   "eb8a82c5aa6d14ad12540b79fe5a529c7bb2b325350ccd2cd07537c2ccf58139",
         intel: "c9e96e244e3a44a148722abcacc5bfee497196ba5859e8081ec535a7811dab8b"

  url "https://github.com/PDykun/fbc-gui/releases/download/v2.20/FBC_GUI_v2.20_macos_#{arch}.dmg",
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
