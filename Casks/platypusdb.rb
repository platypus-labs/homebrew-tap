cask "platypusdb" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.15"
  sha256 arm:   "d7b201a34e8a7ba14bc8a38ac8a8751ac318c1dfdd82ca4992a84efcae6b9ffc",
         intel: "334d8389024adba16fd8ec55bc4d9b257cf6f360bf25b850554bead3ff6da5f8"

  url "https://github.com/platypus-labs/platypus-db/releases/download/v#{version}/PlatypusDB_#{version}_#{arch}.dmg"
  name "PlatypusDB"
  desc "Fast, lightweight SQL client"
  homepage "https://github.com/platypus-labs/platypus-db"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :catalina"

  app "PlatypusDB.app"

  # Until the app is signed and notarized by Apple, Gatekeeper refuses to open it at first.
  caveats <<~EOS
    PlatypusDB is not signed by Apple yet. The first time, open it from Finder with
    right-click > Open, or remove the quarantine flag:
      xattr -dr com.apple.quarantine "#{appdir}/PlatypusDB.app"
  EOS

  zap trash: [
    "~/Library/Application Support/dev.platypusdb.desktop",
    "~/Library/Caches/dev.platypusdb.desktop",
    "~/Library/Logs/dev.platypusdb.desktop",
    "~/Library/WebKit/dev.platypusdb.desktop",
  ]
end
