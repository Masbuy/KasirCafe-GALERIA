abstract final class ApiEndpoints {
  // Ganti sesuai host/IP backend Laravel di Laragon:
  // - Android Emulator: http://10.0.2.2:8000/api
  // - HP fisik / LAN: http://<IP-PC-LARAGON>:8000/api
  // - Windows / Chrome: http://127.0.0.1:8000/api
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  static const String kategori = '$baseUrl/kategori';
  static const String produk = '$baseUrl/produk';
  static const String penggunaAktif = '$baseUrl/pengguna/aktif';
  static const String transaksi = '$baseUrl/transaksi';
}
