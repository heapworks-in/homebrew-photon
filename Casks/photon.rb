# photon: Homebrew cask template; the release workflow fills 0.1.18-alpha.1 and 730bd7f82ee51918d5dfcd54c8605b60854930d1c2fa061bfbebb00e79938259.
cask "photon" do
  version "0.1.18-alpha.1"
  sha256 "730bd7f82ee51918d5dfcd54c8605b60854930d1c2fa061bfbebb00e79938259"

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
