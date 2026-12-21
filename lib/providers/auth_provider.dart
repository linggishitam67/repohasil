import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/akun.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  static const String _kunciToken = 'zerokan_token';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final Logger _logger = Logger();

  User? _user;
  Akun? _akun;
  bool _menunggu = true;
  bool _loading = false;
  bool _memulihkan = false;
  bool _modeDeveloper = false;
  Future<void>? _googleSignInInitialization;
  String? _pesanError;

  User? get user => _user;
  Akun? get akun => _akun;
  String? get token => _akun?.token;
  bool get menunggu => _menunggu;
  bool get loading => _loading;
  bool get memulihkan => _memulihkan;
  bool get modeDeveloper => _modeDeveloper;
  bool get punyaStudio => _akun?.punyaStudio ?? false;
  String? get pesanError => _pesanError;

  AuthProvider() {
    _auth.authStateChanges().listen((User? userBaru) {
      _user = userBaru;
      _menunggu = false;
      if (userBaru == null) {
        _akun = null;
        _modeDeveloper = false;
      } else if (_akun == null && !_loading) {
        pulihkanSesi();
      }
      notifyListeners();
    });
  }

  Future<void> _ensureGoogleSignInInitialized() {
    return _googleSignInInitialization ??= _googleSignIn.initialize();
  }

  Future<void> signInWithGoogle() async {
    _loading = true;
    _pesanError = null;
    notifyListeners();

    try {
      await _ensureGoogleSignInInitialized();
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      final String? idToken = googleUser.authentication.idToken;

      if (idToken == null) {
        _pesanError = 'ID Token tidak ditemukan.';
        return;
      }

      final hasil = await ApiService.loginGoogle(idToken);
      if (!hasil.berhasil) {
        await _googleSignIn.signOut();
        _pesanError = hasil.gagalTerhubung
            ? 'Gagal menghubungi server. Periksa koneksi dan IP.'
            : hasil.pesan;
        return;
      }

      final token = hasil.data['token'].toString();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kunciToken, token);
      _akun = Akun.fromJson(hasil.data['akun'] as Map<String, dynamic>, token);

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: idToken,
      );
      await _auth.signInWithCredential(credential);
    } catch (e) {
      _logger.e('Kesalahan login: $e');
      _akun = null;
      _pesanError = 'Login dibatalkan atau gagal.';
      try {
        await _googleSignIn.signOut();
      } catch (signOutError) {
        _logger.w('Gagal membersihkan sesi Google: $signOutError');
      }
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> pulihkanSesi() async {
    if (_memulihkan) return;
    _memulihkan = true;
    _pesanError = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_kunciToken);

      if (token == null) {
        _pesanError = 'Sesi berakhir, silakan masuk lagi.';
        await _bersihkanSesi();
        return;
      }

      final hasil = await ApiService.ambilAkun(token);
      if (hasil.berhasil) {
        _akun = Akun.fromJson(hasil.data['akun'] as Map<String, dynamic>, token);
      } else if (hasil.gagalTerhubung) {
        _pesanError = 'Tidak dapat terhubung ke server. Periksa koneksi dan IP.';
      } else {
        _pesanError = 'Sesi berakhir, silakan masuk lagi.';
        await _bersihkanSesi();
      }
    } catch (e) {
      _logger.e('Kesalahan memulihkan sesi: $e');
      _pesanError = 'Gagal memuat akun.';
    } finally {
      _memulihkan = false;
      notifyListeners();
    }
  }

  Future<void> _bersihkanSesi() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kunciToken);
    _akun = null;
    _modeDeveloper = false;
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  Future<void> signOut() async {
    _pesanError = null;
    await _bersihkanSesi();
    notifyListeners();
  }

  void setModeDeveloper(bool nilai) {
    _modeDeveloper = nilai && punyaStudio;
    notifyListeners();
  }

  Future<HasilApi> simpanStudio({
    required String nama,
    required String deskripsi,
    String? pathLogo,
  }) async {
    final akun = _akun;
    if (akun == null) return const HasilApi(false, 'Belum login', {});

    final hasil = await ApiService.simpanStudio(
      token: akun.token,
      nama: nama,
      deskripsi: deskripsi,
      pathLogo: pathLogo,
    );
    if (hasil.berhasil) {
      _akun = Akun.fromJson(
        hasil.data['akun'] as Map<String, dynamic>,
        akun.token,
      );
      notifyListeners();
    }
    return hasil;
  }

  Future<HasilApi> kirimDonasi(int nominal) async {
    final akun = _akun;
    if (akun == null) return const HasilApi(false, 'Belum login', {});
    return ApiService.kirimDonasi(token: akun.token, nominal: nominal);
  }
}
