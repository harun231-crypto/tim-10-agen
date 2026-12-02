#!/usr/bin/env bash
# Pasang kerja bersama Claude Code × Codex ke SEBUAH PROYEK. Pakai (dari akar proyek): bash <path-ke-repo>/kerja-bersama/pasang.sh
# Menyalin skrip ke tim/interoperabilitas/skrip, protokol ke tim/obrolan, profil Codex ke .codex/agents,
# dan skill tim-10-agen ke ~/.codex/skills (bila ~/.codex ada). Tidak menimpa berkas yang sudah ada.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd); repo=$(cd "$src/.." && pwd); proj=$(pwd -P)
[[ -d .git ]] || { echo "Jalankan dari akar proyek (folder yang berisi .git)." >&2; exit 1; }
mkdir -p tim/interoperabilitas/skrip tim/interoperabilitas/agen tim/obrolan
cp -n "$src"/skrip/*.sh tim/interoperabilitas/skrip/; chmod +x tim/interoperabilitas/skrip/*.sh
cp -n "$src"/agen/*.toml tim/interoperabilitas/agen/
cp -n "$src"/pasang-codex.mjs tim/interoperabilitas/
cp -n "$src"/obrolan/PROTOKOL.md tim/obrolan/
[[ -f AGENTS.md ]] || printf '# %s\n\nSesi utama menjalankan PM (Sciel). Baca tim/obrolan/PROTOKOL.md dan skill tim-10-agen (referensi/claude-x-codex.md, hemat-token.md).\n' "$(basename "$proj")" > AGENTS.md
node tim/interoperabilitas/pasang-codex.mjs || true
if [[ -d $HOME/.codex ]]; then mkdir -p "$HOME/.codex/skills/tim-10-agen"; cp -rn "$repo/.claude/skills/tim-10-agen/." "$HOME/.codex/skills/tim-10-agen/"; fi
echo "Terpasang di $proj. Skrip: tim/interoperabilitas/skrip/ ; dua terminal: tim-dua-terminal.sh ; panduan: skill tim-10-agen/referensi/."
