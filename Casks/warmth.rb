cask "warmth" do
  version "1.1.0"
  sha256 "93f1be4873b43232e769db533e0bd22b45159ecec048f8d493333fecdcffbfba"

  url "https://github.com/freechie/warmth/releases/download/v#{version}/Warmth.dmg"
  name "Warmth"
  desc "Menu bar and CLI control for macOS Night Shift with gradual evening ramp"
  homepage "https://warmth.jrmolina.workers.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Warmth.app"
  binary "#{appdir}/Warmth.app/Contents/Helpers/warmth"

  zap trash: [
    "~/Library/Application Support/warmth",
    "~/Library/Application Support/io.github.freechie.warmth",
    "~/Library/Preferences/io.github.freechie.warmth.plist",
  ]

  caveats <<~EOS
    Warmth is currently ad-hoc signed (not yet notarized).
    If macOS blocks first launch, open System Settings -> Privacy & Security -> Open Anyway,
    or run:
      xattr -dr com.apple.quarantine /Applications/Warmth.app
  EOS
end
