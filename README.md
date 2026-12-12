# termux

Everything from one long session on a Realme phone running Termux, a PRoot
Debian rootfs, and a terminal that refuses to stay boring.

Current mood: freepy. Funny, then slightly too close to the glass.

The repo is organized by what things actually are:

```
guides/    how-tos for this setup
scripts/   runnable helpers
fiction/   the Termux:API analog horror
android/   the abandoned APK attempt
```

## Start here

- New to this phone? Read `guides/01-who-am-i.md`.
- Editor keeps opening something broken? `guides/02-fixing-the-editor.md`.
- Want the short version of the mess: `guides/03-markdown-tutorial.md`.
- Want the scary version: `fiction/ep01-the-seance.md`.
- Wondering what happened to the APK: `android/apk-attempt.md`.

## Quick facts

```
OS       Debian 13 (trixie) inside PRoot
Kernel   6.17.0-PRoot-Distro aarch64
Host     Android 16, Realme RMX5250
Shell    bash, prompt ~ $ (Termux) or # (proot)
```

`whoami` prints `root`. It is lying. The kernel says uid `10317`.

## Scripts

```bash
bash scripts/seance.sh     # read-only Termux:API "séance"
sh   scripts/oc.sh         # launch OpenCode with a working editor
```

Nothing here phones home. The fiction stays fiction.
