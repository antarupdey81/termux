# 02 — Fixing the editor

## The problem

`/editor` inside OpenCode opened a broken or missing editor. The container
had no working `nano` that OpenCode could launch, and a running OpenCode
process cannot pick up `EDITOR` from a shell that started after it.

## The fix

1. Install a real editor in the Debian container:

   ```bash
   apt-get update && apt-get install -y nano
   ```

2. Export it for new shells. At the end of `~/.bashrc`:

   ```sh
   export EDITOR=nano
   ```

3. Launch OpenCode with the variables already set. `scripts/oc.sh` does
   exactly that and resumes the last session:

   ```sh
   #!/bin/sh
   export EDITOR=/usr/bin/nano
   export VISUAL=/usr/bin/nano
   exec opencode --continue "$@"
   ```

   Run it with `bash /root/oc.sh` (or `sh scripts/oc.sh` from this repo).

## Why `oc.sh` instead of just `opencode`

Environment variables only reach processes started after they are set. If
OpenCode is already running, it will never see a new `EDITOR`. A wrapper
sets `EDITOR` and `VISUAL` first, then execs OpenCode, so the editor child
process inherits them.

## Why `/editor` shows a `tmp` path

The `/editor` command copies your message to a throwaway file in `/tmp`,
opens it in `nano`, and reads it back into the prompt when you save and
quit. The temp file is expected and can be ignored.
