# photon: Homebrew cask template; the release workflow fills 0.1.19-alpha.1 and 74593b495e3711eec542525d3b7b1df8e3b5d65604b809b79dea67f3732ca02c.
cask "photon" do
  version "0.1.19-alpha.1"
  sha256 "74593b495e3711eec542525d3b7b1df8e3b5d65604b809b79dea67f3732ca02c"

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
