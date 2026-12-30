#!/bin/sh
# GNOME gives this window a title bar only through X11, so Wayland is switched off for it.
cd "$(dirname "$0")"
[ -x camera-app ] || ./build.sh
exec env -u WAYLAND_DISPLAY ./camera-app "$@"
