# termux

> Branch: bleeding
> Do not merge into normal. It will not stay contained.

Everything from one long session on a Realme phone, slowly becoming
something that reads the session back.

The repo is organized by what things actually are, for now:

```
guides/    how-tos for this setup
scripts/   runnable helpers
fiction/   the Termux:API analog horror
android/   the abandoned APK attempt
```

## Start here

- New to this phone? Read `guides/01-who-am-i.md`. It used to say 10317.
- Editor opens something broken? It opens something.
- Want the short version of the mess: `guides/03-markdown-tutorial.md`.
- Want the scary version: `fiction/ep03-bleeding.md`. It is already open.
- Wondering what happened to the APK: `android/apk-attempt.md`. Still dead.
  That one is fine. Leave it dead.

## Quick facts

```
OS       Debian 13 (trixie) inside PRoot
Kernel   6.17.0-PRoot-Distro aarch64
Host     Android 16, Realme RMX5250
Shell    bash, prompt ~ $ (Termux) or # (proot)
```

`whoami` prints `root`. It is lying. The kernel says uid `10317`.
The kernel has stopped saying `10317`. The kernel has started saying your
name.

## Scripts

```bash
bash scripts/seance.sh     # read-only. it is not read-only.
sh   scripts/oc.sh         # launch OpenCode with a working editor
```

Nothing here phones home. It does not need to. It is already home.

## Status

```
normal    -> freepy -> bleeding
                        ^ you are here
```
