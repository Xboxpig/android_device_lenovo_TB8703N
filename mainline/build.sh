#!/bin/bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
# Use the same host tools as m248/build-kernel.sh, including host GCC and Python.
export PATH=/usr/bin:/bin
action=$1
src=$2
obj=$3
target=$4
input=$5
mkdir -p "$obj" "$(dirname "$target")"
tmp=$(mktemp -d "$(realpath "$obj")/stage.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
export TMPDIR="$tmp"
case "$action" in
    kernel)
        export FIRMWARE_DIR="$(realpath "$input")"
        "$src/m0-initramfs/m248/build-kernel.sh" "$tmp/build"
        arm=arch/arm64/boot
        dtb=dts/qcom/msm8953-lenovo-tb8703n.dtb
        mkdir -p "$obj/$arm/dts/qcom"
        cat "$tmp/build/$arm/Image.gz" "$tmp/build/$arm/$dtb" > "$tmp/kernel"
        # Kbuild runs in a fresh output directory. Track source changes in Ninja
        # without placing the entire kernel file list on a command line.
        python3 -I - "$src" "$target" > "$tmp/kernel.d" <<'PY'
import os
import sys

root, target = sys.argv[1:]
print(target + ":", end="")
for path, dirs, files in os.walk(root):
    if path == root:
        dirs[:] = sorted(set(dirs) - {".git", "Documentation", "m0-initramfs"})
    for name in [""] + sorted(files):
        if name == ".git":
            continue
        source = os.path.join(path, name) if name else path
        print(" " + source.replace("\\", "\\\\").replace(" ", "\\ ").replace("#", "\\#").replace("$", "$$"), end="")
print()
PY
        mv -f "$tmp/build/$arm/Image.gz" "$obj/$arm/Image.gz"
        mv -f "$tmp/build/$arm/$dtb" "$obj/$arm/$dtb"
        mv -f "$tmp/kernel.d" "$target.d"
        mv -f "$tmp/kernel" "$target"
        ;;
    boot)
        make -C "$src/m0-initramfs" boot KERNEL_OUTPUT="$(realpath "$obj")" \
            LOS="$(realpath "$input")" OUTPUT="$tmp/boot.img"
        mv -f "$tmp/boot.img" "$target"
        ;;
    *) exit 2 ;;
esac
