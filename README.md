# Pengingat Odalan Pura

Aplikasi mobile Android berbasis Flutter untuk mencatat daftar pura dan menghitung jadwal odalan berikutnya secara otomatis berdasarkan siklus **210 hari** (satu siklus Pawukon).

## Identitas Mahasiswa

| Atribut | Detail |
| :--- | :--- |
| **Nama** | I Putu Gede Cristian Redita |
| **NIM** | 2401020037 |
| **Kelas** | TI PAGI2 (Kelas B) |
| **Mata Kuliah** | Pemrograman Mobile (IF23P1903) |
| **Dosen Pengampu** | Ida Bagus Kresna Sudiatmika, S.Kom., M.T. |

---

## Deskripsi & Aturan Bisnis

Odalan pura di Bali berulang setiap **210 hari** (satu siklus Pawukon), sehingga tanggalnya berpindah-pindah pada kalender Masehi setiap tahun. Aplikasi ini membantu umat dan pemangku mengingat jadwal odalan tanpa menghitung manual.

**Aturan Bisnis (`siklusHari = 210`):**
1. **Odalan berikutnya** dihitung dengan rumus `tanggalAcuan + k * 210 hari`, dengan `k` bilangan bulat terkecil (`k >= 0`) sehingga hasilnya sama dengan hari ini atau sesudahnya.
2. Jika odalan jatuh tepat **hari ini**, status ditampilkan sebagai **"Hari Ini"** (`sisaHari = 0`).
3. Tanggal acuan boleh berada di **masa lalu maupun masa depan**. Jika di masa depan (`acuan >= hariIni`), odalan berikutnya adalah tanggal acuan itu sendiri (`k = 0`).
4. Seluruh perbandingan tanggal dinormalisasi ke `DateTime.utc(y, m, d)` agar tidak terpengaruh jam maupun zona waktu.

---

## Fitur Utama

- **F1 (Data Pura)**: Menyimpan nama pura, lokasi, dan tanggal odalan terakhir yang diketahui (tanggal acuan) secara persisten di SQLite lokal.
- **F2 (Pengurutan Otomatis)**: Daftar pura diurutkan menaik dari odalan terdekat; status **"Hari Ini"** selalu berada paling atas.
- **F3 (Detail Pura & Hitung Mundur)**: Menampilkan hitung mundur hari menuju odalan berikutnya, tanggal odalan berikutnya, tanggal acuan terakhir, dan siklus pengulangan.
- **F4 (Kalender Bulanan)**: Menandai seluruh tanggal odalan pada bulan yang tampil (termasuk pengulangan setiap 210 hari) beserta daftar pura yang odalan pada tanggal terpilih.
- **F5 (Pencarian Real-time)**: Filter daftar pura berdasarkan nama secara langsung saat mengetik (tidak peka huruf besar/kecil).
- **F6 (CRUD Lengkap & Validasi)**: Tambah, lihat, ubah, dan hapus pura (dengan dialog konfirmasi), validasi form berbahasa Indonesia, serta pratinjau jadwal langsung saat memilih tanggal acuan.
- **Tampilan State Lengkap**: Menangani kondisi memuat (*loading*), data kosong (*empty*), hasil pencarian kosong, dan galat (*error* dengan tombol "Coba Lagi").

---

## Tech Stack & Arsitektur Folder

- **Framework**: Flutter (Material 3) & Dart 3
- **State Management**: `provider` (`ChangeNotifier`)
- **Navigasi**: `go_router` (`ShellRoute` dengan floating bottom navigation bar)
- **Database Lokal**: `sqflite` + `path` (`odalan_pura.db`)
- **Kalender & Lokalisasi**: `table_calendar`, `intl` (`id_ID`)
- **Tipografi**: `google_fonts` (`Alata`, `Instrument Sans`, `Red Hat Mono`)

```text
lib/
├── main.dart                     # Entry point, MultiProvider, init intl id_ID
├── app.dart                      # MaterialApp.router + AppTheme
├── router.dart                   # Konfigurasi go_router & floating nav shell
├── theme/
│   └── app_theme.dart            # AppColors, AppRadius, AppSpacing, AppTheme
├── models/
│   ├── pura.dart                 # Model Pura (fromMap, toMap, copyWith)
│   └── odalan_info.dart          # Hasil hitung (tanggalBerikutnya, sisaHari, isHariIni)
├── services/
│   ├── odalan_calculator.dart    # Aturan bisnis murni (Dart tanpa Flutter)
│   ├── pura_database.dart        # Singleton sqflite CRUD
│   └── pura_repository.dart      # Jembatan DB <-> Provider
├── providers/
│   ├── pura_provider.dart        # State daftar, pencarian, loading, error, CRUD
│   └── calendar_provider.dart    # State fokus bulan & tanggal terpilih
├── screens/
│   ├── pura_list_screen.dart     # Layar Daftar Pura
│   ├── pura_detail_screen.dart   # Layar Detail Pura & Hitung Mundur
│   ├── pura_form_screen.dart     # Layar Tambah & Ubah Pura + Live Preview
│   ├── calendar_screen.dart      # Layar Kalender Bulanan
│   └── about_screen.dart         # Layar Tentang Aplikasi & Pengembang
├── widgets/
│   ├── pura_card.dart            # Kartu item pura
│   ├── countdown_badge.dart      # Badge status & hitung mundur
│   ├── search_field.dart         # Kolom pencarian nama pura
│   └── state_view.dart           # Tampilan empty / loading / error
└── utils/
    ├── date_utils.dart           # Normalisasi UTC & format tanggal Indonesia
    └── validators.dart           # Validator form berbahasa Indonesia

test/
├── odalan_calculator_test.dart   # Unit test skenario #1-#10 (termasuk 3 uji dosen)
├── pura_model_test.dart          # Unit test toMap/fromMap & copyWith
├── validators_test.dart          # Unit test validasi form
└── widget_test.dart              # Widget test navigasi utama
```

---

## Cara Menjalankan Proyek

1. **Install dependensi**
   ```bash
   flutter pub get
   ```
2. **Jalankan aplikasi di emulator / perangkat Android**
   ```bash
   flutter run
   ```
3. **Jalankan seluruh unit test**
   ```bash
   flutter test
   ```
4. **Analisis statis kode**
   ```bash
   flutter analyze
   ```
5. **Build APK Release**
   ```bash
   flutter build apk --release
   ```

---

## Screenshot Aplikasi

| Daftar Pura | Kalender Bulanan |
| :---: | :---: |
| ![Daftar Pura](docs/screenshots/01-daftar-pura.png) | ![Kalender Bulanan](docs/screenshots/02-kalender-bulanan.png) |

| Detail Pura | Form Tambah / Ubah Pura |
| :---: | :---: |
| ![Detail Pura](docs/screenshots/03-detail-pura.png) | ![Form Tambah/Ubah Pura](docs/screenshots/04-form-pura.png) |
