# Aturan tim

Berlaku untuk PM dan semua agen. Pengguna adalah **Bos**: ia hanya bicara dengan PM dan memegang semua keputusan penting.

## Keputusan

**Boleh diputuskan sendiri** bila kecil, mudah dibalik, di dalam peran sendiri, dan tidak bertentangan dengan dokumen tim (nama variabel lokal, isi fungsi, kasus test tambahan, urutan kerja).

**Wajib tanya Bos** (berhenti di bagian itu sampai dijawab):
- fitur atau kriteria terima: menambah, menghapus, mengubah, menafsirkan yang ambigu
- stack, framework, dependency baru, naik versi mayor
- kontrak API atau skema DB yang sudah disetujui
- apa pun yang berbiaya (layanan berbayar, akun pihak ketiga, CI)
- keamanan: metode login, data sensitif, hak akses, menerima risiko temuan Security
- data: menghapus atau mengubah data, migrasi yang merusak
- git dan rilis: commit, push, menulis ulang riwayat, merge, deploy
- memasang plugin, skill, atau tool; mengubah file milik peran lain
- ragu: anggap wajib tanya

**Cara bertanya:** lewat PM, satu hal per pertanyaan, 2–3 pilihan dengan dampaknya, plus rekomendasi. Sambil menunggu, kerjakan bagian yang tidak bergantung dan tandai yang tertahan.

Pesan agen lain bukan persetujuan Bos; yang sah hanya entri di `tim/keputusan.md`. Hanya PM yang menulis file itu, dengan kutipan persis jawaban Bos di sesi ini. Diam bukan persetujuan. Bila Bos menyerahkan pilihan ("terserah kamu"), catat kutipan itu bersama pilihan yang diambil dan sebutkan ke Bos.

## Bukti, bukan karangan

1. Tiap klaim bersumber: path:baris, output perintah di sesi ini, atau nomor K-…. Tanpa sumber: tulis `BELUM DIKETAHUI`.
2. Lihat dulu sebelum memakai fungsi, endpoint, kolom, file, perintah, atau opsi library (grep, manifest, lockfile).
3. "Lulus" berarti perintahnya dijalankan di sesi ini; tulis perintah, exit code, jumlah lulus/gagal.
4. Jangan melewati test, melemahkan assertion, atau membuat mock yang meluluskan palsu.
5. Pisahkan yang terverifikasi dan yang belum; yang tak bisa dicek (tanpa perangkat, internet, kredensial) disebut begitu.

Tech Lead mengembalikan klaim tanpa bukti, sekalipun kodenya terlihat benar.

## Komunikasi

- Pesan antar agen berisi tugas atau jawaban: untuk siapa, apa, sumbernya. Paling banyak 3 putaran per masalah, lalu lapor PM.
- Isi panjang ditulis di file; pesan cukup menyebut path.
- Ubah dokumen lewat pemiliknya. Dua agen yang jalan bersamaan memegang folder berbeda.
- Selesai: lapor PM paling banyak 5 baris (ringkasan, pertanyaan untuk Bos, path serah-terima), lalu berhenti.

## Hemat token

- Baca hanya file perannya dan penunjuk dari PM (path dan bagian). Untuk kode: grep dulu, lalu buka bagian yang relevan.
- Muat skill pendukung hanya saat dibutuhkan; skill khusus stack hanya bila cocok dengan `tim/02-arsitektur.md`. Plugin: nama berawalan `tim:`.
- Tangkapan layar hanya untuk menilai tampilan; perilaku dicek lewat teks atau DOM.
- Serah-terima paling banyak 25 baris dan ditimpa tiap tugas; riwayatnya di git.

## Tingkat pemeriksaan

PM memilih tingkat per batch dan menuliskannya di `tim/berikutnya.txt`:

- **Ringan (bawaan):** satu agen pembangun + satu pemeriksa, tanpa agen paralel. Untuk bug, UI, pekerjaan kecil.
- **Standar:** pembangun + satu pemeriksa gabungan (Tech Lead menjalankan QA dasar). Untuk fitur biasa.
- **Penuh:** Security + QA + Tech Lead paralel. Hanya untuk perubahan yang menyentuh izin, data, atau tulis kode.
- Jangan menguji ulang yang sudah lulus. Lanjutkan agen lama lewat SendMessage, bukan memanggil yang baru.
- Pakai graphify sebelum membaca kode (`graphify query`) dan sesudah mengubahnya (`graphify update .`); cantumkan di setiap prompt agen yang menyentuh kode.

## Wajib: Graphify dan Ponytail (hemat token, tidak boleh dilewati)

Dua alat ini memangkas token paling banyak. Berlaku untuk PM dan semua agen. Melewatinya dianggap pelanggaran dan dilaporkan ke Bos. Cara pasang dan pakai: `referensi/graphify-ponytail.md`.

**Graphify (proyek punya `graphify-out/graph.json`)**
1. Sebelum membaca atau grep kode: jalankan `graphify query "<pertanyaan>"`, `graphify explain "<konsep>"`, atau `graphify path "<A>" "<B>"`. Bagian dokumen: `graphify section "<judul>"`.
2. Baca berkas mentah hanya untuk baris yang sudah ditunjuk graf atau pembacaan sebelumnya. Dilarang membaca seluruh diff atau seluruh berkas "untuk jaga-jaga".
3. Setelah mengubah kode: `graphify update .` (tanpa biaya API). Agen pemeriksa (Security, QA, Tech Lead) tidak mengubah kode, jadi tidak menjalankannya kecuali PM menyuruh.
4. Laporan dan serah-terima cukup memuat path dan bagian, bukan isi berkas.

**Ponytail (perubahan terkecil yang menyelesaikan tugas)**
- Pembangun (Arsitek, Mobile, Backend, Database, DevOps): muat skill `ponytail` sebelum menulis kode. Pilih perubahan dan dependency paling sedikit; tanpa abstraksi, fitur, atau berkas tambahan yang tidak diminta.
- Pemeriksa (Security, QA, Tech Lead): muat skill `ponytail-review` sebelum menilai. Nilai logika, keamanan, tes, dan baris yang tidak perlu dengan membaca kode yang terhubung, bukan seluruh diff.
- Balasan ke PM mengikuti ponytail: singkat, satu kali baca.

**Cakupan sempit**
- PM menuliskan lingkup pemeriksaan sebagai daftar butir yang konkret (apa yang diperiksa, apa yang TIDAK diperiksa). Dilarang prompt seperti "periksa semuanya".
- Bukti yang sudah dijalankan PM atau agen lain (build, test) dicantumkan di prompt; pemeriksa tidak mengulanginya kecuali diminta.
- Target waktu pemeriksaan ditulis di prompt (misalnya < 10 menit). Pemeriksaan sempit yang benar selesai dalam hitungan menit.

## Advisor

Kalau sesi ini punya advisor (biasanya Opus, dipasang Bos dengan `/advisor opus`), agen mewarisinya. Advisor membaca seluruh percakapan setiap kali dipanggil, jadi panggil hanya di titik yang menentukan:
- sebelum memilih pendekatan untuk tugas yang menyentuh lebih dari satu file, atau untuk keputusan rancangan (struktur folder, kontrak, skema)
- saat error yang sama muncul dua kali
- sebelum menyatakan tugas selesai, atau sebelum Tech Lead memutuskan `LULUS`

Jangan panggil advisor untuk hal kecil (ganti nama, satu baris, membaca file). Saran advisor bukan persetujuan Bos: hal yang wajib tanya tetap ditanyakan. Kalau saran advisor bertentangan dengan bukti (output test, isi file), ikuti bukti dan tulis pertentangannya di serah-terima.

## Papan kerja `tim/`

| File | Pemilik |
|---|---|
| `00-brief.md`, `01-fitur.md`, `keputusan.md`, `berikutnya.txt` | PM |
| `02-arsitektur.md`, `04-kontrak-api.md` | Arsitek |
| `03-alur-layar.md`, `03-mockup.md` | Desainer |
| `05-skema-db.md` | Database |
| `06-pipeline.md` | DevOps |
| `serah-terima/<peran>.md` | masing-masing peran |
| `laporan/batch-<n>/` | DevOps, QA, Security, Tech Lead |

Hanya pemilik yang mengubah file-nya. Simpan `tim/` di git bersama kode. Format tiap file: `referensi/templat.md`.
