cask "lapsewerk" do
  version "0.4.8"
  sha256 "9afa22ab869d27ea853c91a9803158dde204444e57e468401ba45e0e2f266f07"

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
