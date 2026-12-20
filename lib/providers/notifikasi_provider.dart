import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/akun.dart';
import '../models/notifikasi.dart';
import '../services/api_service.dart';
import '../services/fcm_service.dart';
import '../utils/navigasi_notifikasi.dart';

class NotifikasiProvider extends ChangeNotifier {
  static const int _belumAdaRiwayat = 1 << 30;

  List<Notifikasi> _daftar = [];
  bool _loading = false;
  bool _error = false;
  int _terakhirDilihat = _belumAdaRiwayat;
  Akun? _akun;
  String? _tokenFcm;

  late final StreamSubscription<dynamic> _langgananForeground;
  late final StreamSubscription<Map<String, String>> _langgananDibuka;
  late final StreamSubscription<String> _langgananToken;

  List<Notifikasi> get daftar => _daftar;
  bool get loading => _loading;
  bool get error => _error;
  int get terakhirDilihat => _terakhirDilihat;
  int get belumDibaca =>
      _daftar.where((item) => item.id > _terakhirDilihat).length;

  NotifikasiProvider() {
    _langgananForeground = FcmService.pesanForeground.listen((pesan) {
      muat(diam: true);
    });
    _langgananDibuka = FcmService.notifikasiDibuka.listen((data) {
      bukaTujuanNotifikasi(data);
    });
    _langgananToken = FcmService.tokenBaru.listen((token) {
      _daftarkanTokenFcm(token);
    });
  }

  void sinkron(Akun? akun) {
    if (akun?.token == _akun?.token) return;

    final lama = _akun;
    _akun = akun;

    Future.microtask(() async {
      if (akun != null) {
        await _mulai(akun);
      } else if (lama != null) {
        await _berhenti(lama);
      }
    });
  }

  String _kunciDilihat(Akun akun) => 'zerokan_notif_dilihat_${akun.id}';

  Future<void> _mulai(Akun akun) async {
    final prefs = await SharedPreferences.getInstance();
    final tersimpan = prefs.getInt(_kunciDilihat(akun));
    _terakhirDilihat = tersimpan ?? _belumAdaRiwayat;

    await muat();

    if (tersimpan == null) {
      _terakhirDilihat = _daftar.isEmpty ? 0 : _daftar.first.id;
      await prefs.setInt(_kunciDilihat(akun), _terakhirDilihat);
      notifyListeners();
    }

    try {
      _tokenFcm = await FcmService.ambilToken();
      if (_tokenFcm != null) {
        await _daftarkanTokenFcm(_tokenFcm!);
      }
      await FcmService.berlangganan();
    } catch (e) {
      debugPrint('FCM belum siap di perangkat ini: $e');
    }

    final pesanAwal = FcmService.ambilPesanAwal();
    if (pesanAwal != null) {
      await Future.delayed(const Duration(milliseconds: 600));
      await bukaTujuanNotifikasi(pesanAwal);
    }
  }

  Future<void> _berhenti(Akun akun) async {
    final tokenFcm = _tokenFcm;
    if (tokenFcm != null) {
      await ApiService.hapusTokenFcm(token: akun.token, fcmToken: tokenFcm);
    }
    try {
      await FcmService.berhenti();
    } catch (e) {
      debugPrint('Gagal berhenti berlangganan topik: $e');
    }

    _tokenFcm = null;
    _daftar = [];
    _error = false;
    _terakhirDilihat = _belumAdaRiwayat;
    notifyListeners();
  }

  Future<void> _daftarkanTokenFcm(String tokenFcm) async {
    final akun = _akun;
    if (akun == null) return;
    _tokenFcm = tokenFcm;
    await ApiService.simpanTokenFcm(token: akun.token, fcmToken: tokenFcm);
  }

  Future<void> muat({bool diam = false}) async {
    final akun = _akun;
    if (akun == null) return;

    if (!diam) {
      _loading = true;
      _error = false;
      notifyListeners();
    }

    final hasil = await ApiService.ambilNotifikasi(token: akun.token);
    if (hasil.berhasil) {
      final data = hasil.data['notifikasi'] as List;
      _daftar = data
          .map((item) => Notifikasi.fromJson(item as Map<String, dynamic>))
          .toList();
      _error = false;
    } else if (!diam) {
      _error = true;
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> tandaiDibaca() async {
    final akun = _akun;
    if (akun == null || _daftar.isEmpty) return;

    final terbaru = _daftar.first.id;
    if (terbaru <= _terakhirDilihat) return;

    _terakhirDilihat = terbaru;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kunciDilihat(akun), terbaru);
    notifyListeners();
  }

  @override
  void dispose() {
    _langgananForeground.cancel();
    _langgananDibuka.cancel();
    _langgananToken.cancel();
    super.dispose();
  }
}
