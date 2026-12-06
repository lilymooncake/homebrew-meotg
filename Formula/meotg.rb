class Meotg < Formula
  desc "Telegram in the terminal, running on your own cloud VM"
  homepage "https://github.com/lilymooncake/homebrew-meotg"
  url "https://github.com/lilymooncake/homebrew-meotg/archive/7b8709a7d205ef6b5bb3a7e1b24f2ad9f89ef58f.tar.gz"
  version "2.0.1"
  sha256 "714886cc8c8638a439720d4a89d1e4f6b4a33b420fcda25feebc587251ccf758"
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
