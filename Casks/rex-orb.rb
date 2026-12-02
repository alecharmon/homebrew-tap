cask "rex-orb" do
  version "0.2.0"
  # TODO: replace with the sha256 of RexOrb-0.2.0-universal.zip from the
  # v0.2.0 GitHub Release before merging. (The GHA tap-bump in rex-orb
  # fills this automatically on subsequent releases if TAP_TOKEN is set.)
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/alecharmon/rex-orb/releases/download/v#{version}/RexOrb-#{version}-universal.zip"
  name "RexOrb"
  desc "Live Rex session orb overlay"
  homepage "https://github.com/alecharmon/rex-orb"

  depends_on macos: :sonoma

  app "RexOrb.app"

  zap trash: "~/.config/rex/orb.json"
end
