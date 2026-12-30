class ProjectKit < Formula
  include Language::Python::Shebang

  desc "Create and manage Mac apps, iOS apps and Rust tools with mise"
  homepage "https://github.com/gabriel/project-kit"
  url "https://github.com/gabriel/project-kit/releases/download/v0.1.3/project-kit-0.1.3.tar.gz"
  sha256 "1428a8da47e98994f33a563501306c5830d4db23f7496ce09d48cafa6699aabd"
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

    system bin/"project-kit", "new", "rust", "note-tool"
    assert_match 'name = "note-tool"', (testpath/"note-tool/Cargo.toml").read
    assert_path_exists testpath/"note-tool/src/main.rs"
    refute_match "swift-depot", (testpath/"note-tool/mise.toml").read
  end
end
