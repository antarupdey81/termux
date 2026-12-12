# TERMUX:API — Analog Horror

A tiny found-footage horror project that uses the real Termux:API commands
running on a real Android phone. No jump scares. Just the sensors, doing
their job, slightly too well.

## Contents

- `episodes/ep01-the-seance.md` — Episode 1, performed live on the device.
- `scripts/seance.sh` — the "séance": battery, sensors, clipboard, toast.
- `setup/termux-notes.md` — what the phone actually is and how to install.

## The premise

Termux:API exposes the phone's sensors to the shell. Battery temperature,
proximity, "palm_detect", "pickup", "chop", clipboard, camera. That is a
horror story on its own. This repo just writes it down.

## Run the séance

```bash
bash scripts/seance.sh
```

It prints three numbered readings and fires a toast. Nothing is sent
anywhere. Everything stays on the device.

## Content note

Fiction. The commands are real, the dread is manufactured. Do not run the
camera, microphone, or SMS commands on people who did not agree to it.
