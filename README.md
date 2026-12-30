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
