package guiMahasiswa;

// Nama : Fajar Dwi Saputra

import java.sql.Connection;
import java.sql.SQLException;

public class UjiKoneksi {
    public static void main(String[] args) {
        try (Connection conn = Koneksi.getConnection()) {
            System.out.println("Koneksi ke MySQL berhasil!");
        } catch (SQLException e) {
            System.out.println("Koneksi gagal: " + e.getMessage());
        }
    }
}
