class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.5-dev-51111047754-d935d3a"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.5-dev-51111047754-d935d3a/ghosttykit_0.8.5-dev-51111047754-d935d3a_darwin_arm64.zip"
      sha256 "86695f4cd1e56fd0ee1fa6c78ee684b63c099b1b672fb30767b6c76298d36160"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.5-dev-51111047754-d935d3a/ghosttykit_0.8.5-dev-51111047754-d935d3a_linux_arm64.zip"
      sha256 "017ee489599a2fc612adbaeff144a8d46b6ba8dce19617753dc8a6a541368bb7"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.5-dev-51111047754-d935d3a/ghosttykit_0.8.5-dev-51111047754-d935d3a_linux_amd64.zip"
      sha256 "5872d052178f221807ba30976fa04255545ff02a4f1c3c2d3424323d1d6daa9f"
    end
  end

  conflicts_with "ghosttykit", because: "both install gty"

  def install
    bin.install "bin/gty"
    return unless OS.mac?

    prefix.install "GhosttyKitD.app"
    bin.install_symlink prefix/"GhosttyKitD.app/Contents/MacOS/ghosttykitd" => "ghosttykitd"
  end

  service do
    run macos: [opt_prefix/"GhosttyKitD.app/Contents/MacOS/ghosttykitd"]
    keep_alive true
    working_dir var
    log_path var/"log/ghosttykitd.log"
    error_log_path var/"log/ghosttykitd.log"
  end

  def caveats
    notice = "This formula tracks nightly builds from GhosttyKit main and may break.\n\n"
    if OS.mac?
      notice + <<~EOS
        Start Ghostty, then start the GhosttyKit daemon:

          brew services start #{full_name}

        On first start, macOS should ask for permission to let GhosttyKitD control Ghostty.
        Grant access, then verify the install with:

          gty doctor
      EOS
    else
      notice + <<~EOS
        This installs the gty CLI only. The GhosttyKit daemon is macOS-only, so gty here
        serves SSH sessions bridged from a macOS host by gty ssh.
      EOS
    end
  end

  test do
    assert_match "gty 0.8.5-dev-51111047754-d935d3a protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.5-dev-51111047754-d935d3a", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
