cask "meeting-assistant" do
  version "0.4.0"
  sha256 "c7ec4cec6afb9fd83936a434223ef1e3a6f21220b7b1956e0522b4f210e86471"

  url "https://github.com/dtanner/meeting-assistant/releases/download/#{version}/meeting-assistant-#{version}.dmg"
  name "Meeting Assistant"
  desc "Live meeting assistant with on-device transcription and Claude Code"
  homepage "https://github.com/dtanner/meeting-assistant"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Meeting Assistant.app"
  binary "#{appdir}/Meeting Assistant.app/Contents/Resources/meet/meet"

  uninstall quit: "com.dantanner.meetcap.menu"

  zap trash: [
    "~/.config/meeting-assistant",
    "~/Library/Preferences/com.dantanner.meetcap.plist",
    "~/Library/Preferences/com.dantanner.meetcap.menu.plist",
  ]

  caveats <<~EOS
    Needs macOS 14.4 or later, and Claude Code installed and logged in.

    Before your first meeting:
      1. Open Meeting Assistant once from Applications. It adds a menu bar item with your recent summaries.
      2. Trust the meetings folder: mkdir -p ~/Meetings && cd ~/Meetings && claude
         Accept, then quit.
      3. Run: meet start "setup"
         It downloads about 1 GB of speech models and asks for permissions.
    Details: https://github.com/dtanner/meeting-assistant#first-time-setup

    Meetings in ~/Meetings are never removed by Homebrew.
  EOS
end
