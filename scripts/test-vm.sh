#!/usr/bin/env bash
ISO_FILE=$(find out/ -name "moe-arch-*.iso" | head -n 1)
if [ -z "$ISO_FILE" ]; then
  echo "No ISO found in out/ folder. Build first."
  exit 1
fi
qemu-system-x86_64 -enable-kvm -m 4G -cdrom "$ISO_FILE" -boot d
