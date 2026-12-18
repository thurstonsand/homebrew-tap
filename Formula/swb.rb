class Swb < Formula
  desc "Manage coding agent sessions in tmux"
  homepage "https://github.com/thurstonsand/agent-switchboard"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.21.4/swb-darwin-arm64"
      sha256 "ba1dad62296ae30a07d881d348d26d00246fece3d61ab5df30aee03d225bf735"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.21.4/swb-linux-x64"
      sha256 "fcb6946ccbd64528f06bce8165e84f5b93c9883dc85d829400873b983fd08424"
    end
  end

  def install
    bin.install Dir["swb-*"].first => "swb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/swb --version").strip
  end
end
