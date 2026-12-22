cask "manytime" do
  version "2.0.0"
  sha256 "7cc5b6a3dab00745a1a8fc70073bc078ef346663064c1da90c8503a7c9389d0e"

  url "https://gitlab.com/dmurtari/ManyTime/-/releases/#{version}/downloads/ManyTime-#{version}.zip"
  name "ManyTime"
  homepage "https://gitlab.com/dmurtari/ManyTime"

  depends_on :macos

  app "ManyTime.app"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ManyTime.app"]
      run "/usr/bin/codesign", args: ["--force", "--deep", "--sign", "-", "{{appdir}}/ManyTime.app"]
    end
  end

  zap trash: "~/Library/Preferences/com.dmurtari.ManyTime.plist"
end
