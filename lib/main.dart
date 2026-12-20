import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/game_provider.dart';
import 'providers/library_provider.dart';
import 'providers/notifikasi_provider.dart';
import 'screens/login_game.dart';
import 'screens/memuat_akun.dart';
import 'screens/shell_developer.dart';
import 'screens/shell_pelanggan.dart';
import 'services/fcm_service.dart';
import 'theme/tema_zerokan.dart';
import 'utils/helper.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  try {
    await FcmService.inisialisasi();
  } catch (e) {
    debugPrint('FCM tidak dapat diinisialisasi: $e');
  }
  runApp(const Main());
}

class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(
          create: (context) => GameProvider()..ambilData(),
        ),
        ChangeNotifierProvider(create: (context) => LibraryProvider()),
        ChangeNotifierProxyProvider<AuthProvider, NotifikasiProvider>(
          lazy: false,
          create: (context) => NotifikasiProvider(),
          update: (context, auth, notifikasi) {
            notifikasi!.sinkron(auth.akun);
            return notifikasi;
          },
        ),
      ],
      child: MaterialApp(
        title: 'ZeroKan',
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey,
        scaffoldMessengerKey: scaffoldMessengerKey,
        theme: buatTema(),
        home: Consumer<AuthProvider>(
          builder: (context, auth, child) {
            if (auth.menunggu) return const MemuatAkun();
            if (auth.user == null) return const LoginGame();
            if (auth.akun == null) return const MemuatAkun();
            if (auth.modeDeveloper && auth.punyaStudio) {
              return const ShellDeveloper();
            }
            return const ShellPelanggan();
          },
        ),
      ),
    );
  }
}
