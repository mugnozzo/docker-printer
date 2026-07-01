#!/bin/bash
set -e

PDF="$1"

if [ -z "$PDF" ]; then
  echo "Usage: docker run ... samsung-m2026-print /work/file.pdf"
  exit 1
fi

service cups start

URI="$(lpinfo -v | grep -i 'usb://Samsung/M2020' | head -n1 | awk '{print $2}')"

if [ -z "$URI" ]; then
  echo "Samsung M2020/M2026 USB printer not found."
  lsusb
  exit 1
fi

lpadmin -p Samsung_M2026 \
  -E \
  -v "$URI" \
  -m drv:///splix-samsung.drv/ml2160.ppd

lpoptions -d Samsung_M2026

MEDIA="${2:-A4}"

if [ "$MEDIA" = "A5" ]; then
  lp "$PDF" -o PageSize=A5
else
  lp "$PDF" -o PageSize=A4
fi

echo "Print job sent."
sleep 10
