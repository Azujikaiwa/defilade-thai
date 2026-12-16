#!/bin/sh
# Build hid.dll with MinGW-w64 on Linux (KERNEL32-only, no CRT).
set -e
cd "$(dirname "$0")"
mkdir -p ../../dist
x86_64-w64-mingw32-gcc -shared -O2 -fno-builtin -I../include -include shim.h -nostdlib \
  -o ../../dist/hid.dll hid_proxy.c shim.c stubs.S hid.def -lkernel32 -lgcc -Wl,-e,DllMain -s
