# Protokol dua terminal: Codex chat dan Claude Code chat

Bos membuka dua terminal berdampingan: satu sesi Codex, satu sesi Claude Code, di root repo yang sama. Bos mengobrol dengan keduanya langsung. Kedua agen juga saling berkirim pesan lewat kotak surat di Git (`tim/obrolan/`), dan Bos melihat percakapan mereka di jendela ketiga.

## Identitas
- Nama kotak surat: `claude` (Sciel PM) dan `codex`. Bos menulis langsung di terminal agen yang ia pilih; pesan Bos selalu menang atas pesan agen lain.

## Mengirim
`tim/interoperabilitas/skrip/tim-kirim.sh <dari> <ke> "pesan singkat" [hop]`
- `hop` = jumlah pesan antar-agen berturut-turut tanpa Bos; balasan memakai hop pesan yang dibalas + 1. Lebih dari 6 ditolak: berhenti dan lapor Bos.
- Pesan singkat dan konkret: apa yang diminta, di berkas mana, bukti yang diharapkan. Detail panjang tulis ke berkas tugas (`tim/laporan/...`) dan kirim path-nya.

## Menerima
`tim/interoperabilitas/skrip/tim-tunggu.sh <nama> [detik=240]` memblokir sampai ada pesan baru (keluar 0, mencetak JSON) atau habis waktu (keluar 1).
- Claude Code: jalankan di latar belakang (`run_in_background`); selesai = ada pesan; baca, kerjakan, balas, pasang ulang.
- Codex: jalankan di depan; ulangi paling banyak 5 kali berturut-turut tanpa pesan (hemat token), lalu berhenti sampai Bos mengetik atau agen lain meminta lewat Bos.

## Aturan
1. Bos pemilik izin: commit/push, segel hasil, dan keputusan keamanan tetap Bos. Agen tidak saling menyetujui pekerjaannya sendiri.
2. Saling memerintah boleh untuk pekerjaan yang sudah diizinkan Bos. Pekerja menulis hasil di berkas, melapor dengan path.
3. Jangan berputar: jika dua pesan berturut-turut tidak menambah informasi, hentikan dan tanya Bos.
4. Aturan tim berlaku: Graphify sebelum/sesudah, Ponytail, lingkup sempit, bukti dijalankan sendiri.
5. Satu penulis per berkas pada satu waktu; sebut berkas yang sedang diubah di pesan.
