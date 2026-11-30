class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.3-dev-46435877203-14966d0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-46435877203-14966d0/ghosttykit_0.8.3-dev-46435877203-14966d0_darwin_arm64.zip"
      sha256 "338df68518668bad46496c4e650864e391231b5a35a3325592e87c7310cfcedf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-46435877203-14966d0/ghosttykit_0.8.3-dev-46435877203-14966d0_linux_arm64.zip"
      sha256 "450d8d96938d9a6d64a889f234318f80a2d104ddeb215b48f0a24c362a68c153"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-46435877203-14966d0/ghosttykit_0.8.3-dev-46435877203-14966d0_linux_amd64.zip"
      sha256 "5b91839883dce3445ef11e30853942ae7ce978cbb3ddcc4a0f6199ef539bc604"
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
    assert_match "gty 0.8.3-dev-46435877203-14966d0 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.3-dev-46435877203-14966d0", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
