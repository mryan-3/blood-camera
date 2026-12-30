#!/bin/sh
# Adds Blood Camera to the apps menu, for this user only. `./install.sh --remove` takes it out again.
set -e
cd "$(dirname "$0")"
data="${XDG_DATA_HOME:-$HOME/.local/share}"
entry="$data/applications/blood-camera.desktop"
icon="$data/icons/hicolor/scalable/apps/blood-camera.svg"
if [ "$1" = "--remove" ]; then
    rm -f "$entry" "$icon"
else
    [ -x camera-app ] || ./build.sh
    mkdir -p "$(dirname "$entry")" "$(dirname "$icon")"
    cp assets/camera.svg "$icon"
    cat > "$entry" <<END
[Desktop Entry]
Type=Application
Name=Blood Camera
Comment=Take photos and videos with your webcam
Keywords=camera;webcam;photo;video;
Exec="$PWD/run.sh"
Icon=blood-camera
Categories=AudioVideo;Video;Recorder;
StartupWMClass=Camera-app
END
fi
update-desktop-database "$data/applications" 2>/dev/null || true
gtk-update-icon-cache -qtf "$data/icons/hicolor" 2>/dev/null || true
