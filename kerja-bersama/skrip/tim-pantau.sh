#!/usr/bin/env bash
# Pantau langsung pekerja tim di terminal: menampilkan log terbaru dan berpindah otomatis saat ada log baru.
# Pakai: tim-pantau.sh [folder-log=/tmp/tim-log] [pola=*.log]. Menutup jendela TIDAK menghentikan pekerja.
dir=${1:-${TIM_LOG_DIR:-/tmp/tim-log}}; pat=${2:-*.log}
cur=""; tailpid=""
trap '[[ -n $tailpid ]] && kill $tailpid 2>/dev/null' EXIT
while true; do
  newest=$(ls -t "$dir"/$pat 2>/dev/null | head -1)
  if [[ -n $newest && $newest != "$cur" ]]; then
    [[ -n $tailpid ]] && kill $tailpid 2>/dev/null
    cur=$newest; clear; printf '\033[1;33m== %s ==\033[0m\n' "$(basename "$cur")"
    tail -n 40 -F "$cur" & tailpid=$!
  fi
  sleep 3
done
