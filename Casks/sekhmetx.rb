cask "sekhmetx" do
  arch arm: "arm64"

  version "0.9.49"
  sha256 "b108215abcc11a1658fb27c647ef2246bb6797c87e300049b0830199c34403cc"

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
