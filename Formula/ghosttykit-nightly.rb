class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.3-dev-47125060543-0baeb27"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47125060543-0baeb27/ghosttykit_0.8.3-dev-47125060543-0baeb27_darwin_arm64.zip"
      sha256 "f8064291d9ce37c199b36b73c495427fc8a45cfef4752551714e142cfb7385d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47125060543-0baeb27/ghosttykit_0.8.3-dev-47125060543-0baeb27_linux_arm64.zip"
      sha256 "5470b621baa9159e1ed4de6eb3090248e1debd3b765586a0092e68e23dd51a68"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47125060543-0baeb27/ghosttykit_0.8.3-dev-47125060543-0baeb27_linux_amd64.zip"
      sha256 "8ba3c457935200ea7df1be45a170e1d61e98cdbfb8427abe93f5bf82f6e3f18d"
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
    assert_match "gty 0.8.3-dev-47125060543-0baeb27 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.3-dev-47125060543-0baeb27", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
