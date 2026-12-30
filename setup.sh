#!/bin/sh
# One-time setup, no sudo: puts Clang 19 and wgpu-native in ~/.local, and the source of
# Blood's window library in ./vendor. Safe to run again.
set -e
cd "$(dirname "$0")"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

if [ ! -x "$HOME/.local/clang-19/usr/lib/llvm-19/bin/clang" ]; then
  (cd "$tmp" && apt-get download clang-19 libclang-cpp19 libllvm19 libclang-common-19-dev lld-19 llvm-19-linker-tools)
  for deb in "$tmp"/*.deb; do dpkg -x "$deb" "$HOME/.local/clang-19"; done
fi

if [ ! -f "$HOME/.local/wgpu-native/lib/libwgpu_native.so" ]; then
  curl -fsSL -o "$tmp/wgpu.zip" https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip
  echo "95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a  $tmp/wgpu.zip" | sha256sum -c -
  mkdir -p "$HOME/.local/wgpu-native"
  unzip -q "$tmp/wgpu.zip" 'include/*' 'lib/*' -d "$HOME/.local/wgpu-native"
fi

if [ ! -d vendor/blood/pkg/ui ]; then
  git clone -q --depth 1 --branch v0.0.27 --filter=blob:none --sparse https://github.com/anomalyco/blood vendor/blood
  git -C vendor/blood sparse-checkout set --no-cone '/LICENSE' '/THIRD-PARTY-NOTICES.md' \
    '/pkg/ui/' '/pkg/abi/' '/pkg/color/' '/pkg/gpu/' '/pkg/motion/' '/pkg/verify/' '/pkg/image/'
fi
echo "Ready. Now run ./run.sh"
