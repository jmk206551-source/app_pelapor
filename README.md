# LaporJalan

Prototype frontend Flutter untuk pelaporan kerusakan jalan dan berbagai permasalahan daerah serta layanan publik.

## Cakupan

- Infrastruktur dan jalan
- Lingkungan dan kebersihan
- Fasilitas umum
- Pelayanan publik
- Keamanan dan ketertiban
- Air dan utilitas
- Lainnya

## Fitur utama

- Login pengguna biasa dan warga terverifikasi
- Registrasi, lupa password, edit profil
- Form laporan dengan kategori utama, subkategori, urgensi, lokasi, foto, pratinjau, ganti, dan hapus
- Analisis bukti visual simulasi
- Daftar laporan dengan pencarian dan filter
- Detail, voting komunitas, ledger transparansi, dan peta dummy
- Verifikasi identitas simulasi
- Civic Trust Index simulasi
- Gambar ilustrasi lokal untuk setiap kelompok kategori

## Menjalankan

```bash
flutter pub get
flutter run
```

## Build Android

```bash
flutter build apk --debug
```

APK hasil build tersedia di `build/app/outputs/flutter-apk/app-debug.apk`.

Semua data dan interaksi menggunakan state lokal. Aplikasi tidak terhubung ke backend, Firebase, REST API, blockchain nyata, atau layanan AI nyata.

## Platform iOS

Runner iOS sudah ditambahkan ke project. Untuk menjalankan atau build iOS, gunakan macOS dengan Xcode:

```bash
flutter pub get
cd ios
pod install
cd ..
flutter run
flutter build ios --release
```

Build dan distribusi iOS memerlukan Apple Developer account serta penandatanganan dengan signing team di Xcode.

## Platform Linux

Aplikasi ini memiliki batasan pada platform Linux. Beberapa fitur mungkin tidak berfungsi dengan baik atau memerlukan penyesuaian lebih lanjut. Disarankan untuk menggunakan platform lain seperti Windows atau macOS untuk pengalaman terbaik.

## Membagikan aplikasi

Versi web dapat dibuka melalui Safari iPhone atau browser Android pada jaringan Wi-Fi yang sama:

```bash
cd build/web
python3 -m http.server 8080 --bind 0.0.0.0
```

Buka `http://192.168.1.13:8080` dari browser perangkat lain.

Untuk APK Android, bagikan `build/app/outputs/flutter-apk/app-debug.apk`. Untuk distribusi iOS permanen atau di luar jaringan lokal, gunakan Mac/Xcode dan TestFlight.
