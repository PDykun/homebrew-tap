cask "fbc-gui" do
  arch arm: "arm64", intel: "x64"

  version "2.18.320"
  sha256 arm:   "ea1f0de67051b48a4ccfcd410a0e1e92a56786b94d24d0e57d5d01043fc19d5c",
         intel: "2507ccb29d60d57576e44538a5f2b452cba9db6885058157d81903a11fe4e7c5"

  url "https://github.com/PDykun/fbc-gui/releases/download/v2.18/FBC_GUI_v2.18_macos_#{arch}.dmg",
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
