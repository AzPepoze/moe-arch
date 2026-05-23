#!/usr/bin/env bash
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi
mkarchiso -v -w work-dir -o out iso-profile
