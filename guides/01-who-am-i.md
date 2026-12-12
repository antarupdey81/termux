# 01 — Who am I, really

The first thing this setup lies about is your name.

## Two shells, one phone

```
~ $    Termux shell      real uid 10317
#      PRoot Debian      fake uid 0 (root)
```

`id -u` tells you which one you are in: `10317` means Termux, `0` means the
Debian container. PRoot maps the fake root onto the real Android user, so
file permissions look like root inside but stay safe outside.

## What the machine actually is

```
OS       Debian GNU/Linux 13 (trixie)   <- the container
Kernel   6.17.0-PRoot-Distro aarch64
Host     Android 16, Realme RMX5250
Arch     aarch64
```

So: you are not on a server, not on a laptop. You are inside a full Debian
userland propped on top of an Android phone.

## Why `root` is a costume

- `whoami` and `id` report `uid=0(root)`.
- `/proc/self/status` still shows `Uid: 10317`.
- Anything that touches the real Android filesystem is bound by the real
  user, not by root.

That is why `pkg` refuses to run in PRoot: it checks for the Termux
environment and real permissions, and the costume does not fool it.

## Useful checks

```bash
id -u                      # 0 in proot, 10317 in Termux
uname -a                   # kernel + arch
grep PRETTY_NAME /etc/os-release
getprop ro.build.version.release   # Android version (Termux side)
```
