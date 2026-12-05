cask "yobi" do
  arch arm: "arm64", intel: "x64"

  version "1.15.0"
  sha256 arm:   "e6a7a711cc2e7838c55f37527e1018e2bc7a4fffc30a351109628968ca4fa9bb",
         intel: "e45b2242a00ba6fd40f4284bf1fc23ae9c313dc6e8e363d1ccc0edd5df913623"

  url "https://github.com/WellWells/yobi/releases/download/v#{version}/Yobi-#{version}-mac-#{arch}.dmg"
  name "Yobi"
  desc "AI automation for the desktop that needs no AI API key"
  homepage "https://github.com/WellWells/yobi"

  depends_on macos: :ventura

  app "Yobi.app"

  # Yobi is not notarized; without this Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Yobi.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Yobi",
    "~/Library/Logs/Yobi",
    "~/Library/Preferences/com.wellstsai.yobi.plist",
    "~/Library/Saved Application State/com.wellstsai.yobi.savedState",
  ]
end
