class Avdx < Formula
  desc "Interactive terminal launcher for Android emulators (AVDs)"
  homepage "https://github.com/WissemJRIDI/avdx"
  url "https://github.com/WissemJRIDI/avdx/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ff4c97d8e4f6f21cc151ed1e263f3c92c740079e4ec2991ce2aa55c8d1ed04b9"
  license "MIT"

  def install
    bin.install "avdx"
  end

  def caveats
    <<~EOS
      avdx needs the Android SDK 'emulator' binary. If you don't have Android
      Studio installed, you can get the SDK command-line tools with:

        brew install --cask android-commandlinetools
        sdkmanager "emulator" "platform-tools" "system-images;android-34;google_apis;arm64-v8a"

      avdx looks for the SDK on your PATH, then in $ANDROID_HOME, $ANDROID_SDK_ROOT,
      ~/Library/Android/sdk and ~/Android/Sdk.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/avdx --version")
  end
end
