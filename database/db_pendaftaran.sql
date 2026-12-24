CREATE DATABASE IF NOT EXISTS db_pendaftaran;
USE db_pendaftaran;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS pendaftaran;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE pendaftaran (
    id INT(11) NOT NULL AUTO_INCREMENT,
    posisi VARCHAR(50) NOT NULL,
    nim VARCHAR(20) NOT NULL,
    nama VARCHAR(100) NOT NULL,
    program_studi VARCHAR(100) NOT NULL,
    nilai_tulis DECIMAL(5,2) NOT NULL,
    nilai_coding DECIMAL(5,2) NOT NULL,
    nilai_wawancara DECIMAL(5,2) NOT NULL,
    nilai_khusus DECIMAL(5,2) NOT NULL,
    nilai_akhir DECIMAL(5,2) NOT NULL,
    keterangan VARCHAR(20) NOT NULL,
    tanggal_daftar TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY nim (nim)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO pendaftaran
(posisi, nim, nama, program_studi, nilai_tulis, nilai_coding, nilai_wawancara, nilai_khusus, nilai_akhir, keterangan)
VALUES
('Asisten Laboratorium','25000000001','Peserta 01','Kimia',99,84,90,90,90.75,'Lulus'),
('Asisten Laboratorium','25000000002','Peserta 02','Sistem Informasi',90,82,80,88,85,'Lulus'),
('Asisten Laboratorium','25000000003','Peserta 03','Sistem Informasi',90,89,77,90,86.50,'Lulus'),
('Asisten Laboratorium','25000000004','Peserta 04','Sistem Informasi',72,80,78,75,76.25,'Lulus'),
('Asisten Laboratorium','25000000005','Peserta 05','Kimia',99,87,82,88,89,'Lulus'),
('Asisten Laboratorium','25000000006','Peserta 06','Biologi',79,75,83,99,84,'Lulus'),
('Admin Laboratorium','25000000007','Peserta 07','Sistem Informasi',90,86,88,84,87,'Lulus'),
('Asisten Laboratorium','25000000008','Peserta 08','Kimia',93,90,80,89,88,'Lulus'),
('Asisten Laboratorium','25000000009','Peserta 09','Biologi',76,81,79,82,79.50,'Lulus'),
('Admin Laboratorium','25000000010','Peserta 10','Sistem Informasi',68,74,72,70,71,'Tidak Lulus'),
('Admin Laboratorium','25000000011','Peserta 11','Sistem Informasi',87,89,85,91,88,'Lulus'),
('Asisten Laboratorium','25000000012','Peserta 12','Sistem Informasi',44,78,80,84,71.50,'Tidak Lulus'),
('Asisten Laboratorium','25000000013','Peserta 13','Sistem Informasi',90,92,88,86,89,'Lulus'),
('Asisten Laboratorium','25000000014','Peserta 14','Kimia',84,86,89,87,86.50,'Lulus'),
('Asisten Laboratorium','25000000015','Peserta 15','Biologi',77,79,81,78,78.75,'Lulus'),
('Asisten Laboratorium','25000000016','Peserta 16','Sistem Informasi',88,85,83,90,86.50,'Lulus'),
('Admin Laboratorium','25000000017','Peserta 17','Kimia',92,88,91,94,91.25,'Lulus'),
('Asisten Laboratorium','25000000018','Peserta 18','Biologi',80,82,84,78,81,'Lulus'),
('Asisten Laboratorium','25000000019','Peserta 19','Sistem Informasi',75,77,80,76,77,'Lulus'),
('Asisten Laboratorium','25000000020','Peserta 20','Kimia',89,91,87,90,89.25,'Lulus'),
('Asisten Laboratorium','25000000021','Peserta 21','Biologi',73,70,78,75,74,'Tidak Lulus'),
('Asisten Laboratorium','25000000022','Peserta 22','Sistem Informasi',81,85,79,83,82,'Lulus'),
('Asisten Laboratorium','25000000023','Peserta 23','Kimia',86,82,88,84,85,'Lulus'),
('Asisten Laboratorium','25000000024','Peserta 24','Biologi',79,83,85,80,81.75,'Lulus'),
('Admin Laboratorium','25000000025','Peserta 25','Sistem Informasi',98,99,90,95,95.50,'Lulus'),
('Asisten Laboratorium','25000000026','Peserta 26','Kimia',91,94,90,92,91.75,'Lulus'),
('Asisten Laboratorium','25000000027','Peserta 27','Biologi',84,80,82,86,83,'Lulus'),
('Asisten Laboratorium','25000000028','Peserta 28','Sistem Informasi',70,76,74,72,73,'Tidak Lulus'),
('Asisten Laboratorium','25000000029','Peserta 29','Kimia',88,90,86,84,87,'Lulus'),
('Asisten Laboratorium','25000000030','Peserta 30','Biologi',82,84,80,86,83,'Lulus'),
('Asisten Laboratorium','25000000031','Peserta 31','Sistem Informasi',76,78,74,80,77,'Lulus');
