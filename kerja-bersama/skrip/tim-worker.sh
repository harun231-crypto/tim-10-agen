#!/usr/bin/env bash
# Jalankan SATU pekerja lintas provider dengan batas waktu, log, dan deteksi batas kuota yang benar.
# Pakai: tim-worker.sh <codex|claude> <effort|-> <berkas-tugas.md> [batas-menit=50] [tulis|baca=tulis]
# Kode keluar: 0 selesai | 124 melewati batas waktu | 75 kuota provider habis | lain = gagal.
# Env: TIM_LOG_DIR (bawaan /tmp/tim-log), TIM_DRY=1 (hanya cetak perintah), CODEX_HOME (laci login khusus bila ada).
set -uo pipefail
prov=${1:?codex|claude}; effort=${2:--}; task=${3:?berkas tugas}; mins=${4:-50}; mode=${5:-tulis}
[[ -f $task ]] || { echo "Berkas tugas tidak ada: $task" >&2; exit 2; }
log_dir=${TIM_LOG_DIR:-/tmp/tim-log}; mkdir -p "$log_dir"
name=$(basename "$task" .md); log="$log_dir/$prov-$name.log"
prompt="Kerjakan tugas di $task. Baca AGENTS.md dan berkas itu dulu. Bila tugas sebelumnya di antrean sudah selesai, periksa git diff untuk keadaan terkini."
case $prov in
  codex)
    sandbox=workspace-write; [[ $mode == baca ]] && sandbox=read-only
    cmd=(codex exec -s "$sandbox" -c approval_policy=never)
    [[ $effort != - ]] && cmd+=(-c "model_reasoning_effort=$effort")
    cmd+=("$prompt") ;;
  claude)
    tools="Read,Grep,Glob,Edit,Write,Bash"; perm=bypassPermissions
    [[ $mode == baca ]] && { tools="Read,Grep,Glob"; perm=dontAsk; }
    cmd=(claude -p --output-format text --tools "$tools" --permission-mode "$perm")
    [[ $effort != - ]] && cmd+=(--model "$effort")
    cmd+=("$prompt") ;;
  *) echo "Provider tidak dikenal: $prov" >&2; exit 2 ;;
esac
if [[ ${TIM_DRY:-0} == 1 ]]; then printf 'timeout %sm' "$mins"; printf ' %q' "${cmd[@]}"; echo " > $log"; exit 0; fi
# Jendela pantau di desktop (Konsole/terminal bawaan) bila ada layar; menutupnya tidak menghentikan pekerja.
if [[ ${TIM_TERMINAL:-1} == 1 && -n ${DISPLAY:-}${WAYLAND_DISPLAY:-} ]] && ! pgrep -f "tim-pantau.sh $log_dir" >/dev/null 2>&1; then
  term=$(command -v konsole || command -v x-terminal-emulator || true)
  [[ -n $term ]] && { nohup "$term" -e "$(cd "$(dirname "$0")" && pwd)/tim-pantau.sh" "$log_dir" >/dev/null 2>&1 & }
fi
start=$(date +%s)
timeout "${mins}m" "${cmd[@]}" > "$log" 2>&1 < /dev/null; rc=$?
dur=$(( $(date +%s) - start ))
# Batas kuota SUNGGUHAN = baris galat provider, bukan kata "usage limit" di dalam kode yang ditulis agen.
if grep -qE "You.ve hit your usage limit|Claude AI usage limit reached|rate_limit_error|Credit balance is too low" "$log"; then rc=75; fi
echo "$prov $name rc=$rc ${dur}s log=$log"
exit $rc
