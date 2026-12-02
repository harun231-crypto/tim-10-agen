# Codex sebagai otak (PM) saat Claude bermasalah

Kebalikan dari alur biasa. Dipakai bila Claude kehabisan kuota, tidak tersedia, atau gagal berulang. Hasil kerja tidak hilang: memori tim ada di Git dan `tim/`.

## Kapan beralih
Claude kena batas pemakaian (baris galat resmi), tidak bisa login, atau layanan mati lebih dari ~15 menit. Bos boleh menyuruh beralih kapan saja. Catat di `tim/keputusan.md` siapa beralih dan alasannya.

## Cara Codex menjadi Sciel
1. Buka Codex dari root repo (`codex -m gpt-6.2-sol -c 'model_reasoning_effort="high"'` untuk sesi PM; pekerja tetap `medium`). Prompt awal: `Baca AGENTS.md dan jalankan checkpoint registry sebagai Sciel (PM). Cocokkan HEAD, git status, tim/berikutnya.txt, tim/keputusan.md dan registri-tugas.md sebelum bertindak.`
2. Codex memakai gaya dan tugas PM dari `referensi/gaya-pm.md` dan `peran/01-pm.md`: bicara dengan Bos, memecah pekerjaan, menulis berkas tugas, memanggil pekerja, menilai laporan, menulis `tim/berikutnya.txt`.
3. Pekerja Claude tetap dipanggil bila ada kuota (`skrip/tim-worker.sh claude ...`); bila Claude sama sekali tidak ada, semua peran dikerjakan Codex (profil `tim-*` di `agen/`), dan pemeriksaan jadi **sementara** (lihat bawah).
4. Aturan yang sama berlaku tanpa pengecualian: Graphify sebelum/sesudah, Ponytail, lingkup sempit, bukti dijalankan PM sendiri di host, commit hanya atas izin Bos, tanpa push, kredensial tidak disimpan.

## Pemeriksaan sementara
Bila tidak ada provider independen, pemeriksa dari Codex (profil lain dari pelaksana) menilai dan hasilnya ditandai **diperiksa sementara** di serah-terima dan keputusan. Saat Claude pulih, pemeriksaan silang asli diulang SEBELUM merge atau rilis; hasil sementara tidak pernah dianggap final untuk perubahan izin, data, atau tulis kode.

## Kembali ke Claude
Saat kuota pulih: Codex menulis checkpoint (tugas berjalan, keputusan baru, bukti, risiko) di `registri-tugas.md` dan `tim/berikutnya.txt`, mengakhiri pekerja yang masih jalan, lalu Claude melanjutkan dengan `Baca AGENTS.md dan lanjutkan checkpoint <ID> sebagai Sciel`. Sebelum itu pastikan tidak ada dua penulis di checkout yang sama.

