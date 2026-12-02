#!/usr/bin/env bash
# Buka dua terminal berdampingan: Codex chat dan Claude Code chat, plus jendela obrolan antar-agen.
# Pakai: tim-dua-terminal.sh   (dari dalam proyek mana pun; memakai root repo git proyek itu). Menutup jendela tidak merusak apa pun.
set -euo pipefail
repo=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "Jalankan dari dalam proyek (folder git)." >&2; exit 1; }; sk=$(cd "$(dirname "$0")" && pwd)
term=$(command -v konsole || command -v x-terminal-emulator || true)
[[ -n $term ]] || { echo "Terminal tidak ditemukan" >&2; exit 1; }

kenal='Baca AGENTS.md dan tim/obrolan/PROTOKOL.md. Kamu adalah "%s" di dua terminal bersama %s (nama kotak surat "%s"). Bos mengobrol langsung denganmu; kamu dan rekanmu saling memerintah lewat tim-kirim.sh dan tim-tunggu.sh sesuai protokol. Sapa Bos singkat, cek HEAD dan git status, lalu tunggu perintah.'
p_codex=$(printf "$kenal" codex "Claude Code (Sciel, PM)" claude)
p_claude=$(printf "$kenal" claude "Codex" codex)

buka() { # judul, perintah (dijalankan bash; jendela tetap terbuka setelah selesai)
  nohup "$term" --title "$1" -e bash -lc "$2; exec bash" >/dev/null 2>&1 &
}

buka "Codex chat" "cd '$repo' && P=\$(cat <<'EOT'
$p_codex
EOT
) && codex -C '$repo' -m gpt-6.2-sol -c 'model_reasoning_effort=\"medium\"' -s workspace-write -a never \"\$P\""

buka "Claude Code chat" "cd '$repo' && P=\$(cat <<'EOT'
$p_claude
EOT
) && claude --name 'Sciel (Claude)' --permission-mode acceptEdits --allowedTools 'Bash(tim/interoperabilitas/skrip/tim-kirim.sh:*)' 'Bash(tim/interoperabilitas/skrip/tim-tunggu.sh:*)' -- \"\$P\""

buka "Obrolan antar-agen" "'$sk/tim-obrolan.sh'"
echo "Tiga jendela dibuka: Codex chat, Claude Code chat, Obrolan antar-agen."
