# Sistem Seleksi Staf Laboratorium

Aplikasi desktop berbasis Java Swing untuk membantu proses pengelolaan dan seleksi calon Asisten Laboratorium dan Admin Laboratorium. Aplikasi menggunakan MySQL sebagai database untuk menyimpan data pendaftar, mengelola penilaian, serta menampilkan hasil seleksi.

## Preview Aplikasi

### Dashboard

![Dashboard 1](assets/img/dashboard1.png)

![Dashboard 2](assets/img/dashboard2.png)

### Data Pendaftar

![Data Pendaftar](assets/img/data-pendaftar.png)

### Tambah dan Edit Data

![Tambah Data](assets/img/tambah.png)

![Edit Data](assets/img/edit.png)

### Detail Pendaftar

![Detail Pendaftar](assets/img/detail.png)

### Menu Klik Kanan

![Menu Klik Kanan](assets/img/menu-klik-kanan.png)

### Pencarian dan Filter

**Pencarian Nama, NIM, dan Program Studi**

![Cari Nama NIM Prodi](assets/img/cari%20nama-nim-prodi.png)

**Filter Posisi**

![Cari Posisi](assets/img/cari%20posisi.png)

**Filter Kelulusan**

![Cari Kelulusan](assets/img/cari%20kelulusan.png)

### Ekspor PDF

![Download PDF](assets/img/download-pdf.png)

## Identitas Pengembang

- **Nama:** Fajar Dwi Saputra
- **Project:** Sistem Seleksi Staf Laboratorium
- **Platform:** Desktop Application

## Fitur Aplikasi

- **Dashboard:** Statistik pendaftar, kelulusan, rata-rata nilai, grafik, dan diagram.
- **Data Pendaftar:** Menampilkan seluruh data calon staf laboratorium.
- **Tambah Data:** Menambahkan pendaftar baru.
- **Edit Data:** Mengubah informasi dan nilai pendaftar.
- **Hapus Data:** Menghapus data pendaftar.
- **Pencarian dan Filter:** Pencarian berdasarkan nama, NIM, program studi, posisi, dan status kelulusan.
- **Detail Pendaftar:** Menampilkan informasi lengkap pendaftar.
- **Perhitungan Nilai:** Menghitung nilai akhir berdasarkan komponen penilaian.
- **Status Seleksi:** Menampilkan hasil Lulus atau Tidak Lulus.
- **Ranking:** Menampilkan peringkat berdasarkan nilai akhir.
- **Ekspor PDF:** Menghasilkan dokumen detail pendaftar dalam format PDF.

## Teknologi yang Digunakan

| Teknologi | Keterangan |
|---|---|
| Java JDK 21 | Bahasa pemrograman |
| NetBeans IDE 22 | IDE pengembangan |
| Java Swing | Antarmuka desktop |
| MySQL | Database |
| Apache Ant | Build project |
| MySQL Connector/J | Koneksi database |
| OpenPDF | Pembuatan dokumen PDF |
| AbsoluteLayout | Library pendukung GUI |

## Struktur Project

```text
GUI_Mahasiswa_mysql/
│
├── assets/
│   └── img/
│       ├── dashboard1.png
│       ├── dashboard2.png
│       ├── data-pendaftar.png
│       ├── tambah.png
│       ├── edit.png
│       ├── detail.png
│       ├── menu-klik-kanan.png
│       ├── cari nama-nim-prodi.png
│       ├── cari posisi.png
│       ├── cari kelulusan.png
│       └── download-pdf.png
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
├── .gitignore
├── build.xml
├── manifest.mf
└── README.md
```

File `.form` digunakan oleh NetBeans GUI Builder untuk mengelola desain antarmuka melalui Design View.

## Persyaratan Sistem

1. JDK 21.
2. NetBeans IDE 22.
3. MySQL atau MariaDB.
4. XAMPP (opsional, untuk menjalankan MySQL).
5. Library pendukung yang tersedia di folder `lib`.

## Cara Instalasi dan Menjalankan

### 1. Clone Repository

```bash
git clone https://github.com/Qzekky-web/sistem-seleksi-staf-laboratorium.git
```

### 2. Import Database

1. Jalankan MySQL melalui XAMPP.
2. Buka phpMyAdmin.
3. Pilih menu Import.
4. Pilih file `database/db_pendaftaran.sql`.
5. Jalankan proses import.

Database `db_pendaftaran` akan dibuat secara otomatis jika belum tersedia.

**Catatan:** Script SQL menghapus dan membuat ulang tabel `pendaftaran`. Gunakan database pengujian atau cadangkan data lama sebelum melakukan import.

Database yang disertakan menggunakan data dummy anonim untuk keperluan pengujian.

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

- **Nama database:** `db_pendaftaran`
- **Nama tabel utama:** `pendaftaran`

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
- Database yang disertakan menggunakan data dummy anonim.
- Konfigurasi koneksi database dapat disesuaikan dengan lingkungan pengguna.

---

**Dikembangkan oleh Fajar Dwi Saputra.**