class ApiConfig {
  static const String ip = '192.168.100.16';
  static const String baseUrl = 'http://$ip/api_zerokan';

  static Uri get login => Uri.parse('$baseUrl/login.php');
  static Uri get me => Uri.parse('$baseUrl/me.php');
  static Uri get studioSimpan => Uri.parse('$baseUrl/studio_simpan.php');
  static Uri get read => Uri.parse('$baseUrl/read.php');
  static Uri get create => Uri.parse('$baseUrl/create.php');
  static Uri get edit => Uri.parse('$baseUrl/edit.php');
  static Uri get delete => Uri.parse('$baseUrl/delete.php');
  static Uri get donasi => Uri.parse('$baseUrl/donasi.php');
  static Uri get unduh => Uri.parse('$baseUrl/unduh.php');
  static Uri get fcmToken => Uri.parse('$baseUrl/fcm_token.php');
  static Uri get fcmTokenHapus => Uri.parse('$baseUrl/fcm_token_hapus.php');
  static Uri get notifikasi => Uri.parse('$baseUrl/notifikasi.php');

  static String urlGambar(String path) => '$baseUrl/$path';
}
