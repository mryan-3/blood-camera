#!/bin/sh
# Builds ./camera-app
set -e
cd "$(dirname "$0")"
BLOOD_CC="$PWD/tools/ui-clang" "$HOME/.blood/bin/blood" build camera.main -o camera-app
