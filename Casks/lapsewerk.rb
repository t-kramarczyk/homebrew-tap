cask "lapsewerk" do
  version "0.3.2"
  sha256 "3a800b0ea723cc89b6f11568d3d1a2878e4142c816af5ac838225607450abc30"

  url "https://github.com/t-kramarczyk/lapsewerk/releases/download/v#{version}/Lapsewerk-#{version}.dmg"
  name "Lapsewerk"
  desc "Turns RAW photo series into time-lapse videos"
  homepage "https://lapsewerk.de/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lapsewerk.app"
  binary "#{appdir}/Lapsewerk.app/Contents/MacOS/lapsewerk"

  zap trash: "~/Library/Application Support/Lapsewerk"
end
