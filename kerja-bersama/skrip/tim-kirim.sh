#!/usr/bin/env bash
# Kirim pesan antar-agen lewat kotak surat di Git. Pakai: tim-kirim.sh <dari> <ke> "pesan" [hop]
# <dari>/<ke>: claude | codex | bos. Pesan masuk ke tim/obrolan/<ke>.jsonl dan semua.jsonl (dipantau Bos).
# Pengaman putaran: tiap balasan agen menaikkan hop; lebih dari TIM_MAKS_HOP (6) berturut-turut tanpa Bos ditolak.
set -euo pipefail
dari=${1:?dari}; ke=${2:?ke}; pesan=${3:?pesan}; hop=${4:-0}
dir=${TIM_OBROLAN:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)/tim/obrolan}; mkdir -p "$dir"; maks=${TIM_MAKS_HOP:-6}
[[ $dari == bos ]] && hop=0
(( hop > maks )) && { echo "DITOLAK: $hop pesan antar-agen tanpa Bos (batas $maks). Tunggu Bos." >&2; exit 3; }
node -e '
const [dari,ke,pesan,hop,dir]=process.argv.slice(1);
const fs=require("fs");const l=JSON.stringify({at:new Date().toISOString(),dari,ke,hop:Number(hop),pesan})+"\n";
fs.appendFileSync(dir+"/"+ke+".jsonl",l);fs.appendFileSync(dir+"/semua.jsonl",l);' "$dari" "$ke" "$pesan" "$hop" "$dir"
echo "terkirim ke $ke (hop $hop)"
