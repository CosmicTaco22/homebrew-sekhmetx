cask "sekhmetx" do
  arch arm: "arm64"

  version "0.9.50"
  sha256 "b8fa5b98d892c8c20ca11f22740ad04f4abe39a965eccfb6225573e67008c3a8"

  url "https://github.com/CosmicTaco22/SekhmetX/releases/download/v#{version}/sekhmetx-v#{version}-macos-#{arch}-app.zip",
      verified: "github.com/CosmicTaco22/SekhmetX/"
  name "SekhmetX"
  desc "Fast, native DICOM viewer rebuilt in Rust from IsiX"
  homepage "https://github.com/CosmicTaco22/SekhmetX"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "SekhmetX.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/SekhmetX.app"],
                   must_succeed: false
    system_command "/usr/bin/codesign",
                   args: ["--force", "--deep", "--sign", "-", "#{appdir}/SekhmetX.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/SekhmetX",
    "~/Library/Caches/SekhmetX",
    "~/Library/Preferences/com.sekhmetx.viewer.plist",
  ]
end
