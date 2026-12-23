cask "glance" do
  version "0.17.0"
  sha256 "063698c0443368ae5a17c1ca7e371178a75e3ed4c1d2b8e1b3c4f175dc465384"

  url "https://github.com/ncrohn/glance/releases/download/v#{version}/Glance_#{version}_aarch64.dmg"
  name "Glance"
  desc "Lightweight markdown viewer and editor"
  homepage "https://github.com/ncrohn/glance"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Glance.app"

  zap trash: [
    "~/.glance",
    "~/Library/Application Support/com.escapementlabs.glance",
    "~/Library/Caches/com.escapementlabs.glance",
    "~/Library/Preferences/com.escapementlabs.glance.plist",
    "~/Library/WebKit/com.escapementlabs.glance",
  ]
end
