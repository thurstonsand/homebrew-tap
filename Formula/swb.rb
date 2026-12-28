class Swb < Formula
  desc "Manage coding agent sessions in tmux"
  homepage "https://github.com/thurstonsand/agent-switchboard"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.25.0/swb-darwin-arm64"
      sha256 "f0b3c494d379ed21d104f7482713cb395d19092bb9816e9bc567207dcdd9b3d6"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/thurstonsand/agent-switchboard/releases/download/v0.25.0/swb-linux-x64"
      sha256 "6c06e263a4c76e9db275f33a1c5b30d1842bd32b0be57b1dc9b2434239ea61a1"
    end
  end

  def install
    bin.install Dir["swb-*"].first => "swb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/swb --version").strip
  end
end
