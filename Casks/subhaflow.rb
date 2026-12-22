cask "subhaflow" do
  version "1.0.0"
  sha256 "b4790d1799a49ac639ef3e135a86b46e55cb835a12884d0d378ce72457781ac2" # Replace with the SHA-256 printed by scripts/publish-release.sh on each release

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
