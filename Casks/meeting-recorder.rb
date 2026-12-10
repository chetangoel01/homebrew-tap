cask "meeting-recorder" do
  version "0.7.0"
  sha256 "b1f220eb86f5ecfb3b126fdf58463013ed99e39acad962bb718c9565b42ebde6"

  url "https://github.com/chetangoel01/meeting-recorder/releases/download/v#{version}/MeetingRecorder-#{version}.dmg"
  name "Meeting Recorder"
  desc "Menu bar meeting recorder with transcription and AI notes"
  homepage "https://github.com/chetangoel01/meeting-recorder"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Meeting Recorder.app"

  zap trash: [
    "~/Library/Application Support/Meeting Recorder",
    "~/Library/Preferences/com.chetangoel.MeetingRecorder.plist",
  ]
end
