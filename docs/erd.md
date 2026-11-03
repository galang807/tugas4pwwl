# Entity Relationship Diagram (ERD)

Berikut merupakan rancangan hubungan tujuh tabel pada database akademik.

```mermaid
erDiagram
    PROGRAM_STUDIS ||--o{ MAHASISWAS : memiliki
    MAHASISWAS ||--o{ KRS : mengambil
    DOSENS ||--o{ KELAS_KULIAHS : mengajar
    MATA_KULIAHS ||--o{ KELAS_KULIAHS : memiliki
    KRS ||--o{ KRS_DETAILS : memiliki
    KELAS_KULIAHS ||--o{ KRS_DETAILS : dipilih

    PROGRAM_STUDIS {
        bigint id PK
        string kode UK
        string nama
        string jenjang
        boolean aktif
    }

    DOSENS {
        bigint id PK
        string nidn UK
        string nama
        string email UK
        boolean aktif
    }

    MAHASISWAS {
        bigint id PK
        bigint program_studi_id FK
        string nim UK
        string nama
        string email UK
        smallint angkatan
        boolean aktif
    }

    MATA_KULIAHS {
        bigint id PK
        string kode UK
        string nama
        tinyint sks
        tinyint semester_rekomendasi
        boolean aktif
    }

    KELAS_KULIAHS {
        bigint id PK
        bigint mata_kuliah_id FK
        bigint dosen_id FK
        string nama_kelas
        string tahun_akademik
        string semester
        smallint kapasitas
    }

    KRS {
        bigint id PK
        bigint mahasiswa_id FK
        string tahun_akademik
        string semester
        string status
        timestamp diajukan_at
    }

    KRS_DETAILS {
        bigint id PK
        bigint krs_id FK
        bigint kelas_kuliah_id FK
    }
```

## Keterangan

- PK (Primary Key): identitas utama setiap tabel.
- FK (Foreign Key): penghubung antar tabel.
- UK (Unique Key): kolom yang nilainya tidak boleh sama.

Relasi menunjukkan bahwa satu program studi dapat memiliki banyak mahasiswa, satu mahasiswa dapat memiliki beberapa KRS, dan setiap KRS dapat memiliki beberapa detail kelas kuliah.