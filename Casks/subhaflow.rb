cask "subhaflow" do
  version "1.0.1"
  sha256 "3e3a3486a59c310e25293a262f9e5cae7a5b381841c95baa07cf5dab696e2cdb"

  url "https://subhaflow.eacis.workers.dev/downloads/SubhaFlow-#{version}-Universal.dmg"
  name "SubhaFlow"
  desc "Native macOS media player powered by VLCKit 4 with keyboard-first UX"
  homepage "https://subhaflow.eacis.workers.dev"

  livecheck do
    url "https://subhaflow.eacis.workers.dev/api/releases"
    strategy :json do |json|
      json["latestVersion"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "SubhaFlow.app"

  caveats <<~EOS
    SubhaFlow is free and ad-hoc signed. If macOS Gatekeeper blocks first launch,
    reinstall with --no-quarantine or run:
      xattr -cr /Applications/SubhaFlow.app
  EOS

  zap trash: [
    "~/Library/Application Support/SubhaFlow",
    "~/Library/Caches/com.subhaflow.mediaplayer",
    "~/Library/Preferences/com.subhaflow.mediaplayer.plist",
    "~/Library/Saved Application State/com.subhaflow.mediaplayer.savedState",
  ]
end
