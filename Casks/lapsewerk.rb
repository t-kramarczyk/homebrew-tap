cask "lapsewerk" do
  version "0.4.6"
  sha256 "bc304de9b6de44cdb9bdd5316d363ddbb3ed433eb8c606067b37810a457cb653"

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
