# typed: strict
# frozen_string_literal: true

cask "mini-whisper" do
  version "0.6.0"
  sha256 "ae6fa032431a57cc258a25c15cf5f15837557d85791f7ebda8c3daaadfb9da76"

  url "https://github.com/thurstonsand/mini-whisper/releases/download/v#{version}/MiniWhisper_#{version}_darwin_arm64.zip"
  name "MiniWhisper"
  desc "Local speech-to-text dictation"
  homepage "https://github.com/thurstonsand/mini-whisper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "MiniWhisper.app"

  uninstall quit: "com.thurstonsand.MiniWhisper"

  # This also removes the downloaded speech model.
  zap trash: [
    "~/Library/Application Support/MiniWhisper",
    "~/Library/Caches/com.thurstonsand.MiniWhisper",
    "~/Library/HTTPStorages/com.thurstonsand.MiniWhisper",
    "~/Library/Preferences/com.thurstonsand.MiniWhisper.plist",
  ]
end
