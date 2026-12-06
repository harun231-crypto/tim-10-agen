# Panduan Graphify dan Ponytail

Aturan wajibnya ada di `aturan-tim.md`, bagian "Wajib: Graphify dan Ponytail". Berkas ini menjelaskan cara memasang dan memakainya.

## Ponytail (sudah ikut di repo)

Dua skill, tidak perlu dipasang terpisah. Lewat plugin namanya `tim:ponytail` dan `tim:ponytail-review`.

| Skill | Dipakai | Gunanya |
|---|---|---|
| `ponytail` | Arsitek, Mobile, Backend, Database, DevOps, sebelum menulis kode | Perubahan terkecil yang menuntaskan tugas; tanpa fitur, abstraksi, atau dependency yang tidak diminta |
| `ponytail-review` | Security, QA, Tech Lead, sebelum menilai | Menilai kode yang berlebihan dengan membaca kode yang terhubung, bukan seluruh diff |

- Aktif sepanjang sesi. Ganti tingkat: `/ponytail lite`, `/ponytail full` (bawaan), `/ponytail ultra`, dan `/ponytail off` untuk mematikan.
- Balasannya singkat dan ditutup satu dua baris: apa yang dilewati atau belum diperiksa, dan risikonya.

## Graphify (skill ikut di repo, programnya dipasang otomatis)

Graphify memetakan kode dan dokumen proyek menjadi graf pengetahuan (`graphify-out/graph.json`). Agen bertanya ke graf, jadi tidak perlu membaca banyak berkas.

Skill-nya ada di `.claude/skills/graphify`, jadi ikut terpasang bersama plugin. Programnya adalah paket Python `graphifyy` (dua huruf y, bukan `graphify-rs`), versi yang diuji 0.9.127, lisensi Apache-2.0.

### Pasang (sekali per laptop)

- **Skrip `kerja-bersama/pasang.sh`** memasang paketnya sendiri (lewat `uv`, `pipx`, atau `pip --user`) dan skill Codex-nya. Butuh Python 3.11.5 ke atas.
- **Hanya plugin Claude Code, tanpa skrip:** ketik `/graphify .` di proyek. Skill itu memasang paketnya sendiri bila belum ada.

Perintah `query`, `explain`, `path`, `section`, dan `update` semuanya ada di versi yang diuji.

### Siapkan per proyek (sekali)

Di akar proyek, buka Claude Code (atau Codex) lalu bangun graf pertama:

```
/graphify .
```

Codex memakai `$graphify .`. Pembangunan pertama bisa memakai token untuk membaca dokumen atau gambar. `graphify update .` hanya membaca ulang kode dan tidak memakai LLM. Setelah itu, agar asisten benar-benar memakai graf:

```bash
graphify claude install     # Claude Code
graphify codex install      # Codex
```

Perintah itu menulis petunjuk ke `CLAUDE.md` atau `AGENTS.md` proyek dan memasang pengait sebelum asisten membaca berkas.

### Pakai sehari-hari

| Perlu | Perintah |
|---|---|
| Mencari tahu cara kerja sesuatu | `graphify query "apa yang menghubungkan login ke database?"` |
| Menjelaskan satu konsep atau fungsi | `graphify explain "APIRouter"` |
| Jalur antara dua bagian | `graphify path "Login" "Database"` |
| Setelah mengubah kode | `graphify update .` |

Baca berkas mentah hanya untuk baris yang ditunjuk graf.

### Git

Simpan `graphify-out/` di git supaya tim mulai dengan peta yang sama. Tambahkan ke `.gitignore`:

```
graphify-out/manifest.json
graphify-out/cost.json
```

### Bila graf belum ada

Aturan Graphify hanya berlaku bila proyek punya `graphify-out/graph.json`. Tanpa itu, agen tetap membaca sempit: cari dengan grep, baca baris yang perlu saja, dan jangan membaca seluruh diff.
