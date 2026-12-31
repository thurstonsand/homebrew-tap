class Swb < Formula
  desc "Manage coding agent sessions in tmux"
  homepage "https://github.com/thurstonsand/agent-switchboard"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.25.1/swb-darwin-arm64"
      sha256 "5c8c32d5ba4f560a1840efa5bf65da0ffd23951cb1a0fbb0eb4b58424f8c896f"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.25.1/swb-linux-x64"
      sha256 "be05f58b666d62fa7e30ad8872b7cad2d42f642a3bacd8facb6b46872e8ee712"
    end
  end

  def install
    bin.install Dir["swb-*"].first => "swb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/swb --version").strip
  end
end
