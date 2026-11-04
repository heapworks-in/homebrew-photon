# photon: Homebrew cask template; the release workflow fills 0.1.17-alpha.1 and 08a33893ab7e35612505a32fc674123a33f84e0ddf8e3a536dd1065851b05aee.
cask "photon" do
  version "0.1.17-alpha.1"
  sha256 "08a33893ab7e35612505a32fc674123a33f84e0ddf8e3a536dd1065851b05aee"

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
