class ProjectKit < Formula
  include Language::Python::Shebang

  desc "Create and manage Mac apps, iOS apps and Rust tools with mise"
  homepage "https://github.com/gabriel/project-kit"
  url "https://github.com/gabriel/project-kit/releases/download/v0.1.1/project-kit-0.1.1.tar.gz"
  sha256 "281546ae45d8e2fed7f3a4cee44cadefb8574ec12c944c9ed10975e3f3593dea"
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

    system bin/"project-kit", "new", "mac-ios", "Notes", "--bundle-id", "org.example.Notes"
    tasks = (testpath/"Notes/mise.toml").read
    assert_match "[tasks.beta]", tasks
    assert_match "[tasks.testflight]", tasks
    assert_match "org.example.Notes", (testpath/"Notes/project.yml").read
    assert_path_exists testpath/"Notes/scripts/beta.sh"
    assert_path_exists testpath/"Notes/scripts/testflight.py"

    system bin/"project-kit", "new", "rust", "note-tool"
    assert_match 'name = "note-tool"', (testpath/"note-tool/Cargo.toml").read
    assert_path_exists testpath/"note-tool/src/main.rs"
  end
end
