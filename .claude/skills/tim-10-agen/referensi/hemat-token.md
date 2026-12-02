# Hemat token: cara kerja tim Claude × Codex

Diukur dari kerja nyata (Desember 2026). Prinsip: bayar token hanya untuk penalaran yang memang perlu; semua yang mekanis dikerjakan skrip.

## Angka nyata
| Kasus | Token | Pelajaran |
|---|---|---|
| Codex tugas delapan perbaikan, effort `high` | 184 ribu, 48 menit | `high` boros dan lambat |
| Codex tugas serupa lebih kecil, `medium` | 60 ribu, ±10 menit | `medium` cukup untuk pembangun |
| Tech Lead dengan prompt "periksa semuanya" | 34 menit tanpa hasil (dihentikan) | lingkup luas = membaca ulang segalanya |
| Tech Lead lingkup sempit + Graphify + ponytail-review | 66-78 ribu, 26-37 detik kerja | lingkup sempit menang |
| Security dan QA Penuh (masing-masing) | 125-129 ribu | Penuh hanya untuk izin/data/tulis kode |

## Aturan, urut dari penghematan terbesar
1. **Jangan polling dengan LLM.** Pengecekan berkala lewat cron membaca ulang seluruh percakapan setiap kali (biaya terbesar semalam). Pakai `skrip/tim-pengawas.sh` (tanpa LLM, mencetak satu baris hanya saat SELESAI/MACET/KUOTA) dengan Monitor; sesi PM bangun hanya saat ada kejadian. `tim-worker.sh` sudah memakai batas waktu, jadi macet pasti terpotong.
2. **Sesi PM pendek.** Setiap giliran membaca seluruh riwayat. Tulis checkpoint ke `tim/berikutnya.txt` dan `registri-tugas.md`, lalu `/compact` atau sesi baru setelah tiap batch lulus atau tiap ±2 jam. Memori ada di Git, bukan di percakapan.
3. **Laporan ke Bos maksimal 8 baris**, path bukan isi, tanpa mengulang yang sudah dikatakan. Jawaban panjang berulang adalah token keluaran yang mahal dan tidak dibaca.
4. **Model sesuai beban.** PM Opus untuk keputusan dan penilaian; pekerja Sonnet; DevOps dan pekerjaan mekanis Haiku; Codex `medium` (`low` untuk tambalan kecil). Pemeriksa Penuh hanya bila menyentuh izin, data, atau tulis kode; selain itu Ringan/Standar (satu pemeriksa).
5. **Lingkup sempit di prompt:** daftar butir yang diperiksa dan yang TIDAK diperiksa, bukti yang sudah ada (jangan diulang), target menit.
6. **Graphify sebelum membaca, ponytail sebelum menulis.** Baca hanya baris yang ditunjuk graf; perubahan terkecil.
7. **Lanjutkan agen, jangan panggil baru** (SendMessage), kecuali peran/area baru.
8. **Hasil satu kali jalan:** pemeriksa menjalankan tes sekali; PM tidak menjalankan ulang yang sudah dijalankan pemeriksa.
9. **Gambar dan tangkapan layar** hanya untuk menilai tampilan.
10. **Tolak fitur tak diminta.** Semalam banyak token habis untuk membangun fitur yang kemudian tidak dipakai; tanyakan "apakah ini dipakai minggu ini?" sebelum membangun.
