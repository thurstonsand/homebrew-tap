class GhosttykitNightly < Formula
  desc "Ghostty terminal companion toolkit"
  homepage "https://github.com/thurstonsand/ghosttykit"
  version "0.8.3-dev-46195969459-ad74f93"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-46195969459-ad74f93/ghosttykit_0.8.3-dev-46195969459-ad74f93_darwin_arm64.zip"
      sha256 "a81f67a12100487da17ad5d57ae3fca0f32fbb38f929bcd09c757614533f0438"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-46195969459-ad74f93/ghosttykit_0.8.3-dev-46195969459-ad74f93_linux_arm64.zip"
      sha256 "48cf808b99487486fbefb988c273afd855129724b48e3f60ba4286010fc14b72"
    else
      url "https://github.com/thurstonsand/ghosttykit/releases/download/nightly-0.8.3-dev-46195969459-ad74f93/ghosttykit_0.8.3-dev-46195969459-ad74f93_linux_amd64.zip"
      sha256 "e7b72f3a54985a004e66f80d634b6b29f043f9ba1bc916fd6f3063ff5a11986c"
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
    assert_match "gty 0.8.3-dev-46195969459-ad74f93 protocol=", shell_output("#{bin}/gty version")
    assert_match "ghosttykitd 0.8.3-dev-46195969459-ad74f93", shell_output("#{bin}/ghosttykitd --version") if OS.mac?
  end
end
