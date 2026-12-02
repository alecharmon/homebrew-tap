cask "rex-orb" do
  version "0.1.1"
  sha256 "a4b15c6637df807d9d2ec7751bdb8b83cd27d153a21f460f52d97a4230cfab87"

  url "https://github.com/alecharmon/rex-orb/releases/download/v#{version}/rex-orb-#{version}.zip"
  name "RexOrb"
  desc "Floating session orb overlay for Rex"
  homepage "https://github.com/alecharmon/rex-orb"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "RexOrb.app"

  # The download is ad-hoc signed, not notarized: clear the quarantine flag that
  # would otherwise let Gatekeeper offer to move the app to the Trash.
  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/RexOrb.app"],
                   sudo: false
  end

  uninstall quit: "com.alecharmon.rex-orb"

  caveats <<~EOS
    rex-orb is ad-hoc signed rather than notarized. If macOS says the app
    "cannot be opened because the developer cannot be verified", run:

      xattr -dr com.apple.quarantine /Applications/RexOrb.app

    There is no Dock icon: right-click the orb and choose "Quit Rex Orb" to stop it.
  EOS
end
