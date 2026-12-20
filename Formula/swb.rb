class Swb < Formula
  desc "Manage coding agent sessions in tmux"
  homepage "https://github.com/thurstonsand/agent-switchboard"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.23.0/swb-darwin-arm64"
      sha256 "78dbabf312c6a607d572b5d54c43293b8c01930a063b79f0720251dee1c21457"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.23.0/swb-linux-x64"
      sha256 "08d47a79cc641ae9bbce6f21f1700337b7fef151ea01349a0d900848888996b7"
    end
  end

  def install
    bin.install Dir["swb-*"].first => "swb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/swb --version").strip
  end
end
