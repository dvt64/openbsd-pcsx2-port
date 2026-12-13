# OpenBSD port: emulators/pcsx2

Unofficial OpenBSD port of **PCSX2** (Qt6, SDL3, OpenGL/Vulkan).
Tested on OpenBSD 8.0-stable, amd64.

## Install

Copy this tree into the ports collection:

```sh
doas mkdir -p /usr/ports/emulators/pcsx2
doas cp -R Makefile distinfo patches pkg files /usr/ports/emulators/pcsx2/
```

Build:

```sh
cd /usr/ports/emulators/pcsx2
doas make MAKE_JOBS=$(sysctl -n hw.ncpuonline) install clean
```

Run: `pcsx2-qt`
