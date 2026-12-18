cask "sekhmetx" do
  arch arm: "arm64"

  version "0.9.48"
  sha256 "4e50c38d77781165906ada3771d24554ee5c282c1a8b4386ebeacb289c3a3349"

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
