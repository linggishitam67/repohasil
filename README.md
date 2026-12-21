# ZeroKan

ZeroKan adalah aplikasi Flutter untuk menemukan, mengoleksi, dan mengunduh game indie. Developer dapat membuat studio dan mengirim game untuk ditampilkan di aplikasi. Login memakai Google; data game, akun, dan notifikasi terhubung ke layanan Firebase serta API PHP.

## Persiapan dan versi

Versi berikut sesuai konfigurasi repo dan hasil uji terakhir:

| Komponen | Kebutuhan proyek |
| --- | --- |
| Flutter | 3.47.0 atau lebih baru; diuji dengan 3.50.3 |
| Dart | 3.14.0 atau lebih baru; diuji dengan 3.14.3 |
| Android SDK | Platform/compile SDK 37 |
| Android Gradle Plugin | 9.1.1 |
| Gradle Wrapper | 9.3.1 |
| Android Studio/JDK | Android Studio dengan JDK bawaan yang terdeteksi oleh Flutter |
| Emulator | System image Android dengan Google Play untuk uji login Google |

Project ini menggunakan `pubspec.lock`; jalankan `flutter pub get` untuk memasang versi dependency yang dikunci. Jangan jalankan `flutter pub upgrade` saat setup biasa.

## Jalankan aplikasi

Clone repo dan pasang dependency:

```powershell
git clone https://github.com/linggishitam67/repohasil.git
cd repohasil
flutter doctor
flutter pub get
flutter run
```

Untuk membuat APK:

```powershell
flutter build apk --release
```

Untuk menjalankan tes yang tersedia:

```powershell
flutter test --no-pub
```

## Setup Google Sign-In

Project sudah memiliki konfigurasi untuk Firebase project `zerokan-63ddc` dan package Android `com.meatyfolks.zerokan`. Login Google perlu SHA-1 dari signing key yang dipakai build terdaftar di Firebase.

1. Ambil fingerprint debug di komputer yang menjalankan aplikasi. Dari PowerShell di folder repo:

   ```powershell
   cd android
   .\gradlew.bat signingReport
   ```

   Salin SHA-1 dari bagian variant `debug`. Setiap komputer bisa memiliki debug keystore berbeda. Untuk build release, daftarkan fingerprint release yang dipakai juga.

2. Di Firebase Console, buka project `zerokan-63ddc` → **Project settings** → **Your apps** → aplikasi Android `com.meatyfolks.zerokan`.
3. Tambahkan SHA-1 pada **SHA certificate fingerprints**. SHA-256 juga boleh ditambahkan.
4. Pastikan provider Google aktif di **Authentication** → **Sign-in method**.
5. Unduh `google-services.json` terbaru dari halaman aplikasi Android, lalu ganti file `android/app/google-services.json` di repo lokal. Jangan mengedit `certificate_hash` secara manual.
6. Kembali ke folder utama repo, lalu bangun ulang:

   ```powershell
   cd ..
   flutter clean
   flutter pub get
   flutter run
   ```

Login Google belum berhasil dengan konfigurasi Firebase yang ada saat ini. Log terakhir menyebut `UNREGISTERED_ON_API_CONSOLE`; fingerprint signing key belum terdaftar untuk aplikasi Android tersebut. Langkah di atas perlu dilakukan sebelum login dapat diuji kembali.

## Backend dan database

Repo ini menyertakan skema database `db_zerokan.sql`, tetapi source API PHP tidak ada di repo. Siapkan source backend secara terpisah di folder `api_zerokan` dalam `htdocs`, jalankan Apache dan MySQL/MariaDB, lalu import `db_zerokan.sql` ke database yang dipakai backend.

Alamat API Flutter diatur di `lib/config/api_config.dart`. Nilai saat ini `192.168.100.16` adalah alamat dari setup sebelumnya. Sesuaikan dengan komputer yang menjalankan XAMPP:

- Emulator Android yang memakai XAMPP di komputer yang sama: `10.0.2.2`.
- HP fisik: alamat IPv4 LAN komputer host.

Uji koneksi backend setelah login Google berhasil. Perubahan alamat API dan konfigurasi Google Sign-In adalah dua pengaturan yang terpisah.

## Update repo

Untuk mengambil perubahan terbaru:

```powershell
git pull
flutter pub get
flutter run
```

Jika update mengganti konfigurasi Android/Firebase, jalankan `flutter clean` sebelum `flutter pub get` dan `flutter run`.
