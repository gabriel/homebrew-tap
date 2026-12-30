class Swiftdepot < Formula
  desc "Restore locked Swift dependencies for Xcode and Swift Package Manager"
  homepage "https://github.com/gabriel/swift-depot"
  url "https://github.com/gabriel/swift-depot/releases/download/v0.2.2/swiftdepot-v0.2.2-macos-arm64.tar.gz"
  sha256 "bb663882e458f3dee70ec19421ba057dd69c22a87cc41d2b42911d21b66211ad"
  license "AGPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "swiftdepot"
    doc.install "README.md", "docs"
  end

  test do
    assert_equal "swiftdepot #{version}", shell_output("#{bin}/swiftdepot --version").strip

    inventory = JSON.parse(shell_output("#{bin}/swiftdepot --cache . --json cache inspect"))
    assert_equal "inspect", inventory.fetch("operation")
    assert_empty inventory.fetch("graphs")
  end
end
