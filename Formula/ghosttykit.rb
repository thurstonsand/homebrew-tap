class Ghosttykit < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/v0.8.4/ghosttykit_0.8.4_darwin_arm64.zip"
      sha256 "ace9bfa8080153fa5a4527a2ce05847805cd3e434974078eab8a09dcb01f67ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/v0.8.4/ghosttykit_0.8.4_linux_arm64.zip"
      sha256 "3764f1d6b9adccc75973847b9cfef0d070f57454e4fdb921a97f62fc3dfdbd7c"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/v0.8.4/ghosttykit_0.8.4_linux_amd64.zip"
      sha256 "d450185e27016e3055d4213f89880a30a0d96b08904ffb34db729d39d8e69770"
    end
  end

  conflicts_with "ghosttykit-nightly", because: "both install gty"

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
    notice = ""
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
    assert_match "gty 0.8.4 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.4", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
