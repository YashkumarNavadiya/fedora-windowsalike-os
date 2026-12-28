#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${OUT_DIR:-$ROOT_DIR/out}"
FEDORA_VER="${FEDORA_VER:-41}"
ISO_NAME="Fedora-WindowsAlike-OS-${FEDORA_VER}-x86_64.iso"
KS_FILE="$ROOT_DIR/kickstart/fedora-windowsalike.ks"

mkdir -p "$OUT_DIR"

if ! command -v livecd-creator >/dev/null 2>&1; then
  echo "Error: livecd-creator not found. Install 'livecd-tools' on Fedora:" >&2
  echo "  sudo dnf install -y livecd-tools pykickstart" >&2
  exit 1
fi

SUDO=""
if [ "$(id -u)" -ne 0 ]; then
  SUDO="sudo"
fi

echo "Building $ISO_NAME from $KS_FILE..."
$SUDO livecd-creator \
  --verbose \
  --config="$KS_FILE" \
  --fslabel="Fedora-WinAlike-${FEDORA_VER}" \
  --title="Fedora Windows-Alike OS ${FEDORA_VER}" \
  --cache="$OUT_DIR/cache" \
  --tmpdir="$OUT_DIR/tmp" \
  --releasever="$FEDORA_VER"

mv -f ./*.iso "$OUT_DIR/$ISO_NAME"
(cd "$OUT_DIR" && sha256sum "$ISO_NAME" > "${ISO_NAME}.sha256")
echo "Done: $OUT_DIR/$ISO_NAME"
