#!/usr/bin/env bash
# Pengawas TANPA LLM: memeriksa log pekerja tiap 30 dtk dan mencetak SATU baris hanya saat ada kejadian (selesai, macet, kuota).
# Dipakai dengan Monitor agar sesi PM tidak membayar token untuk polling. Pakai: tim-pengawas.sh [folder-log=/tmp/tim-log] [menit-macet=20]
set -uo pipefail
dir=${1:-${TIM_LOG_DIR:-/tmp/tim-log}}; macet=${2:-20}; mkdir -p "$dir"; sudah="$dir/.pengawas-lapor"; touch "$sudah"
lapor() { grep -qxF "$1" "$sudah" || { echo "$1" >> "$sudah"; echo "$1"; }; }
while true; do
  hidup=$(pgrep -x codex; pgrep -x claude); now=$(date +%s)
  for f in "$dir"/*.log; do
    [[ -f $f ]] || continue; n=$(basename "$f" .log); umur=$(( (now - $(stat -c %Y "$f")) / 60 ))
    if grep -qE "You.ve hit your usage limit|Claude AI usage limit reached|rate_limit_error" "$f"; then lapor "KUOTA $n"; continue; fi
    if [[ -n $hidup ]] && (( umur >= macet )); then lapor "MACET $n diam ${umur}m"; continue; fi
    if (( umur >= 2 )) && grep -q "tokens used" "$f"; then lapor "SELESAI $n ($(grep -A1 'tokens used' "$f" | tail -1 | tr -d ' ,') token)"; fi
  done
  sleep 30
done
