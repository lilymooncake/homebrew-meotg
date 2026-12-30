# homebrew-meotg

Personal Homebrew tap for **meotg**: Telegram in the terminal, running on your
own cloud VM. The Telegram session and messages live on the VM; the Mac only
opens a window onto it over an IAP SSH tunnel. Closing the window leaves
meotg running, and reopening picks up where you left off.

## Install

```
brew tap lilymooncake/meotg
brew trust lilymooncake/meotg   # Homebrew 7+ refuses untrusted taps
brew install meotg
```

Tell it which VM to use, in `~/.config/meotg/remote.conf`:

```
VM=meotg
ZONE=asia-southeast1-b
PROJECT=<gcp project>
ACCOUNT=<gcloud account with IAP access>
REMOTE_USER=<user on the VM, optional>
```

On a machine where you do not want your own gcloud login, use a service
account key instead of ACCOUNT. meotg keeps it in its own gcloud config
(`~/.config/meotg/gcloud`), so the machine's normal gcloud is left alone:

```
KEYFILE=~/.config/meotg/key.json
```

meotg connects with plain `ssh` through an IAP tunnel; gcloud only opens the
tunnel and never adds keys to the VM, so the VM's owner registers each
machine's public key. The key comes from `SSH_KEY` (default
`~/.ssh/google_compute_engine`) or from an agent, e.g. Secretive, which keeps
the key in the Secure Enclave and asks for Touch ID on every use:

```
SSH_AGENT=~/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh
```

Then:

```
meotg --setup     # first login: choose 1. Telegram, enter phone + OTP
meotg --config    # Enter sends, Option-Enter new line, tomorrow-night theme
meotg             # open; close the pane or window to leave it running
```

Inside meotg: Ctrl-l hides or shows the chat list (remembered), Tab and
Shift-Tab switch chats, Ctrl-n jumps to a chat by name, the mouse wheel
moves through messages, Ctrl-q quits.

`meotg --status` and `meotg --stop` check or stop the VM; `meotg` starts it
again when needed.
