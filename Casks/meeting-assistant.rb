cask "meeting-assistant" do
  version "0.2.3"
  sha256 "e4d62cd1cd71413cabff25de3d38fecb282274c0d03ef526e4678e6f10b8e61d"

  url "https://github.com/dtanner/meeting-assistant/releases/download/#{version}/meeting-assistant-#{version}.dmg"
  name "Meeting Assistant"
  desc "Live meeting assistant with on-device transcription and Claude Code"
  homepage "https://github.com/dtanner/meeting-assistant"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Meeting Assistant.app"
  binary "#{appdir}/Meeting Assistant.app/Contents/Resources/meet/meet"

  zap trash: [
    "~/.config/meeting-assistant",
    "~/Library/Preferences/com.dantanner.meetcap.plist",
  ]

  caveats <<~EOS
    Needs macOS 14.4 or later, and Claude Code installed and logged in.

    Before your first meeting:
      1. Open Meeting Assistant once from Applications (it has no window).
      2. Trust the meetings folder: mkdir -p ~/Meetings && cd ~/Meetings && claude
         Accept, then quit.
      3. Run: meet start "setup"
         It downloads about 1 GB of speech models and asks for permissions.
    Details: https://github.com/dtanner/meeting-assistant#first-time-setup

    Meetings in ~/Meetings are never removed by Homebrew.
  EOS
end
