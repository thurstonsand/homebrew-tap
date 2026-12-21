class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.4-dev-50878202267-3bafcd6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.4-dev-50878202267-3bafcd6/ghosttykit_0.8.4-dev-50878202267-3bafcd6_darwin_arm64.zip"
      sha256 "4800a7b684c5cff6b5bfd9edca44dec3eaf01534d8375b64ba1dc83b613f2f73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.4-dev-50878202267-3bafcd6/ghosttykit_0.8.4-dev-50878202267-3bafcd6_linux_arm64.zip"
      sha256 "d1ed6f25c72f4b66cdba9dab909eb266723153104e2088a869b041a61675673c"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.4-dev-50878202267-3bafcd6/ghosttykit_0.8.4-dev-50878202267-3bafcd6_linux_amd64.zip"
      sha256 "93c1e5696efa7ce607a6956932815c9faa5ee5cc6bf7f5bde3140f78ca7f7248"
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
    assert_match "gty 0.8.4-dev-50878202267-3bafcd6 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.4-dev-50878202267-3bafcd6", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
