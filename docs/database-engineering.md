# Dokumentasi Database Engineering dengan Laravel

## 1. Pendahuluan

Database Engineering merupakan proses perancangan dan pengelolaan database agar data tersimpan secara terstruktur, saling terhubung, dan mudah dikelola.

Pada praktikum ini digunakan Laravel dan MySQL untuk membangun database akademik yang terdiri dari tujuh tabel utama.

## 2. Struktur Database

Database akademik memiliki tujuh tabel utama:

1. `program_studis`
2. `dosens`
3. `mahasiswas`
4. `mata_kuliahs`
5. `kelas_kuliahs`
6. `krs`
7. `krs_details`

## 3. Relasi Antar Tabel

Relasi antar tabel dijelaskan sebagai berikut:

| Tabel | Relasi | Keterangan |
|---|---|---|
| program_studis | HasMany Mahasiswa | Satu program studi memiliki banyak mahasiswa |
| mahasiswas | BelongsTo ProgramStudi | Mahasiswa memiliki satu program studi |
| mahasiswas | HasMany Krs | Mahasiswa dapat memiliki banyak KRS |
| dosens | HasMany KelasKuliah | Dosen dapat mengajar banyak kelas |
| mata_kuliahs | HasMany KelasKuliah | Mata kuliah dapat memiliki beberapa kelas |
| kelas_kuliahs | BelongsTo Dosen | Kelas memiliki satu dosen |
| kelas_kuliahs | BelongsTo MataKuliah | Kelas memiliki satu mata kuliah |
| krs | BelongsTo Mahasiswa | KRS dimiliki satu mahasiswa |
| krs | HasMany KrsDetail | KRS memiliki banyak detail |
| krs_details | BelongsTo Krs | Detail dimiliki satu KRS |
| krs_details | BelongsTo KelasKuliah | Detail mengacu pada satu kelas |

## 4. Foreign Key dan Aturan Penghapusan

Foreign key digunakan untuk menjaga hubungan antar tabel.

Aturan penghapusan yang digunakan:

- `restrictOnDelete`: data induk tidak dapat dihapus jika masih memiliki data terkait.
- `nullOnDelete`: foreign key menjadi NULL ketika data dosen dihapus.
- `cascadeOnDelete`: detail KRS ikut terhapus ketika data KRS dihapus.

Aturan tersebut digunakan untuk menjaga konsistensi data akademik.

## 5. Index dan Unique Constraint

Index digunakan untuk membantu mempercepat pencarian data.

Index yang digunakan antara lain:

- `program_studi_id` dan `angkatan` pada tabel mahasiswa.
- `tahun_akademik` dan `semester` pada tabel kelas kuliah.

Unique constraint digunakan untuk mencegah data ganda:

- Kode program studi.
- NIDN dan email dosen.
- NIM mahasiswa.
- Kode mata kuliah.
- Kombinasi kelas dan periode akademik.
- Kombinasi mahasiswa dan periode KRS.
- Kombinasi KRS dan kelas kuliah.

## 6. Factory dan Seeder

Factory dan Seeder digunakan untuk menghasilkan data pengujian secara otomatis.

Data yang dibuat:

| Data | Jumlah |
|---|---:|
| Program Studi | 3 |
| Dosen | 5 |
| Mata Kuliah | 10 |
| Mahasiswa | 50 |
| Kelas Kuliah | 10 |

Seeder dijalankan menggunakan perintah:

```bash
php artisan db:seed
```

## 7. Database Transaction

Pembuatan KRS menggunakan `DB::transaction()`.

Proses transaksi meliputi:

1. Membuat data KRS.
2. Menambahkan detail kelas kuliah.
3. Mengambil data relasi KRS.

Jika terjadi kesalahan saat menyimpan detail, seluruh transaksi dibatalkan melalui rollback.

## 8. Pengujian Transaksi

Pengujian dilakukan menggunakan perintah:

```bash
php artisan test --filter=KrsTransactionTest
```

Hasil pengujian:

- KRS berhasil dibuat dengan tiga detail: PASS.
- Transaksi rollback jika detail gagal: PASS.

Total pengujian: 2 passed dengan 4 assertions.

## 9. Kesimpulan

Praktikum Database Engineering berhasil menerapkan migration, foreign key, unique constraint, index, relasi Eloquent, factory, seeder, serta database transaction pada sistem akademik berbasis Laravel dan MySQL.