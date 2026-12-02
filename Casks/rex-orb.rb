cask "rex-orb" do
  version "0.2.1"
  sha256 "fa186d16dee924e07d03e1cbd4f7d8d352e185545130411ecdf6f903cdcd6624"

  url "https://github.com/alecharmon/rex-orb/releases/download/v#{version}/rex-orb-#{version}-universal.zip"
  name "RexOrb"
  desc "Floating session orb overlay for Rex"
  homepage "https://github.com/alecharmon/rex-orb"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "RexOrb.app"

  # The download is ad-hoc signed, not notarized: clear the quarantine flag that
  # would otherwise let Gatekeeper offer to move the app to the Trash.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/RexOrb.app"]
  end

  uninstall quit: "com.alecharmon.rex-orb"

  caveats <<~EOS
    rex-orb is ad-hoc signed rather than notarized. If macOS says the app
    "cannot be opened because the developer cannot be verified", run:

      xattr -dr com.apple.quarantine /Applications/RexOrb.app

    There is no Dock icon: right-click the orb and choose "Quit Rex Orb" to stop it.
  EOS
end
