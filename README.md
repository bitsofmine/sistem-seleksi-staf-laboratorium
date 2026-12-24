# Sistem Seleksi Staf Laboratorium

Aplikasi desktop berbasis Java Swing untuk membantu proses pengelolaan dan seleksi calon Asisten Laboratorium dan Admin Laboratorium. Aplikasi ini menggunakan database MySQL untuk menyimpan data pendaftar, mengelola penilaian, serta menampilkan hasil seleksi.

## Identitas Pengembang

- **Nama:** Fajar Dwi Saputra
- **Project:** Sistem Seleksi Staf Laboratorium
- **Platform:** Desktop Application

## Fitur Aplikasi

- **Dashboard:** Menampilkan statistik pendaftar, jumlah kelulusan, rata-rata nilai, grafik, dan diagram.
- **Data Pendaftar:** Menampilkan seluruh data calon staf laboratorium.
- **Tambah Data:** Menambahkan data pendaftar baru.
- **Edit Data:** Mengubah informasi dan nilai pendaftar.
- **Hapus Data:** Menghapus data pendaftar.
- **Pencarian dan Filter:** Mempermudah pencarian berdasarkan kriteria tertentu.
- **Detail Pendaftar:** Menampilkan informasi lengkap pendaftar.
- **Perhitungan Nilai:** Menghitung nilai akhir berdasarkan komponen penilaian.
- **Status Seleksi:** Menampilkan hasil seleksi Lulus atau Tidak Lulus.
- **Ranking:** Menampilkan peringkat pendaftar berdasarkan nilai akhir.
- **Ekspor PDF:** Menghasilkan dokumen detail pendaftar dalam format PDF.

## Teknologi yang Digunakan

| Teknologi | Keterangan |
|---|---|
| Java JDK 21 | Bahasa pemrograman |
| NetBeans IDE 22 | Integrated Development Environment |
| Java Swing | Antarmuka aplikasi desktop |
| MySQL | Database |
| Apache Ant | Build project |
| MySQL Connector/J | Koneksi Java dengan MySQL |
| OpenPDF | Pembuatan dokumen PDF |
| AbsoluteLayout | Library pendukung tampilan GUI |

## Struktur Project

```text
GUI_Mahasiswa_mysql/
│
├── database/
│   └── db_pendaftaran.sql
│
├── lib/
│   ├── AbsoluteLayout.jar
│   ├── mysql-connector-j-26.7.0.jar
│   └── openpdf-1.4.2.jar
│
├── nbproject/
│
├── src/
│   └── guiMahasiswa/
│       ├── DialogDetail.java
│       ├── DialogDetail.form
│       ├── Koneksi.java
│       ├── MainFrame.java
│       ├── MainFrame.form
│       ├── PanelDashboard.java
│       ├── PanelDashboard.form
│       ├── PanelDataPendaftar.java
│       ├── PanelDataPendaftar.form
│       ├── PanelTambahPendaftar.java
│       ├── PanelTambahPendaftar.form
│       └── UjiKoneksi.java
│
├── test/
├── .gitignore
├── build.xml
├── manifest.mf
└── README.md
```

File `.form` digunakan oleh NetBeans GUI Builder untuk mengelola desain antarmuka aplikasi.

## Persyaratan Sistem

Sebelum menjalankan aplikasi, pastikan perangkat sudah memiliki:

1. JDK 21.
2. NetBeans IDE 22.
3. MySQL atau MariaDB.
4. Library pendukung yang tersedia di folder `lib`.

## Cara Instalasi dan Menjalankan

### 1. Clone Repository

```bash
git clone https://github.com/Qzekky-web/sistem-seleksi-staf-laboratorium.git
```

Ganti `USERNAME` dengan username GitHub pemilik repository.

### 2. Import Database

1. Jalankan Apache dan MySQL melalui XAMPP.
2. Buka phpMyAdmin.
3. Buat atau pilih database `db_pendaftaran`.
4. Pilih menu Import.
5. Pilih file `database/db_pendaftaran.sql`.
6. Jalankan proses import.

File SQL sudah dilengkapi data dummy untuk mencoba fitur aplikasi.

### 3. Buka Project di NetBeans

1. Jalankan NetBeans IDE 22.
2. Pilih **File → Open Project**.
3. Pilih folder project.
4. Tunggu sampai project selesai dimuat.

### 4. Konfigurasi Database

Buka file:

```text
src/guiMahasiswa/Koneksi.java
```

Sesuaikan konfigurasi berikut dengan pengaturan MySQL masing-masing:

```java
private static final String URL =
    "jdbc:mysql://localhost:3306/db_pendaftaran"
    + "?useSSL=false&serverTimezone=Asia/Jakarta";

private static final String USER = "root";
private static final String PASSWORD = "";
```

Jika MySQL menggunakan password, sesuaikan nilai `PASSWORD`.

### 5. Jalankan Aplikasi

1. Pastikan MySQL sudah aktif.
2. Buka project di NetBeans.
3. Klik kanan project.
4. Pilih **Clean and Build**.
5. Jalankan class utama `guiMahasiswa.MainFrame`.

## Database

Nama database: `db_pendaftaran`

Nama tabel utama: `pendaftaran`

Tabel menyimpan informasi:

- ID pendaftar.
- Posisi yang dilamar.
- NIM.
- Nama.
- Program studi.
- Nilai tes tulis.
- Nilai coding.
- Nilai wawancara.
- Nilai khusus.
- Nilai akhir.
- Keterangan kelulusan.
- Tanggal pendaftaran.

## Catatan

- Project dikembangkan menggunakan Java Swing dan NetBeans GUI Builder.
- File `.java` dan `.form` dipertahankan agar desain antarmuka dapat diedit melalui Design View NetBeans.
- Database yang disertakan menggunakan data dummy untuk keperluan pengujian.
- Konfigurasi koneksi database dapat disesuaikan dengan lingkungan pengguna.

---

**Dikembangkan oleh Fajar Dwi Saputra.**