#!/usr/bin/env bash
# Pemeriksa macet: proses pekerja hidup tetapi lognya tak berubah > N menit (bawaan 20) dilaporkan; --bunuh mematikannya (per PID, bukan per pola).
# Pakai: tim-cek.sh [menit=20] [--bunuh]
set -uo pipefail
mins=${1:-20}; kill_it=${2:-}; log_dir=${TIM_LOG_DIR:-/tmp/tim-log}; now=$(date +%s); found=0
for pid in $(pgrep -x codex; pgrep -x claude); do
  args=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null) || continue
  [[ $args == *exec* || $args == *" -p "* ]] || continue
  newest=$(ls -t "$log_dir"/*.log 2>/dev/null | head -1); [[ -n $newest ]] || continue
  idle=$(( (now - $(stat -c %Y "$newest")) / 60 ))
  if (( idle >= mins )); then found=1; echo "MACET? pid=$pid diam ${idle} menit (log: $newest)"; [[ $kill_it == --bunuh ]] && kill "$pid" && echo "  dimatikan"; fi
done
(( found )) || echo "tidak ada yang macet"
