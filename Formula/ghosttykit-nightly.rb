class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.3-dev-47115334559-7ed0da8"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47115334559-7ed0da8/ghosttykit_0.8.3-dev-47115334559-7ed0da8_darwin_arm64.zip"
      sha256 "1761eaf6359f4f3b5bdf39d024e5e7c73e011911c4a1930994d53d0c9868df3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47115334559-7ed0da8/ghosttykit_0.8.3-dev-47115334559-7ed0da8_linux_arm64.zip"
      sha256 "4b8722cd03261b196ad02a11223bcdccfdb522a829416fcd0045c99065bc46cd"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47115334559-7ed0da8/ghosttykit_0.8.3-dev-47115334559-7ed0da8_linux_amd64.zip"
      sha256 "2fc00198c830203ba29fddd5efa7e5be1a14e9d63e9528d1aabe77d7f4164c0c"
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
    assert_match "gty 0.8.3-dev-47115334559-7ed0da8 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.3-dev-47115334559-7ed0da8", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
