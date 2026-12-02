# Claude × Codex: cara kerja yang sudah terbukti

Ditulis dari kerja nyata sebuah proyek (Desember 2026). Cukup dua CLI (Claude Code dan Codex) dan skrip di `kerja-bersama/skrip/`.

## 1. Pembagian peran
- Claude: PM (Sciel), Backend, QA, Security, Tech Lead. Codex: Arsitek, Desainer, Frontend, Database, DevOps. Boleh ditukar sesuai kuota, tetapi **pemeriksa selalu dari provider lain** dan **tidak ada yang menyetujui karyanya sendiri**.
- Pekerjaan satu provider diperiksa provider lain; bukti (build, tes) dijalankan oleh PM sendiri di host, bukan dipercaya dari laporan pekerja.

## 2. Memanggil pekerja
- Satu pekerja = satu berkas tugas `tim/laporan/<batch>/tugas-<nama>.md` berisi: blok WAJIB (Graphify sebelum baca, `graphify update .` sesudah, Ponytail), lingkup konkret (apa yang dikerjakan dan TIDAK), bukti yang diminta, larangan commit/push, dan "berhenti begitu selesai".
- Jalankan lewat `skrip/tim-worker.sh <codex|claude> <effort> <berkas> [menit] [tulis|baca]`. Bawaan: Codex effort `medium` (`high` terlalu lambat dan boros), batas 50 menit, log di `$TIM_LOG_DIR`.
- Antrean: `skrip/tim-rantai.sh daftar.txt` (baris `provider:effort:berkas[:menit[:mode]]`). Berhenti seketika saat kuota habis (kode 75).
- Pantauan langsung: `tim-worker.sh` otomatis membuka jendela terminal di desktop (Konsole/terminal bawaan) yang mengikuti log pekerja terbaru lewat `skrip/tim-pantau.sh`; menutup jendela tidak menghentikan pekerja; matikan dengan `TIM_TERMINAL=0`. Itu penampil log, bukan sesi interaktif (sesi Codex interaktif di checkout yang sama bentrok dengan pekerja: "thread already has an active writer").
- Pengawasan: `skrip/tim-cek.sh 20 --bunuh` mematikan pekerja yang hidup tetapi lognya diam > 20 menit. Pasang sebagai cron/loop selama antrean berjalan.

## 3. Resep izin Codex baca-saja yang terbukti (CLI 0.172.0)
`CODEX_HOME=<laci login khusus>` dipakai LANGSUNG (bukan symlink, bukan salinan, bukan di /tmp). Profil:
`default_permissions="gs"` + `permissions.gs={filesystem={":root"="deny",":minimal"="read","<workspace>"="read","<direktori rilis codex>"="read","<laci login>"="deny"},network={enabled=false}}`, ditambah `--ephemeral --ignore-user-config --ignore-rules --strict-config -c approval_policy="never"` dan prompt lewat stdin. Hasil uji: baca workspace OK; berkas login ditolak; `~/.ssh` tak terlihat; jaringan perintah mati; tulis ditolak. Untuk tulis: workspace = `"write"` (sebaiknya di worktree). Jangan membungkus Codex dengan bubblewrap: bwrap bersarang gagal ("No permissions to create a new namespace") dan `--disable-userns` bukan sebabnya.

## 4. Pekerja Claude
Baca-saja: `claude -p --tools "Read,Grep,Glob" --permission-mode dontAsk`. Tulis: `--tools "Read,Grep,Glob,Edit,Write,Bash" --permission-mode bypassPermissions` di worktree. Catatan: aturan `Write(/**)` tidak berlaku; cukup `Edit(/**)`. Biner dipanggil lewat jalur nyatanya bila di dalam sandbox yang menyembunyikan HOME.

## 5. Aturan hemat
Graphify sebelum membaca kode; Ponytail (perubahan terkecil); lingkup sempit di prompt; jangan mengulang bukti yang sudah dijalankan; pemeriksa memuat `ponytail-review`; Codex `medium`.

## 6. Kuota habis (cadangan dua arah)
Provider habis → alihkan peran ke provider lain (identitas peran tetap). Pemeriksa independen tak tersedia → pemeriksaan **sementara** oleh agen lain provider yang sama, ditandai, lalu diulang oleh provider lain saat pulih sebelum merge. Dua-duanya habis → jeda antrean, lanjut otomatis saat pulih (paling lambat reset mingguan). Kegagalan kuota SUNGGUHAN dikenali dari baris galat provider ("You've hit your usage limit"), bukan dari kata "usage limit" di dalam kode yang ditulis agen. Lihat `codex-sebagai-otak.md` bila Claude yang bermasalah.

## 7. Pelajaran yang mahal
1. Antrean tanpa batas waktu: satu pekerja hidup tetapi diam 4 jam menahan semuanya → selalu `timeout` + pemeriksa berkala.
2. `pgrep -f "<nama tugas>"` di dalam skrip menemukan dirinya sendiri → tunggu dengan PID, bukan pola.
3. `pkill -f` pola yang juga ada di shell sendiri membunuh shell → matikan per PID.
4. `codex login --device-auth` tanpa `CODEX_HOME` menghapus login utama saat gagal → selalu set `CODEX_HOME` untuk login laci.
5. Probe `codex` dengan `CODEX_HOME` = laci login membuat `tmp/`, `log/` di laci → jangan menaruh pemeriksaan ketat "hanya auth.json" di laci itu.
6. Mengklaim "dikabari otomatis" tanpa memeriksa peluncuran: opsi yang salah (`--full-auto`) gagal seketika → baca keluaran 10 detik pertama setiap peluncuran.
7. Tes yang lulus di sandbox pekerja belum bukti: sandbox pekerja menolak `listen` dan namespace → PM menjalankan di host.
8. Perintah `!` Claude Code tidak menunggu login browser; login interaktif dilakukan di terminal biasa.
