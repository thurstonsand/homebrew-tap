class Swb < Formula
  desc "Manage coding agent sessions in tmux"
  homepage "https://github.com/thurstonsand/agent-switchboard"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.22.0/swb-darwin-arm64"
      sha256 "ebe9d3fdcc5a2710b2be12f9fee2701db91ba702fefb255fbf89cc8b8f92f982"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.22.0/swb-linux-x64"
      sha256 "67b0f588aa128b7815bd5cd747350d1bcf3bef1e4108082621db1b1eba78c033"
    end
  end

  def install
    bin.install Dir["swb-*"].first => "swb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/swb --version").strip
  end
end
