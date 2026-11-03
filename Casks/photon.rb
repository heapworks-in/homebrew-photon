# photon: Homebrew cask template; the release workflow fills 0.1.16-alpha.1 and e2111e7c1bf30bd2a98b6e33bbecb01c08bc48861dd9d8d7238d13ce42b22b03.
cask "photon" do
  version "0.1.16-alpha.1"
  sha256 "e2111e7c1bf30bd2a98b6e33bbecb01c08bc48861dd9d8d7238d13ce42b22b03"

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
