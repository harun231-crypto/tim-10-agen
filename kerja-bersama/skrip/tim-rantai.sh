#!/usr/bin/env bash
# Antrean berurutan. Pakai: tim-rantai.sh <daftar.txt> ; baris daftar: provider:effort:berkas-tugas[:menit[:tulis|baca]]
# Berhenti seketika bila kuota habis (kode 75) supaya tidak membakar sisa antrean; lewati tugas yang timeout/gagal tetapi lanjut.
set -uo pipefail
list=${1:?daftar.txt}; here=$(cd "$(dirname "$0")" && pwd)
while IFS=: read -r prov effort task mins mode; do
  [[ -z ${prov:-} || $prov == \#* ]] && continue
  "$here/tim-worker.sh" "$prov" "$effort" "$task" "${mins:-50}" "${mode:-tulis}"; rc=$?
  [[ $rc == 75 ]] && { echo "KUOTA HABIS di $prov: antrean dihentikan. Lanjutkan setelah reset atau pindah provider."; exit 75; }
done < "$list"
echo "antrean selesai"
