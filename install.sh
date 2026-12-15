#!/usr/bin/env bash
# Copy home/ from this repo over $HOME. Backs up anything overwritten.
set -euo pipefail
cd "$(dirname "$0")"
SRC="$PWD/home"
DRY=0; [[ "${1:-}" == "--dry-run" ]] && DRY=1
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
count=0
while IFS= read -r -d '' f; do
  rel="${f#$SRC/}"; dest="$HOME/$rel"
  if [[ $DRY -eq 1 ]]; then echo "would copy: $f -> $dest"; continue; fi
  if [[ -e $dest || -L $dest ]]; then
    mkdir -p "$BACKUP/$(dirname "$rel")"; cp -a "$dest" "$BACKUP/$rel" 2>/dev/null || true
  fi
  mkdir -p "$(dirname "$dest")"; cp -a "$f" "$dest"; count=$((count+1))
done < <(find "$SRC" -type f -print0)
if [[ $DRY -eq 1 ]]; then echo "Dry run only. Re-run without --dry-run to install."
else echo "Installed $count files. Backup (if any) in: $BACKUP"; fi
