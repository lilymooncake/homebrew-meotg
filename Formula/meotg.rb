class Meotg < Formula
  desc "Telegram in the terminal, running on your own cloud VM"
  homepage "https://github.com/lilymooncake/homebrew-meotg"
  url "https://github.com/lilymooncake/homebrew-meotg/archive/6d33203358bfb8eb4258679428e280c6730e24ef.tar.gz"
  version "2.0.0"
  sha256 "3863f652a1ef49ea0150b394009fba6575bb146bb905601ad44fb933b8d93e51"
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
