class Avdx < Formula
  desc "Interactive terminal launcher for Android emulators (AVDs)"
  homepage "https://github.com/WissemJRIDI/avdx"
  url "https://github.com/WissemJRIDI/avdx/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "e34c662b7c9ea7ebe5347dcc34b80b8e97cb182772c7f5bff30eadea750fd046"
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

      avdx looks for the SDK in $ANDROID_HOME / $ANDROID_SDK_ROOT first
      (explicit configuration wins), then on your PATH, then in
      ~/Library/Android/sdk and ~/Android/Sdk.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/avdx --version")
  end
end
