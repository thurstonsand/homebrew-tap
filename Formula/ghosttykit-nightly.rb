class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.3-dev-47117061294-532bf63"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47117061294-532bf63/ghosttykit_0.8.3-dev-47117061294-532bf63_darwin_arm64.zip"
      sha256 "93934fe7da9713f5672d7da26387f0e240f22c19505c65432b8d892494543ea3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47117061294-532bf63/ghosttykit_0.8.3-dev-47117061294-532bf63_linux_arm64.zip"
      sha256 "fa2d15884ef31000e850e338be9110fbef540b9cd83b473dec6c83b1d3080004"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-47117061294-532bf63/ghosttykit_0.8.3-dev-47117061294-532bf63_linux_amd64.zip"
      sha256 "30e822ebb5e38ebcc561a9e6463b03552f8abaede9c1025b9db481d286707fcd"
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
    assert_match "gty 0.8.3-dev-47117061294-532bf63 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.3-dev-47117061294-532bf63", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
