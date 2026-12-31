cask "playlisted" do
  version "1.12.0"
  sha256 "5078ac17aa07a558b2ae6f95f70a48e4f8284bf2cbc777d51f2a534f47e09bbb"

  url "https://github.com/isayushsingh/playlisted/releases/download/v#{version}/Playlisted.zip"
  name "Playlisted"
  desc "See which of your playlists already have the song playing in Apple Music"
  homepage "https://isayushsingh.github.io/playlisted/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Playlisted.app"

  # Not notarized yet: without this, macOS asks you to allow it in
  # System Settings › Privacy & Security before it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Playlisted.app"]
  end

  uninstall quit: "io.github.playlisted"

  zap trash: [
    "~/Library/Application Support/Playlisted",
    "~/Library/Caches/Playlisted",
    "~/Library/Preferences/io.github.playlisted.plist",
  ]

  caveats <<~EOS
    Playlisted is open source but not notarized by Apple yet, so this cask
    removes the download quarantine to let it open without a warning.
    Source: https://github.com/isayushsingh/playlisted

    On first launch macOS asks to let Playlisted control Music: allow it.
  EOS
end
