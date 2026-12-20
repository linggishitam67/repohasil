import 'dart:async';
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FcmService {
  static const String idChannel = 'high_importance_channel';
  static const String topikGameBaru = 'game_baru';

  static final FlutterLocalNotificationsPlugin _lokal =
      FlutterLocalNotificationsPlugin();
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static final StreamController<RemoteMessage> _foreground =
      StreamController<RemoteMessage>.broadcast();
  static final StreamController<Map<String, String>> _dibuka =
      StreamController<Map<String, String>>.broadcast();
  static final StreamController<String> _tokenBaru =
      StreamController<String>.broadcast();

  static Map<String, String>? _pesanAwal;
  static bool _siap = false;

  static Stream<RemoteMessage> get pesanForeground => _foreground.stream;
  static Stream<Map<String, String>> get notifikasiDibuka => _dibuka.stream;
  static Stream<String> get tokenBaru => _tokenBaru.stream;

  static Future<void> inisialisasi() async {
    if (_siap) return;
    _siap = true;

    await _mintaIzin();
    await _siapkanChannel();
    await _inisialisasiLokal();
    _dengarkan();

    final awal = await _messaging.getInitialMessage();
    if (awal != null) _pesanAwal = _petakan(awal.data);
  }

  static Future<void> _mintaIzin() async {
    final pengaturan = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('Status izin: ${pengaturan.authorizationStatus}');
  }

  static Future<void> _siapkanChannel() async {
    const channel = AndroidNotificationChannel(
      idChannel,
      'Notifikasi Penting',
      description: 'Channel untuk notifikasi ZeroKan',
      importance: Importance.max,
    );

    await _lokal
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  static Future<void> _inisialisasiLokal() async {
    const pengaturan = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );

    await _lokal.initialize(
      settings: pengaturan,
      onDidReceiveNotificationResponse: (respon) {
        final payload = respon.payload;
        if (payload == null || payload.isEmpty) return;
        try {
          final data = jsonDecode(payload) as Map<String, dynamic>;
          _dibuka.add(_petakan(data));
        } catch (e) {
          debugPrint('Payload notifikasi tidak valid: $e');
        }
      },
    );
  }

  static void _dengarkan() {
    FirebaseMessaging.onMessage.listen((RemoteMessage pesan) {
      _foreground.add(pesan);

      final notifikasi = pesan.notification;
      if (notifikasi != null) {
        tampilkanLokal(
          judul: notifikasi.title ?? 'Notifikasi',
          isi: notifikasi.body ?? '',
          payload: jsonEncode(pesan.data),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage pesan) {
      _dibuka.add(_petakan(pesan.data));
    });

    _messaging.onTokenRefresh.listen((token) {
      _tokenBaru.add(token);
    });
  }

  static Future<void> tampilkanLokal({
    required String judul,
    required String isi,
    String? payload,
  }) async {
    const detail = AndroidNotificationDetails(
      idChannel,
      'Notifikasi Penting',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );

    final id = (DateTime.now().millisecondsSinceEpoch ~/ 1000) % 2000000000;
    await _lokal.show(
      id: id,
      title: judul,
      body: isi,
      notificationDetails: const NotificationDetails(android: detail),
      payload: payload,
    );
  }

  static Future<String?> ambilToken() async {
    final token = await _messaging.getToken();
    debugPrint('FCM Token: $token');
    return token;
  }

  static Future<void> berlangganan() {
    return _messaging.subscribeToTopic(topikGameBaru);
  }

  static Future<void> berhenti() {
    return _messaging.unsubscribeFromTopic(topikGameBaru);
  }

  static Map<String, String>? ambilPesanAwal() {
    final pesan = _pesanAwal;
    _pesanAwal = null;
    return pesan;
  }

  static Map<String, String> _petakan(Map<String, dynamic> data) {
    return data.map((kunci, nilai) => MapEntry(kunci, nilai.toString()));
  }
}
