#!/bin/sh
# Launch OpenCode with a working external editor (Debian nano under proot)
export EDITOR=/usr/bin/nano
export VISUAL=/usr/bin/nano
exec opencode --continue "$@"
