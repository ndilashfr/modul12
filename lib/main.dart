import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Kode dari
    return MaterialApp(
      title: 'Lokasi Saya',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
      ),
      home: const LocationScreen(),
    );
  }
}

// Catatan: Nama class di PDF  adalah 'GeolocationScreen',
// namun di MyApp  memanggil 'LocationScreen'.
// Kode ini menggunakan 'LocationScreen' agar konsisten dan fungsional.
class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  // Variabel state dari
  String? kecamatan;
  String? kota;
  bool isLoading = false;
  String? errorMessage;

  /// Fungsi untuk mengambil lokasi, berdasarkan [cite: 39] [cite_start]dan.
  ///
  /// Catatan: Terdapat perbaikan logika dan typo dari kode di PDF.
  /// 1. Variabel (isLoading, errorMessage) disesuaikan (tanpa underscore).
  /// 2. Logika pengecekan serviceEnabled dibalik (!serviceEnabled).
  /// 3. Pengecekan permission '==' diperbaiki.
  Future<void> _getLocation() async {
    // 1. Set status loading dan reset data [cite: 42, 43]
    setState(() {
      isLoading = true;
      errorMessage = null;
      kecamatan = null;
      kota = null;
    });

    try {
      // 2. Cek apakah layanan lokasi (GPS) aktif [cite: 44]
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // (Perbaikan logika dari )
        throw Exception('Layanan lokasi tidak aktif. Mohon aktifkan GPS.');
      }

      // 3. Periksa izin akses lokasi [cite: 46]
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        // (Perbaikan sintaks dari )
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          // (Perbaikan sintaks dari )
          throw Exception('Izin lokasi ditolak oleh pengguna.');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // [cite: 47]
        throw Exception(
          'Izin lokasi ditolak permanen. Anda harus mengubahnya di pengaturan aplikasi.',
        );
      }

      // 4. Ambil posisi perangkat saat ini [cite: 48]
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // 5. Lakukan reverse geocoding [cite: 49]
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        setState(() {
          kecamatan = place.subLocality; // [cite: 50]
          kota = place.subAdministrativeArea; // [cite: 50]
        });
      } else {
        throw Exception('Tidak dapat menemukan informasi alamat.');
      }
    } catch (e) {
      // 6. Tangani error [cite: 51]
      setState(() {
        errorMessage = e.toString().replaceAll("Exception: ", "");
      });
    } finally {
      // 7. Hentikan status loading [cite: 52]
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Kode UI dari
    //
    // Catatan: Struktur kode di PDF  salah menempatkan
    // SizedBox(height: 40) dan ElevatedButton di dalam
    // kondisi ternary. Kode ini memperbaikinya agar sesuai
    // dengan deskripsi  dan screenshot.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lokasi Saya', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1A237E),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 32.0,
                  horizontal: 10.0,
                ),
                // Logika untuk menampilkan konten [cite: 64]
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      ) // [cite: 65]
                    : (errorMessage != null)
                    ? Text(
                        errorMessage!, // [cite: 66]
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red),
                      )
                    : (kecamatan == null && kota == null)
                    ? const Text(
                        // [cite: 67]
                        'Tekan tombol untuk menampilkan lokasi.',
                        textAlign: TextAlign.center,
                      )
                    : Column(
                        // [cite: 68]
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Kelurahan/Kecamatan: $kecamatan',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Kota: $kota',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            // Tombol diletakkan di luar Card, sesuai deskripsi
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: isLoading ? null : _getLocation, // [cite: 61, 70]
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A237E),
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                elevation: 5.0,
              ),
              child: const Text(
                'TAMPILKAN LOKASI SAAT INI',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
