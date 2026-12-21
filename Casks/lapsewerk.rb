cask "lapsewerk" do
  version "0.4.0"
  sha256 "981f47d490b148136f273aed39966e38b0d454b8a0b6f56c9022d1d3be6dd084"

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
