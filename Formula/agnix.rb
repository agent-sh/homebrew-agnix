class Agnix < Formula
  desc "Lint AI agent configuration files"
  homepage "https://github.com/agent-sh/agnix"
  url "https://github.com/agent-sh/agnix/archive/refs/tags/v0.66.1.tar.gz"
  sha256 "c4d2deab7c1848d791e267b051e9822de602c3a84ae69abddfbb8b2b9e0bfef3"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/agent-sh/agnix.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/agnix-cli")
  end

  test do
    (testpath/"SKILL.md").write <<~EOS
      ---
      name: Test-Skill
      description: Use when testing skill name validation.
      ---
      Test body
    EOS

    output = shell_output("#{bin}/agnix --format json .", 1)
    diagnostics = JSON.parse(output).fetch("diagnostics")
    assert_includes diagnostics.map { |diagnostic| diagnostic.fetch("rule") }, "AS-004"
  end
end
