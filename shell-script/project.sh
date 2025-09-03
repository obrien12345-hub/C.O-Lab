#!/bin/bash
set -euo pipefail

# Resolve paths
SCRIPT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
ROOT_DIR="$SCRIPT_DIR/.."
C_DIR="$ROOT_DIR/c-programs"
SRC="$C_DIR/contacts.c"
BIN="$SCRIPT_DIR/contacts"
LOG="$SCRIPT_DIR/project-log.txt"
BACKUP="$SCRIPT_DIR/contacts-backup.tar.gz"

# 0) Sanity checks
if [[ ! -d "$C_DIR" ]]; then
  echo "ERROR: Missing directory: $C_DIR" >&2; exit 1
fi
if [[ ! -f "$SRC" ]]; then
  echo "ERROR: Missing source file: $SRC" >&2; exit 1
fi

# 1) Compile contacts.c
gcc -g "$SRC" -o "$BIN"

# 2) Run the program (add a contact)
"$BIN"

# 3) VIEW: append contacts.txt contents to the log
{
  echo "=== $(date) ==="
  echo "contacts.txt contents:"
  if [[ -f "$C_DIR/contacts.txt" ]]; then
    cat "$C_DIR/contacts.txt"
  else
    echo "(No contacts.txt yet)"
  fi
  echo
} >> "$LOG"

# 4) Backup entire c-programs directory
tar -czf "$BACKUP" -C "$C_DIR" .

# 5) Show where outputs went
echo "Done."
echo "Log:   $LOG"
echo "Backup:$BACKUP"

