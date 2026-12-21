# ZeroKan: langkah Google Sign-In untuk serah-terima

## Status saat ini

APK debug berhasil dibangun dan dijalankan di emulator Android 17. Login Google masih memerlukan pembaruan konfigurasi OAuth Firebase. Log Android menunjukkan `UNREGISTERED_ON_API_CONSOLE`: package aplikasi dan SHA-1 sertifikat yang dipakai build belum terdaftar sebagai pasangan yang sama di Google/Firebase.

Menambah fingerprint di README saja tidak mengubah konfigurasi OAuth. Pemilik Firebase perlu mendaftarkannya di Firebase Console, lalu mengganti file konfigurasi lokal dengan hasil unduhan dari Console.

## File dan nilai yang dipakai

- Firebase project: `zerokan-63ddc`
- Android application ID: `com.meatyfolks.zerokan`
- File yang perlu diganti setelah konfigurasi Firebase diperbarui: `android/app/google-services.json`

Fingerprint debug pada komputer pengembang yang dipakai saat uji:

- SHA-1: `26:CD:45:F2:DD:69:50:3B:9C:74:53:99:16:43:36:F3:7A:1D:AE:C8`
- SHA-256: `E2:B2:F5:88:F8:93:D9:F3:A9:4E:46:17:38:91:01:50:00:D3:7F:AC:72:A7:9C:E0:18:55:6F:19:A0:ED:26:C2`

> Gunakan nilai di atas hanya jika build ditandatangani dengan debug keystore komputer pengembang ini. Saat client menjalankan repo dengan Android Studio di komputer lain, biasanya debug keystore-nya berbeda. Daftarkan fingerprint dari komputer client seperti langkah berikut. Jangan mengirim file keystore atau kata sandinya.

## Langkah pemilik Firebase

1. Jika client memakai debug keystore komputer sendiri, buka PowerShell di folder project dan jalankan:

   ```powershell
   cd android
   .\gradlew.bat signingReport
   ```

   Salin SHA-1 dan SHA-256 dari bagian variant `debug`. Jika nanti membuat release dengan key lain, ambil fingerprint release juga.

2. Buka Firebase Console dan pilih project `zerokan-63ddc`.
3. Buka **Project settings** → **Your apps** → pilih aplikasi Android dengan package `com.meatyfolks.zerokan`.
4. Pada **SHA certificate fingerprints**, tambahkan SHA-1 yang cocok dengan key penanda build. Tambahkan SHA-256 juga.
5. Di **Authentication** → **Sign-in method**, pastikan provider **Google** aktif.
6. Unduh `google-services.json` terbaru dari halaman aplikasi Android tersebut.
7. Di salinan repo lokal, ganti file `android/app/google-services.json` dengan hasil unduhan. Jangan mengedit nilai `certificate_hash` secara manual.

## Build dan uji setelah file diganti

Jalankan dari folder utama project:

```powershell
flutter clean
flutter pub get
flutter run
```

Pilih emulator dengan system image Google Play. Login Google baru bisa diuji setelah build baru memakai `google-services.json` yang sudah diperbarui. Jika masih gagal, simpan log Android tepat sebelum `Account reauth failed`; pesan seperti `UNREGISTERED_ON_API_CONSOLE` berarti package/SHA belum cocok di konfigurasi Google.

## Backend merupakan pengaturan terpisah

Google Sign-In harus berhasil terlebih dahulu agar aplikasi bisa mengirim ID token ke backend. URL backend saat ini ada di `lib/config/api_config.dart` dan bernilai `192.168.100.16`. Jika host backend client berbeda, sesuaikan alamat itu setelah login Google lolos. Untuk backend XAMPP di komputer yang sama dengan emulator gunakan `10.0.2.2`; untuk HP fisik gunakan IP LAN komputer host.
