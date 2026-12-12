#!/usr/bin/env bash
# Read-only helper: records basic OS and filesystem information.
# It does not change passwords, users, permissions, mounts, or system settings.

set -u

OUT_DIR="${1:-results}"
mkdir -p "$OUT_DIR"
OUT_FILE="$OUT_DIR/system-info.txt"

{
  echo "=== Date ==="
  date
  echo
  echo "=== OS ==="
  if [ -r /etc/os-release ]; then cat /etc/os-release; else uname -a; fi
  echo
  echo "=== Kernel ==="
  uname -a
  echo
  echo "=== Current user ==="
  id
  echo
  echo "=== Home directory ==="
  printf 'HOME=%s\n' "$HOME"
  echo
  echo "=== Filesystems (df -hT) ==="
  df -hT 2>&1
  echo
  echo "=== Mounts (findmnt) ==="
  if command -v findmnt >/dev/null 2>&1; then findmnt 2>&1; else echo "findmnt is not installed"; fi
  echo
  echo "=== Current directory ==="
  pwd
} > "$OUT_FILE"

printf 'Saved basic system information to %s\n' "$OUT_FILE"
printf 'Review the file for private information before committing it.\n'
