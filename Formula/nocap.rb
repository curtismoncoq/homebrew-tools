class Nocap < Formula
  desc "Readable, attributable transcripts of YouTube videos from the command-line"
  homepage "https://github.com/curtismoncoq/nocap"
  url "https://github.com/curtismoncoq/nocap/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "09ccd72270ed1600bb0d3f69baf6079852d2658752a5fb028ef5d8991e2b39b7"
  license "MIT"

  bottle do
    root_url "https://github.com/curtismoncoq/homebrew-tools/releases/download/nocap-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "4ffbb4d1ae32926582ed3985a8b6cbc9de0c04d1a56ce722f966608003a2fc0f"
    sha256 cellar: :any,                 x86_64_linux: "df7c8f3d090ef78eb110ed86216abfcfccc6da8ee1f37bcdeb0ead03ff74f946"
  end

  depends_on "rust" => :build
  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "yt-dlp"

  on_macos do
    depends_on "cmake" => :build
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    system "cargo", "install", *std_cargo_args
    prefix.install "THIRD-PARTY-NOTICES.md"
    pkgshare.install "skills"
  end

  def caveats
    <<~EOS
      To teach a coding agent to use nocap, copy its skill. For Claude Code:
        mkdir -p ~/.claude/skills
        cp -R #{opt_pkgshare}/skills/nocap ~/.claude/skills/
      For Codex and Antigravity:
        mkdir -p ~/.agents/skills
        cp -R #{opt_pkgshare}/skills/nocap ~/.agents/skills/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nocap --version")
    assert_match "error[INVALID_INPUT]", shell_output("#{bin}/nocap https://example.com 2>&1", 2)
    # Offline: finds yt-dlp, ffmpeg and deno, and contacts nothing.
    assert_match "yt-dlp", shell_output("#{bin}/nocap doctor --json")
  end
end
