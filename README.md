# 📍 Aplikasi Flutter: Akses Lokasi dengan GPS

Aplikasi Flutter sederhana namun interaktif yang menampilkan **lokasi perangkat secara real-time** menggunakan GPS.  
Aplikasi ini juga mengubah koordinat menjadi **alamat lengkap (kelurahan, kecamatan, dan kota)** menggunakan fitur *reverse geocoding*.

---

## 🧭 Deskripsi Singkat
Proyek ini dikembangkan untuk **Modul 12 — Akses Lokasi dengan GPS di Flutter**.  
Tujuan utamanya adalah mempelajari cara:
- Mengambil **koordinat latitude & longitude** perangkat.
- Mengonversi koordinat menjadi alamat menggunakan paket **geocoding**.
- Menangani **izin lokasi (permission)** di Android.
- Menampilkan data lokasi secara **real-time dan responsif** menggunakan `setState()`.

---

## 🎯 Tujuan Praktikum
- Memahami cara kerja GPS di Flutter dengan paket **geolocator**.  
- Menerapkan **reverse geocoding** untuk mengubah koordinat menjadi alamat.  
- Menangani status izin lokasi: *denied*, *deniedForever*, dan *granted*.  
- Membuat antarmuka yang menarik menggunakan **Scaffold**, **Card**, dan **ElevatedButton**.

---

## 🧩 Teknologi yang Digunakan
| Komponen | Deskripsi |
|-----------|------------|
| **Framework** | Flutter SDK (versi stabil terbaru) |
| **Editor** | Android Studio / Visual Studio Code |
| **Paket Flutter** | `geolocator: ^11.0.0`, `geocoding: ^3.0.0`, `google_fonts: ^6.1.0` |
| **Platform Uji** | Android dengan GPS aktif |

---
