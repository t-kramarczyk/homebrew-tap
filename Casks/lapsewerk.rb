cask "lapsewerk" do
  version "0.4.7"
  sha256 "069a24ddad0eef03d4cd2ceb7933ab9c626345081bd8d9c58757151d7736b619"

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
