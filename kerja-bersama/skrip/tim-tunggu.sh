#!/usr/bin/env bash
# Tunggu pesan baru di kotak surat sendiri (memblokir sampai ada atau habis waktu). Pakai: tim-tunggu.sh <nama> [detik=240]
# Mencetak pesan baru (satu JSON per baris) lalu keluar 0; habis waktu keluar 1 tanpa cetakan. Kursor disimpan di tim/obrolan/.kursor-<nama>.
set -uo pipefail
nama=${1:?claude|codex}; batas=${2:-240}
dir=${TIM_OBROLAN:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)/tim/obrolan}; mkdir -p "$dir"; kotak="$dir/$nama.jsonl"; kursor="$dir/.kursor-$nama"
touch "$kotak"; [[ -f $kursor ]] || wc -l < "$kotak" > "$kursor"
fin=$(( $(date +%s) + batas ))
while (( $(date +%s) < fin )); do
  total=$(wc -l < "$kotak"); baca=$(cat "$kursor")
  if (( total > baca )); then tail -n +$((baca+1)) "$kotak" | head -n $((total-baca)); echo "$total" > "$kursor"; exit 0; fi
  sleep 2
done
exit 1
