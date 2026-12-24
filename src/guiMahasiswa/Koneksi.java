package guiMahasiswa;

// Nama : Fajar Dwi Saputra

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Koneksi {

    // Konfigurasi database MySQL
    // Sesuaikan dengan pengaturan MySQL di komputer masing-masing
    private static final String URL =
        "jdbc:mysql://localhost:3306/db_pendaftaran"
        + "?useSSL=false&serverTimezone=Asia/Jakarta";

    private static final String USER = "root";
    private static final String PASSWORD = "";

    // Membuat koneksi ke database
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
