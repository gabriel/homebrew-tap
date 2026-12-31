class ProjectKit < Formula
  include Language::Python::Shebang

  desc "Create and manage Mac apps, iOS apps and Rust tools with mise"
  homepage "https://github.com/gabriel/project-kit"
  url "https://github.com/gabriel/project-kit/releases/download/v0.1.4/project-kit-0.1.4.tar.gz"
  sha256 "66bfad0d2a7e7fa769353b2a0a19b09cc06e68fef1d98a141f6a91e64277df60"
  license "AGPL-3.0-only"

  depends_on "mise"
  depends_on "python@3.14"

  def install
    rewrite_shebang detected_python_shebang, "project-kit"
    libexec.install "project-kit", "VERSION", "dmg-requirements.txt", "templates"
    libexec.install Dir["*.py", "*.swift"]
    bin.install_symlink libexec/"project-kit"
  end

  test do
    assert_equal "project-kit #{version}", shell_output("#{bin}/project-kit --version").strip

    system bin/"project-kit", "new", "apple", "Notes", "--bundle-id", "org.example.Notes"
    tasks = (testpath/"Notes/mise.toml").read
    assert_match "[tasks.beta]", tasks
    assert_match "[tasks.testflight]", tasks
    assert_match '[tools."github:gabriel/swift-depot"]', tasks
    assert_match "[tasks.resolve]", tasks
    assert_match "org.example.Notes", (testpath/"Notes/project.yml").read
    assert_path_exists testpath/"Notes/scripts/beta.sh"
    assert_path_exists testpath/"Notes/scripts/testflight.py"
    assert_path_exists testpath/"Notes/scripts/packages.py"

    (testpath/"Library/Package.swift").write "// swift-tools-version: 6.3"
    system bin/"project-kit", "add", "swiftdepot", "Library"
    assert_predicate testpath/"Library/mise-tasks/swiftdepot", :executable?
    refute_path_exists testpath/"Library/mise.toml"

    system bin/"project-kit", "new", "rust", "note-tool"
    assert_match 'name = "note-tool"', (testpath/"note-tool/Cargo.toml").read
    assert_path_exists testpath/"note-tool/src/main.rs"
    refute_match "swift-depot", (testpath/"note-tool/mise.toml").read
  end
end
