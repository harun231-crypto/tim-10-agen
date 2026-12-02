#!/usr/bin/env bash
# Tampilan percakapan antar-agen untuk Bos (mengikuti semua.jsonl, berwarna). Menutup jendela tidak mengganggu agen.
dir=${TIM_OBROLAN:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)/tim/obrolan}; mkdir -p "$dir"; touch "$dir/semua.jsonl"
printf '\033[1;33m== Obrolan antar-agen (Claude x Codex) ==\033[0m\n'
tail -n 20 -F "$dir/semua.jsonl" | node -e '
const rl=require("readline").createInterface({input:process.stdin});
const w={claude:"\x1b[38;5;208m",codex:"\x1b[36m",bos:"\x1b[33m"};
rl.on("line",l=>{try{const m=JSON.parse(l);const t=m.at.slice(11,19);console.log(`${w[m.dari]||""}[${t}] ${m.dari} -> ${m.ke}\x1b[0m  ${m.pesan}`)}catch{}})'
