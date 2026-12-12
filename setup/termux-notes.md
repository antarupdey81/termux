# The device

```
OS       Debian GNU/Linux 13 (trixie)   <- proot rootfs
Kernel   6.17.0-PRoot-Distro aarch64
Host     Android 16, Realme RMX5250
Prompt   ~ $  (Termux)   |   # (proot Debian)
```

`whoami` says `root`. The kernel says uid `10317`. Fake root, real phone.

# Termux:API install

From a Termux window (not proot):

```
pkg install termux-api
```

Also install the Termux:API app from F-Droid (same signature as Termux).
Commands talk to the app over a local broadcast.

# Permissions worth knowing

- Location needs ACCESS_FINE_LOCATION, and "Allow all the time" for
  background reads.
- Camera, microphone, contacts, SMS each prompt on first real use.
- Denying them is a valid answer. Some would say the correct one.

# Files here

- episodes/  — written episodes.
- scripts/   — runnable, harmless versions.
