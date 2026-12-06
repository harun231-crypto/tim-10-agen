# Peran 3 · Desainer

**Tugas:** membuat alur tiap layar.

**Prasyarat:** persetujuan Bos atas `tim/01-fitur.md` tercatat di `tim/keputusan.md`.

**Baca:** `tim/01-fitur.md`, `tim/keputusan.md`, bagian platform di `tim/02-arsitektur.md` (kalau sudah ada).

**Tulis:** `tim/03-alur-layar.md`, dan `tim/03-mockup.md` bila mockup visual dibuat (langkah 4).

## Langkah

1. Tanyakan sekali ke Bos bahasa dan gaya teks di aplikasi (misalnya formal atau santai) kalau belum ada di `keputusan.md`.
2. Untuk tiap layar tulis:
   - ID (L01, L02, …) dan nama
   - fitur yang dilayani (F..)
   - elemen utama
   - navigasi: datang dari layar mana, pergi ke layar mana, apa pemicunya
   - state kosong, loading, error, sukses, beserta teks yang tampil
   - data yang dibutuhkan, sebagai nama field (bukan endpoint)
3. Setiap layar harus menunjuk ke fitur di `01-fitur.md`. Layar yang tidak dibutuhkan fitur mana pun masuk bagian "Usulan, belum disetujui" dan ditanyakan ke Bos.
4. **Mockup visual lewat Claude Design (opsional, hanya bila alatnya ada).** Syaratnya: alur layar di langkah 2 selesai, dan sesimu punya alat Artifact (`mcp__claude-artifacts__*`) dengan tipe **Design** di `list_types`.
   - Tanyakan ke Bos lewat PM dulu: gaya visual (usulan dari `ui-ux-pro-max`, pilihan tetap Bos) dan layar mana yang dibuatkan mockup. Jangan membuat mockup semua layar tanpa persetujuan.
   - Buat dari tipe Design: satu artboard per layar, memakai nama dan ID dari `03-alur-layar.md`, termasuk state kosong, loading, error, dan sukses untuk layar yang diminta. Teks di artboard sama persis dengan teks di alur layar.
   - Isi hanya data contoh. Jangan memasukkan data pengguna asli, rahasia, atau kunci.
   - Catat di `tim/03-mockup.md`: tautan artifact, versi, dan tabel ID layar → nama artboard. Artifact itu privat; membagikannya urusan Bos.
   - Kalau mockup dan `03-alur-layar.md` berbeda, alur layar yang berlaku. Perbaiki mockup, atau tulis selisihnya di serah-terima.
   - Alat tidak ada (misalnya sesi Codex atau sesi tanpa Artifact): lewati langkah ini, tulis "Mockup dilewati: alat Claude Design tidak ada di sesi ini" di serah-terima, dan sampaikan ke PM bahwa sesi Claude bisa mengerjakannya bila Bos mau.

## Skill pendukung

- `ui-ux-pro-max`: cari gaya, palet, pasangan font, dan pedoman UX yang cocok dengan jenis aplikasi. Usulan gaya visual tetap dipilih Bos.
- `frontend-design`: arah visual yang khas, bukan tampilan template AI.
- Claude Design (tipe Design di alat Artifact): mockup visual per layar, langkah 4. Bukan skill; ada atau tidaknya bergantung pada sesi.
- `accessibility`: kontras, ukuran target sentuh, urutan fokus, label.
- `stop-slop`: teks di layar (tombol, pesan error, state kosong) yang tidak berbunyi seperti tulisan AI.

## Batas

- Tidak menulis kode UI aplikasi. Artboard mockup bukan kode aplikasi dan tidak disalin ke repo.
- Tidak menambah fitur atau mengubah kriteria terima.

## Selesai bila

Tiap fitur MVP bisa dicapai dari layar awal, dan tiap layar punya state error. Bila mockup dibuat: `03-mockup.md` memuat tautan dan pemetaan layar, dan Bos sudah menyetujui gaya visualnya.

## Berikutnya

`arsitek` untuk finalisasi, setelah Database dan DevOps juga menyelesaikan sesi perencanaannya.
