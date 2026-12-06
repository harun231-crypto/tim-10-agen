#!/usr/bin/env bash
# Pasang SEKALI, berlaku di semua proyek. Pakai: bash kerja-bersama/pasang.sh [--proyek]
#   (tanpa opsi) : skrip tim-* ke ~/.local/bin, skill tim-10-agen ke ~/.codex/skills, petunjuk global untuk Codex di ~/.codex/AGENTS.md.
#   --proyek     : tambahan khusus proyek saat ini (jalankan dari akar proyek): profil peran Codex ke .codex/agents dan AGENTS.md bila belum ada.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd); repo=$(cd "$src/.." && pwd)
bin="$HOME/.local/bin"; mkdir -p "$bin"
for f in "$src"/skrip/*.sh; do cp -f "$f" "$bin/$(basename "$f")"; chmod +x "$bin/$(basename "$f")"; done
mkdir -p "$HOME/.codex/skills/tim-10-agen"; cp -rf "$repo/.claude/skills/tim-10-agen/." "$HOME/.codex/skills/tim-10-agen/"
cp -f "$src/obrolan/PROTOKOL.md" "$HOME/.codex/skills/tim-10-agen/referensi/protokol-dua-terminal.md"
# Graphify (paket Python "graphifyy"): dipasang otomatis bila belum ada. Skill-nya sudah ikut di .claude/skills/graphify.
if ! command -v graphify >/dev/null 2>&1; then
  if command -v uv >/dev/null 2>&1; then uv tool install graphifyy
  elif command -v pipx >/dev/null 2>&1; then pipx install graphifyy
  else python3 -m pip install --user -q graphifyy 2>/dev/null || python3 -m pip install --user -q --break-system-packages graphifyy || echo "Catatan: Graphify gagal dipasang. Butuh Python 3.11.5+ dan uv, pipx, atau pip." >&2
  fi
fi
if command -v graphify >/dev/null 2>&1; then graphify install --platform codex >/dev/null 2>&1 || echo "Catatan: skill Graphify untuk Codex belum terpasang." >&2; fi
ga="$HOME/.codex/AGENTS.md"; mark="<!-- tim-10-agen -->"
if ! grep -qF "$mark" "$ga" 2>/dev/null; then
  { echo; echo "$mark"; echo "Bila Bos menyebut tim-10-agen, Sciel, atau PM: baca ~/.codex/skills/tim-10-agen/SKILL.md dan referensi/claude-x-codex.md, codex-sebagai-otak.md, hemat-token.md. Jalankan peran Sciel (PM) sesuai gaya-pm.md. Skrip tim-worker.sh, tim-rantai.sh, tim-pengawas.sh, tim-kirim.sh, tim-tunggu.sh ada di PATH."; echo "$mark"; } >> "$ga"
fi
if [[ ${1:-} == --proyek ]]; then
  [[ -d .git ]] || { echo "--proyek: jalankan dari akar proyek (folder .git)." >&2; exit 1; }
  mkdir -p .codex/agents; cp -n "$src"/agen/*.toml .codex/agents/ 2>/dev/null || true
  [[ -f AGENTS.md ]] || printf '# %s\n\nSesi utama menjalankan PM (Sciel). Baca skill tim-10-agen (referensi/claude-x-codex.md, hemat-token.md).\n' "$(basename "$PWD")" > AGENTS.md
  mkdir -p tim/obrolan
fi
case ":$PATH:" in *":$bin:"*) ;; *) echo "Catatan: tambahkan $bin ke PATH (mis. di ~/.bashrc)." ;; esac
echo "Terpasang. Skrip: $bin (tim-*.sh); skill Codex: ~/.codex/skills/tim-10-agen; petunjuk: $ga"
