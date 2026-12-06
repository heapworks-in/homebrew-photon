# photon: Homebrew cask template; the release workflow fills 0.1.21-alpha.1 and 2b04a7d2450f848a0a8fefe84f8e1d23dec068f2fb6271acd39e15404700af16.
cask "photon" do
  version "0.1.21-alpha.1"
  sha256 "2b04a7d2450f848a0a8fefe84f8e1d23dec068f2fb6271acd39e15404700af16"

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
