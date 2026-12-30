class Meotg < Formula
  desc "Telegram in the terminal, running on your own cloud VM"
  homepage "https://github.com/lilymooncake/homebrew-meotg"
  url "https://github.com/lilymooncake/homebrew-meotg/archive/b385ed22917c6e52cd232130aa8cbbaccc55732a.tar.gz"
  version "2.0.3"
  sha256 "32a7b5fa045693713920015b30558064129e00ac309c72ca935204a5c48a4744"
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
