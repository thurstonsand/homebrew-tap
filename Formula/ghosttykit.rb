class Ghosttykit < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/v0.8.3/ghosttykit_0.8.3_darwin_arm64.zip"
      sha256 "64e22f96f205dcc1172e170fd8210f41014bfd39ffe054bccd30e0c602d4e752"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/v0.8.3/ghosttykit_0.8.3_linux_arm64.zip"
      sha256 "ef40c0cf298e9c08deb0dda2e4f8912de6c9dc7df6f0a41c0185c790fa8af029"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/v0.8.3/ghosttykit_0.8.3_linux_amd64.zip"
      sha256 "4c260787e6380986eb0beca8f4372750deafd0df4a2ad48142a524e3c273e906"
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
    assert_match "gty 0.8.3 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.3", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
