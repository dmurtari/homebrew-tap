cask "manytime" do
  version "2.0.1"
  sha256 "6aacd3d43f835012c7e30ecfa42b4629f6b0c7b064cef4bb81ff889d7ae5e0d9"

  url "https://gitlab.com/dmurtari/ManyTime/-/releases/#{version}/downloads/ManyTime-#{version}.zip"
  name "ManyTime"
  homepage "https://gitlab.com/dmurtari/ManyTime"

  depends_on :macos

  app "ManyTime.app"

  zap trash: "~/Library/Preferences/com.dmurtari.ManyTime.plist"
end
