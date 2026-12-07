class BoatFleet < Formula
  desc "Pixel-art TUI for your Boat sandbox VMs"
  homepage "https://github.com/alecharmon/boat-fleet"
  url "https://github.com/alecharmon/boat-fleet/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "e59b263175da1fa28edd8550f9f725eaa07d8d11924bdd5cb86eae2a32cce02a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "--omit=dev", *std_npm_args(prefix: false)
    libexec.install "app.ts", "assets", "node_modules", "package.json"
    (bin/"boat-fleet").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/app.ts" "$@"
    SH
  end

  test do
    assert_path_exists libexec/"assets/ships.json"
    assert_path_exists libexec/"node_modules/tui/package.json"
  end
end
