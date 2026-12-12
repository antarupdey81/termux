# The APK attempt

Status: abandoned, on purpose.

## The plan

Build a real APK on the phone without Android Studio or Gradle, using only
the Android SDK command-line tools:

```
aapt2 -> javac -> d8 -> zip -> zipalign -> apksigner
```

A minimal app, package `com.termux.hello`, minSdk 24, target 34, with a
programmatic tap-counter UI.

## What was prepared

- `setup.sh` — installs Termux build tools, fetches `android.jar`, creates
  a debug keystore.
- `build.sh` — six-step build script.
- `AndroidManifest.xml` and one `MainActivity.java`.

## Why it never ran

The build has to run in Termux, not inside the PRoot Debian container.
`pkg` refuses to run as root there:

```
Error: Cannot run 'pkg' command as root
```

Running the same scripts from a real Termux window should work. It was
never attempted. Then the project was declared dead and the repo moved on.

## If you revive it

Run in Termux, not proot:

```bash
bash ~/termux/hello-apk/setup.sh
bash ~/termux/hello-apk/build.sh
```
