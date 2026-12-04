# photon: Homebrew cask template; the release workflow fills 0.1.20-alpha.1 and 5b8f70adb37552ccb7bcea7098537671f57b001ccf2417a57a43cb8c6fb7d6cc.
cask "photon" do
  version "0.1.20-alpha.1"
  sha256 "5b8f70adb37552ccb7bcea7098537671f57b001ccf2417a57a43cb8c6fb7d6cc"

  url "https://github.com/heapworks-in/photon/releases/download/photon-v#{version}/Photon-aarch64.dmg"
  name "Photon"
  desc "Fast native terminal and code editor"
  homepage "https://github.com/heapworks-in/photon"

  depends_on arch: :arm64

  app "Photon.app"
  binary "#{appdir}/Photon.app/Contents/MacOS/cli", target: "photon"

  # Alpha builds aren't notarized yet, so Gatekeeper would refuse to open them.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Photon.app"]
  end

  zap trash: [
    "~/Library/Application Support/Photon",
    "~/Library/Logs/Photon",
  ]
end
