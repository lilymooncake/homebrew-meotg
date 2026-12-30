class Meotg < Formula
  desc "Telegram in the terminal, running on your own cloud VM"
  homepage "https://github.com/lilymooncake/homebrew-meotg"
  url "https://github.com/lilymooncake/homebrew-meotg/archive/fa7bc08051b417f3ea0ee9ebb6875ce55863e77d.tar.gz"
  version "2.1.0"
  sha256 "d74e4a480bfdd2cd449f515da8005106fab3ff67efc6b20071cdcaf626af21a8"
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
        REMOTE_USER=<user on the VM, optional>
      or, instead of ACCOUNT, a service account key (own gcloud config):
        KEYFILE=~/.config/meotg/key.json

      First login (needs the OTP from the Telegram app):
        meotg --setup
      Then: meotg --config, and open with: meotg
    EOS
  end

  test do
    assert_match "Usage: meotg", shell_output("MEOTG_CONF=/dev/null #{bin}/meotg --help")
  end
end
