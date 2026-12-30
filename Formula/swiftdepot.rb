class Swiftdepot < Formula
  desc "Restore locked Swift dependencies for Xcode and Swift Package Manager"
  homepage "https://github.com/gabriel/swift-depot"
  url "https://github.com/gabriel/swift-depot/releases/download/v0.2.3/swiftdepot-v0.2.3-macos-arm64.tar.gz"
  sha256 "1f468558fb5eb79cfafc0d0633be544b940ab5825e5215d3f4e52b0edfe8dd3c"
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
