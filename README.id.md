<div align="right">

[English](README.md) · **Bahasa Indonesia**

</div>

# Melodify: aplikasi streaming dan penemuan musik

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](#tech-stack)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](#tech-stack)
[![GetX](https://img.shields.io/badge/GetX-8A2BE2?style=flat-square)](#tech-stack)

Melodify adalah antarmuka aplikasi musik besar dengan lebih dari empat puluh halaman. Isinya tangga lagu dan rekomendasi mingguan, stasiun suasana hati, album dan artis, pemutar dengan equalizer dan mode berkendara, statistik Wrapped tahunan, aktivitas teman, podcast, dan pusat premium.

**Bentuk produk:** aplikasi seluler Android dan iOS. Audio diputar lewat just_audio, sedangkan katalog dan statistik memakai data contoh.

## Daftar isi

- [Latar belakang](#latar-belakang)
- [Fitur](#fitur)
- [Arsitektur](#arsitektur)
- [Tech stack](#tech-stack)
- [Pengujian](#pengujian)
- [Status](#status)
- [Memulai](#memulai)
- [Penulis](#penulis)

## Latar belakang

Banyak pemutar musik berhenti di daftar lagu. Proyek ini menjelajah bentuk produk streaming yang lengkap, dengan penemuan, analitik pribadi, dan fitur sosial, lalu menatanya dengan controller GetX dan get_it.

## Fitur

**Penemuan**
- Tangga lagu, Discovery Weekly, dan rilis baru.
- Stasiun suasana hati seperti fokus, olahraga, tidur, dan pesta.

**Koleksi dan pemutar**
- Album, artis, semua lagu, dan unduhan.
- Pemutar dengan equalizer, Behind the Song, dan mode berkendara.

**Statistik dan sosial**
- Melodify Wrapped, artis teratas, dan riwayat dengar.
- Aktivitas teman, profil teman, dan playlist bersama.

**Tambahan**
- Podcast, paket premium, dan toko tema.

## Arsitektur

```mermaid
flowchart LR
    U["Pengguna"] --> S["Halaman Flutter"]
    S --> C["Controller GetX<br/>layanan get_it"]
    C --> A["Layanan audio<br/>just_audio, audio_service"]
    C --> D["Katalog dan statistik contoh"]
```

## Tech stack

| Lapisan | Teknologi |
| --- | --- |
| Bahasa dan framework | Flutter, Dart (SDK `^3.8.0`) |
| Manajemen state | GetX |
| Dependency injection | get_it |
| Antarmuka | cached_network_image |
| Media | audio_service, just_audio |

## Pengujian

Belum ada tes proyek. Satu-satunya tes adalah tes counter bawaan `flutter create`, dan tidak sesuai dengan aplikasi ini.

## Status

Studi UI dan produk untuk portofolio. Katalog, statistik, dan data sosial adalah contoh; belum ada back end streaming atau akun.

## Memulai

### Prasyarat

- Flutter 3.32 atau rilis 3.x yang lebih baru (Dart SDK `^3.8.0`)

### Menjalankan

```bash
git clone https://github.com/Rizky28eka/melodify.git
cd melodify
flutter pub get
flutter run
```

## Penulis

**Rizky Eka Haryadi**  
[GitHub](https://github.com/Rizky28eka) · [LinkedIn](https://www.linkedin.com/in/rizky28eka/) · [Portfolio](https://heyeka.io)
