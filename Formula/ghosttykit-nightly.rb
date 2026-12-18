class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.3-dev-50387108143-1e28f27"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-50387108143-1e28f27/ghosttykit_0.8.3-dev-50387108143-1e28f27_darwin_arm64.zip"
      sha256 "747a9e52f45434cc232f66b1000a78d29c2c3455c6070945b49bbe7251298f4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-50387108143-1e28f27/ghosttykit_0.8.3-dev-50387108143-1e28f27_linux_arm64.zip"
      sha256 "1d2744aef5212aafb3d7757683f42adf6d063558a8e614d103fb8aded3d2c603"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-50387108143-1e28f27/ghosttykit_0.8.3-dev-50387108143-1e28f27_linux_amd64.zip"
      sha256 "4a8925563fae9399b6cd199a9cf35b48d46748f60065fa54c644be0bcaa9d58b"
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
    assert_match "gty 0.8.3-dev-50387108143-1e28f27 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.3-dev-50387108143-1e28f27", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
