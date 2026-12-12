# Homebrew Cask for Kalfy. Rendered by tools/cask-render.sh (version, url and sha256 come from the release).
# The rendered file is Casks/kalfy.rb in the public tap repository. Do not edit the rendered copy by hand.
cask "kalfy" do
  version "1.0.8-pilot.19"
  sha256 "e782a533d1cfacafa7b79f82b1ea1768f4a698d2a1472f1383178118e503980a"

  url "https://github.com/kalfyhq/kalfy-releases/releases/download/v\#\{version\}/Kalfy-\#\{version\}.dmg"
  name "Kalfy"
  desc "Desktop app where AI coding agents do the work and you stay in charge"
  homepage "https://github.com/kalfyhq/kalfy-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The release is an Apple-notarized build for Apple silicon. The app updates itself.
  depends_on arch: :arm64
  auto_updates true

  app "Kalfy.app"
end
