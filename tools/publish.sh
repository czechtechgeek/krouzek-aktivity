#!/usr/bin/env bash
# Publishes the single-file HTML activities from the vault into this repo and pushes.
# Source of truth is the vault; this repo is the GitHub Pages copy.
set -euo pipefail

VAULT="${VAULT:-$HOME/thoughts-system/Krouzek}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"

# activity file in repo  ->  path in vault
declare -A SOURCES=(
  ["deset-prstu.html"]="$VAULT/Deset-prstu/deset-prstu.html"
  ["vanocni-zavod.html"]="$VAULT/Deset-prstu/vanocni-zavod.html"
  ["tajna-zprava.html"]="$VAULT/Tajna-zprava/tajna-zprava.html"
)

cd "$REPO"
changed=0
for dest in "${!SOURCES[@]}"; do
  src="${SOURCES[$dest]}"
  if [[ ! -f "$src" ]]; then
    echo "chybí ve vaultu: $src"
    continue
  fi
  if ! cmp -s "$src" "$dest"; then
    cp "$src" "$dest"
    changed=1
    echo "aktualizováno: $dest"
  fi
done

if [[ "$changed" == "0" ]]; then
  echo "nic se nezměnilo"
  exit 0
fi

git add -A
git commit -m "sync: update activities from vault"
git push
echo "publikováno — https://czechtechgeek.github.io/krouzek-aktivity/"
