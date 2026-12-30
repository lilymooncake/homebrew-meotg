class Meotg < Formula
  desc "Telegram in the terminal, running on your own cloud VM"
  homepage "https://github.com/lilymooncake/homebrew-meotg"
  url "https://github.com/lilymooncake/homebrew-meotg/archive/e440e66e9ee6d4b01f9b0fd0392d0445688a4c20.tar.gz"
  version "2.0.2"
  sha256 "dc3cb350b04302a7244efbb89be17f2c9f33f9780a5c846d21f4ebdb616aa64e"
  license "MIT"

  def install
    bin.install "bin/meotg"
  end

  def caveats
    <<~EOS
      meotg opens Telegram running on your VM over an IAP SSH tunnel.
      Tell it which VM to use, in ~/.config/meotg/remote.conf:
        VM=meotg
        ZONE=asia-southeast1-b
        PROJECT=<gcp project>
        ACCOUNT=<gcloud account with IAP access>

      First login (needs the OTP from the Telegram app):
        meotg --setup
      Then: meotg --config, and open with: meotg
    EOS
  end

  test do
    assert_match "Usage: meotg", shell_output("MEOTG_CONF=/dev/null #{bin}/meotg --help")
  end
end
