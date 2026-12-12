# Homebrew Cask for Kalfy. Rendered by tools/cask-render.sh (version, url and sha256 come from the release).
# The rendered file is Casks/kalfy.rb in the public tap repository. Do not edit the rendered copy by hand.
cask "kalfy" do
  version "1.0.8-pilot.24"
  sha256 "b31077c9e76a8476029cd68ac6f39a8cb863dbd0ba603bb2a5aeeec4f124765c"

  url "https://github.com/kalfyhq/kalfy-releases/releases/download/v#{version}/Kalfy-#{version}.dmg"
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
