class Agnix < Formula
  desc "Lint AI agent configuration files"
  homepage "https://github.com/agent-sh/agnix"
  url "https://github.com/agent-sh/agnix/archive/refs/tags/v0.66.0.tar.gz"
  sha256 "270ab456feba381531c60411853a479fa4825d31ff5ca0fa2b35c677e4863bbc"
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
