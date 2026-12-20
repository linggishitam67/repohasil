Google Sign-In untuk ZeroKan (lanjutan dari zerokan_provider)

Yang berubah di kode:
- lib/providers/auth_provider.dart (baru): state login, memakai Provider
- lib/screens/login_game.dart (baru): layar login
- lib/main.dart: Firebase.initializeApp, AuthProvider ditambahkan ke MultiProvider, home berganti LoginGame atau DaftarGame sesuai status login
- lib/screens/daftar_game.dart: menu akun (nama, email, Keluar) di AppBar
- lib/screens/form_game.dart: nama developer terisi otomatis dari nama akun Google
- lib/config/api_config.dart: ditambah URL login
- api_zerokan/login.php (baru) dan tabel tb_users di db_zerokan.sql (baru)

Urutan kerja:
1. Pasang package: flutter pub add firebase_core firebase_auth google_sign_in provider http logger
2. Cek package name Android di android/app/build.gradle.kts (applicationId). Bila project dibuat dengan flutter create zerokan,
   isinya com.example.zerokan. Nama ini harus sama persis dengan yang didaftarkan di Firebase.
3. Ambil SHA-1: cd android lalu ./gradlew signingReport, salin nilai SHA1.
4. Firebase Console: buat project (misal ZeroKan Project), Add app Android dengan package name di atas, unduh google-services.json
   ke android/app/. Add fingerprint (tempel SHA-1). Authentication > Google > Enable, Project public name: ZeroKan, pilih support email, Save.
   Unduh ulang google-services.json dan timpa yang lama.
5. firebase login lalu dart pub global activate flutterfire_cli lalu flutterfire configure. Perintah ini membuat lib/firebase_options.dart
   yang diimpor oleh main.dart.
6. AndroidManifest.xml: izin INTERNET dan android:usesCleartextTraffic="true" pada tag application.
7. android/app/build.gradle.kts: plugin id("com.google.gms.google-services"), minSdk = 23, dan dependency Credential Manager:
   implementation("androidx.credentials:credentials:1.3.0")
   implementation("androidx.credentials:credentials-play-services-auth:1.3.0")
   implementation("com.google.android.libraries.identity.googleid:googleid:1.1.1")
   Jika plugin google-services tidak ditemukan, deklarasikan di android/settings.gradle.kts (blok plugins) dengan apply false.
8. Database: import ulang db_zerokan.sql, atau jalankan hanya perintah CREATE TABLE tb_users bila db_zerokan sudah ada.
9. Salin folder api_zerokan (termasuk login.php) ke htdocs. Ubah ip di lib/config/api_config.dart
   (emulator: 10.0.2.2, HP fisik: IPv4 laptop). Emulator harus image Google Play (API 33 atau 34).
10. Uji: buka http://IP/api_zerokan/login.php di browser, harus muncul {"status":"error","message":"Token kosong!"}.
    Lalu flutter run, login, cek tabel tb_users terisi.

Catatan alur: ID Token dikirim ke login.php lebih dulu. Jika server menolak atau tidak terjangkau, login dibatalkan dan pesan
kesalahan tampil di layar login. Jika server menerima, baru sesi Firebase dibuat.
