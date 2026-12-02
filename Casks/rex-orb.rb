cask "rex-orb" do
  version "0.1.0"
  sha256 "5b388ca3ecf14e39c4812ca012d1d4fe719a2c356acec90aca332ae6a3c68840"

  url "https://github.com/alecharmon/rex-orb/releases/download/v#{version}/rex-orb-#{version}.zip"
  name "RexOrb"
  desc "Floating session orb overlay for Rex"
  homepage "https://github.com/alecharmon/rex-orb"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "RexOrb.app"

  uninstall quit: "com.alecharmon.rex-orb"

  zap trash: [
    "~/.config/rex/orb.json",
  ]
end
