class Swb < Formula
  desc "Manage coding agent sessions in tmux"
  homepage "https://github.com/thurstonsand/agent-switchboard"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.24.0/swb-darwin-arm64"
      sha256 "1da9e7a5b7fb680912f5dbda2dc172bddbd0c581236e11232b1e91dd9cbd7d47"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.24.0/swb-linux-x64"
      sha256 "af2e381c566a8dd352a5ed3322555ec724aa7e573c3865b002ad63c1e78b984a"
    end
  end

  def install
    bin.install Dir["swb-*"].first => "swb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/swb --version").strip
  end
end
