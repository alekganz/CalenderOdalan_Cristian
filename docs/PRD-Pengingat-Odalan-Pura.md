# PRD: Pengingat Odalan Pura

| | |
|---|---|
| **Mata kuliah** | Pemrograman Mobile (IF23P1903) |
| **Kelas** | TI PAGI2 (Kelas B) |
| **Dosen** | Ida Bagus Kresna Sudiatmika, S.Kom., M.T. |
| **Mahasiswa** | I Putu Gede Cristian Redita |
| **NIM** | 2401020037 |
| **Versi dokumen** | 1.0 |
| **Platform** | Android (Flutter stable terbaru, Dart 3) |

---

## 1. Ringkasan Produk

**Pengingat Odalan Pura** adalah aplikasi mobile untuk mencatat pura dan menghitung jadwal odalan berikutnya secara otomatis. Odalan berulang setiap **210 hari** (satu siklus pawukon). Pengguna cukup memasukkan satu tanggal acuan odalan (di masa lalu atau masa depan), dan aplikasi menghitung odalan terdekat berikutnya, menampilkan hitung mundur, mengurutkan pura dari odalan terdekat, serta menandai tanggalnya di kalender bulanan.

### 1.1 Masalah yang diselesaikan
- Umat sulit mengingat jadwal odalan banyak pura karena siklusnya 210 hari, tidak mengikuti kalender Masehi tahunan.
- Penghitungan manual rawan salah.

### 1.2 Tujuan
1. Memenuhi seluruh **fitur wajib** dan **syarat teknis** UAS.
2. Aturan bisnis penghitungan odalan **benar dan teruji** (unit test).
3. Kode rapi, terpisah antara logika dan tampilan, sehingga mudah dimodifikasi saat sesi demo.

### 1.3 Di luar cakupan
- Sinkronisasi cloud/akun pengguna.
- Konversi ke kalender Bali (wuku, sasih), hanya menggunakan siklus 210 hari.
- Dukungan iOS (opsional, tidak diuji).

---

## 2. Target Pengguna

| Persona | Kebutuhan |
|---|---|
| Umat/pemangku yang mengelola beberapa pura | Melihat pura mana yang odalannya paling dekat |
| Anggota banjar/keluarga | Mencatat pura keluarga dan diingatkan sebelum hari H |
| Dosen penguji (demo) | Melihat semua fitur wajib berjalan dan aturan mudah diubah |

---

## 3. Fitur Wajib (dari ketentuan NIM)

| ID | Fitur | Prioritas |
|---|---|---|
| F1 | Data pura: nama, lokasi, tanggal odalan terakhir yang diketahui (tanggal acuan) | Wajib |
| F2 | Daftar pura diurutkan dari odalan yang paling dekat | Wajib |
| F3 | Detail pura dengan hitung mundur hari menuju odalan berikutnya | Wajib |
| F4 | Kalender bulanan yang menandai tanggal odalan | Wajib |
| F5 | Pencarian pura berdasarkan nama | Wajib |
| F6 | CRUD pura: tambah, lihat, ubah, hapus (syarat teknis #5) | Wajib |
| B1 | Notifikasi lokal 3 hari sebelum odalan | **Bonus** |

---

## 4. Aturan Bisnis

Konstanta: `siklusHari = 210`

1. **Odalan berikutnya** = `tanggalAcuan + k × 210 hari`, dengan **k bilangan bulat terkecil (k ≥ 0)** sehingga hasilnya **sama dengan hari ini atau sesudahnya**.
2. Jika odalan jatuh **hari ini** → status **"Hari Ini"**.
3. Tanggal acuan boleh **di masa lalu maupun masa depan**. Jika acuan di masa depan, odalan berikutnya adalah tanggal acuan itu sendiri (k = 0).

### 4.1 Algoritma

```text
hariIni  = tanggal saja (tanpa jam)
acuan    = tanggal saja (tanpa jam)

jika acuan >= hariIni:
    berikutnya = acuan
selain itu:
    selisih    = hariIni - acuan   (dalam hari)
    k          = ceil(selisih / 210)
    berikutnya = acuan + k * 210 hari

sisaHari = berikutnya - hariIni
status   = (sisaHari == 0) ? "Hari Ini" : "Akan Datang"
```

**Catatan teknis penting:** bandingkan **tanggal saja** (buang komponen jam). Pakai `DateTime.utc(y, m, d)` agar tidak terpengaruh zona waktu/DST. Jangan membagi `Duration.inHours` dengan 24 tanpa normalisasi.

### 4.2 Contoh uji dari dosen (wajib lulus)

| # | Acuan | Hari ini | Hasil |
|---|---|---|---|
| 1 | 1 Jan 2026 | 1 Jan 2026 | Odalan **hari ini** (sisa 0 hari) |
| 2 | 1 Jan 2026 | 2 Jan 2026 | Berikutnya **30 Jul 2026** |
| 3 | 30 Jul 2026 | 2 Jan 2026 | Berikutnya **30 Jul 2026** (acuan di masa depan) |

---

## 5. Kebutuhan Teknis (dari Ketentuan Umum)

| # | Syarat | Rencana implementasi |
|---|---|---|
| 1 | Flutter stable terbaru + Dart 3 | `flutter upgrade`, SDK constraint `^3.x` |
| 2 | Minimal 4 layar terhubung navigasi | `go_router` (5 layar, lihat bagian 7) |
| 3 | Model data + `fromMap`/`toMap` | Kelas `Pura` |
| 4 | Penyimpanan persisten | **sqflite** (data tetap ada setelah aplikasi ditutup) |
| 5 | CRUD entitas utama | Tambah, daftar, detail, ubah, hapus pura |
| 6 | Form dengan validasi + pesan error jelas | Form tambah/ubah pura |
| 7 | State management | **Provider** (`ChangeNotifier`) |
| 8 | Folder `models`, `services`, `screens`, `widgets` | Lihat struktur proyek |
| 9 | Aturan bisnis sebagai Dart biasa + minimal 5 unit test di `test/` | `OdalanCalculator` (tanpa widget) |
| 10 | Tampilan data kosong, memuat, error | `StateView` widget reusable |
| 11 | `flutter analyze` tanpa error | Aktifkan `flutter_lints`, cek sebelum rilis |

---

## 6. Arsitektur dan Struktur Proyek

Pola: **layered** (UI → Provider → Service → Database). Logika bisnis murni di `services` agar mudah diuji.

```text
lib/
├── main.dart
├── app.dart                      # MaterialApp.router + tema
├── router.dart                   # konfigurasi go_router
├── models/
│   ├── pura.dart                 # kelas Pura (fromMap/toMap)
│   └── odalan_info.dart          # hasil hitung: tanggal, sisaHari, status
├── services/
│   ├── odalan_calculator.dart    # ATURAN BISNIS (Dart murni)
│   ├── pura_database.dart        # sqflite CRUD
│   ├── pura_repository.dart      # jembatan DB <-> provider
│   └── notification_service.dart # bonus
├── providers/
│   ├── pura_provider.dart        # state daftar, loading, error, search
│   └── calendar_provider.dart    # state bulan/tanggal terpilih
├── screens/
│   ├── pura_list_screen.dart
│   ├── pura_detail_screen.dart
│   ├── pura_form_screen.dart     # tambah & ubah
│   ├── calendar_screen.dart
│   └── about_screen.dart         # (opsional) layar ke-5
├── widgets/
│   ├── pura_card.dart
│   ├── countdown_badge.dart
│   ├── search_field.dart
│   └── state_view.dart           # kosong / loading / error
└── utils/
    ├── date_utils.dart           # normalisasi tanggal, format Indonesia
    └── validators.dart
test/
├── odalan_calculator_test.dart
├── pura_model_test.dart
└── validators_test.dart
```

### 6.1 Dependensi

| Paket | Fungsi |
|---|---|
| `provider` | State management |
| `go_router` | Navigasi |
| `sqflite`, `path` | Database lokal |
| `table_calendar` | Kalender bulanan |
| `intl` | Format tanggal (`id_ID`) |
| `flutter_local_notifications`, `timezone` | Bonus notifikasi |
| `flutter_lints` (dev) | Analisis statis |

---

## 7. Spesifikasi Layar dan Navigasi

### 7.1 Peta navigasi

```text
Daftar Pura (/) ──┬─> Detail Pura (/pura/:id) ──> Ubah Pura (/pura/:id/edit)
                  ├─> Tambah Pura (/pura/baru)
                  └─> Kalender (/kalender) ──> Detail Pura (/pura/:id)
```

Navigasi bawah (BottomNavigationBar) atau tombol AppBar antara **Daftar** dan **Kalender**.

### 7.2 Layar 1: Daftar Pura
- Menampilkan kartu pura: nama, lokasi, tanggal odalan berikutnya, badge sisa hari / **"Hari Ini"**.
- **Urutan**: sisa hari menaik (terdekat di atas). "Hari Ini" selalu paling atas.
- Kolom **pencarian** berdasarkan nama (tidak peka huruf besar/kecil, filter langsung saat mengetik).
- FAB "Tambah Pura".
- Aksi geser/menu untuk ubah dan hapus (dengan dialog konfirmasi).
- Status: **kosong** ("Belum ada pura. Tambahkan pura pertama Anda"), **memuat**, **error** (dengan tombol "Coba Lagi"), dan **hasil pencarian kosong**.

### 7.3 Layar 2: Detail Pura
- Nama, lokasi, tanggal acuan, tanggal odalan berikutnya.
- **Hitung mundur** besar: "X hari lagi" atau "Hari Ini".
- Tombol Ubah dan Hapus.

### 7.4 Layar 3: Form Tambah/Ubah Pura
| Field | Aturan validasi | Pesan error |
|---|---|---|
| Nama pura | Wajib, 3 sampai 100 karakter, tidak hanya spasi | "Nama pura wajib diisi" / "Nama minimal 3 karakter" |
| Lokasi | Wajib, 3 sampai 150 karakter | "Lokasi wajib diisi" |
| Tanggal acuan | Wajib dipilih lewat date picker, rentang tahun 1900 sampai 2100 | "Pilih tanggal odalan terakhir" |

Tampilkan **pratinjau** odalan berikutnya langsung di form setelah tanggal dipilih.

### 7.5 Layar 4: Kalender Bulanan
- `table_calendar` dengan **penanda** di setiap tanggal odalan (dihitung untuk seluruh pura pada bulan yang tampil, termasuk pengulangan tiap 210 hari).
- Ketuk tanggal untuk melihat daftar pura yang odalan pada hari itu, lalu ketuk untuk membuka detail.
- Tanggal hari ini diberi tanda khusus.

### 7.6 Layar 5 (opsional): Tentang
Nama, NIM, versi aplikasi.

---

## 8. Model Data

### 8.1 Kelas `Pura`

| Field | Tipe | Keterangan |
|---|---|---|
| `id` | `int?` | PK autoincrement |
| `nama` | `String` | |
| `lokasi` | `String` | |
| `tanggalAcuan` | `DateTime` | Disimpan sebagai string ISO `yyyy-MM-dd` |

Wajib ada: `Pura.fromMap(Map<String, dynamic>)`, `toMap()`, dan `copyWith()`.

### 8.2 Skema SQLite

```sql
CREATE TABLE pura (
  id            INTEGER PRIMARY KEY AUTOINCREMENT,
  nama          TEXT NOT NULL,
  lokasi        TEXT NOT NULL,
  tanggal_acuan TEXT NOT NULL   -- 'yyyy-MM-dd'
);
```

### 8.3 Kelas `OdalanInfo` (hasil hitung)
`tanggalBerikutnya`, `sisaHari`, `isHariIni`.

---

## 9. Rancangan Logika Bisnis (`OdalanCalculator`)

Kelas Dart murni, tanpa import Flutter, dengan `today` bisa disuntikkan agar mudah diuji.

```dart
class OdalanCalculator {
  final int siklusHari; // default 210, mudah diganti saat demo
  const OdalanCalculator({this.siklusHari = 210});

  DateTime nextOdalan(DateTime acuan, DateTime today);
  int daysUntil(DateTime acuan, DateTime today);
  bool isToday(DateTime acuan, DateTime today);
  List<DateTime> odalanInRange(DateTime acuan, DateTime start, DateTime end); // untuk kalender
}
```

### 9.1 Rencana unit test (minimal 5, target 10)

| # | Skenario | Ekspektasi |
|---|---|---|
| 1 | Acuan 1 Jan 2026, hari ini 1 Jan 2026 | Berikutnya 1 Jan 2026, `isToday = true` |
| 2 | Acuan 1 Jan 2026, hari ini 2 Jan 2026 | 30 Jul 2026 |
| 3 | Acuan 30 Jul 2026, hari ini 2 Jan 2026 | 30 Jul 2026 (acuan masa depan) |
| 4 | Hari ini tepat k × 210 setelah acuan | `isToday = true`, sisa 0 |
| 5 | Sehari setelah odalan | Berikutnya = +209 hari |
| 6 | Sehari sebelum odalan | Sisa 1 hari |
| 7 | Acuan sangat lama (contoh tahun 2000) | Hasil >= hari ini dan selisih dengan acuan habis dibagi 210 |
| 8 | Jam pada `DateTime` diabaikan (23:59 vs 00:00) | Hasil sama |
| 9 | Pengurutan daftar pura berdasarkan sisa hari | Urutan menaik |
| 10 | `odalanInRange` untuk satu bulan | Daftar tanggal benar |
| 11 | `Pura.toMap` lalu `fromMap` | Objek identik |
| 12 | Validator nama kosong / terlalu pendek | Mengembalikan pesan error |

---

## 10. Manajemen State (Provider)

`PuraProvider` menyimpan: `List<Pura> _semua`, `String _query`, `bool isLoading`, `String? error`.

Getter `daftarTampil`: filter berdasarkan `_query`, hitung `OdalanInfo` tiap pura, lalu urutkan menurut `sisaHari`.

Method: `load()`, `tambah()`, `ubah()`, `hapus()`, `setQuery()`.

---

## 11. Kebutuhan Non-Fungsional

| Aspek | Target |
|---|---|
| Performa | Daftar 100+ pura tetap lancar; perhitungan O(1) per pura |
| Persistensi | Data utuh setelah aplikasi ditutup dan dibuka |
| UX | Pesan error berbahasa Indonesia, jelas, dan konsisten |
| Kualitas kode | `flutter analyze` = **0 error** (idealnya 0 warning) |
| Lokalisasi | Format tanggal Indonesia (contoh: "30 Juli 2026") |
| Kemudahan modifikasi | Siklus 210 hari berupa **satu konstanta** (lihat bagian 14) |

---

## 12. Bonus: Notifikasi Lokal

- Jadwalkan notifikasi **3 hari sebelum** odalan berikutnya (pukul 08:00 waktu lokal).
- Judul: "Odalan segera tiba", isi: "Pura X odalan pada <tanggal> (3 hari lagi)".
- Jadwal dibuat ulang saat pura ditambah/diubah dan dibatalkan saat dihapus.
- Edge case: jika odalan kurang dari 3 hari lagi, jangan jadwalkan untuk siklus ini (jadwalkan untuk siklus berikutnya atau lewati).
- Android 13+: minta izin `POST_NOTIFICATIONS`.
- Kerjakan **setelah** semua fitur wajib stabil.

---

## 13. Deliverables dan Checklist

| # | Deliverable | Status |
|---|---|---|
| 1 | Link repositori GitHub (public atau undang akun dosen) | ☐ |
| 2 | `README.md`: nama, NIM, judul aplikasi, cara menjalankan, **minimal 4 screenshot** | ☐ |
| 3 | File **APK release** (`flutter build apk --release`) | ☐ |
| 4 | **Video demo 3 sampai 5 menit** menunjukkan semua fitur wajib | ☐ |

> Batas waktu pengumpulan dan aturan penggunaan AI mengikuti pengumuman dosen. Cek pengumumannya dan patuhi sebelum mengerjakan.

### 13.1 Checklist kepatuhan teknis
- [ ] Flutter stable terbaru, Dart 3
- [ ] Minimal 4 layar dengan navigasi
- [ ] Model dengan `fromMap`/`toMap`
- [ ] Data persisten (sqflite)
- [ ] CRUD lengkap
- [ ] Validasi form + pesan error
- [ ] Provider
- [ ] Folder `models`, `services`, `screens`, `widgets`
- [ ] Aturan bisnis tanpa widget + minimal 5 unit test lulus (`flutter test`)
- [ ] Tampilan kosong / memuat / error
- [ ] `flutter analyze` bersih

### 13.2 Skrip demo video (3 sampai 5 menit)
1. (0:00) Perkenalan: nama, NIM, judul.
2. Tambah 3 pura dengan tanggal acuan berbeda (lampau, hari ini, masa depan).
3. Daftar terurut dari yang terdekat; tunjukkan badge "Hari Ini".
4. Pencarian nama.
5. Detail dan hitung mundur.
6. Ubah dan hapus pura (dengan konfirmasi).
7. Validasi form (isi kosong, tampilkan error).
8. Kalender dengan penanda odalan.
9. Tutup paksa aplikasi lalu buka lagi: data tetap ada.
10. Tampilan kosong (hapus semua) dan tunjukkan `flutter test` lulus.
11. (Bonus) notifikasi.

---

## 14. Persiapan Demo dan Tanya Jawab

Dosen akan **meminta mengubah satu aturan kecil saat demo** lalu menjalankan ulang unit test. Antisipasi:

| Kemungkinan permintaan | Persiapan |
|---|---|
| Ganti siklus 210 jadi nilai lain (misal 105 atau 7 hari) | Cukup ubah `siklusHari` di satu tempat, lalu perbarui ekspektasi test |
| Ubah jadwal notifikasi dari 3 hari ke N hari | Konstanta `hariPengingat` di `notification_service.dart` |
| Ubah urutan (terjauh dulu) | Satu baris comparator di provider |
| Ubah status "Hari Ini" menjadi "Besok" untuk H-1 | Tambah kondisi di `OdalanCalculator`, tambah test |

**Persiapan wajib:** pahami alur `nextOdalan` sampai bisa menjelaskan rumus `ceil(selisih / 210)`, dan hafal lokasi file test serta cara menjalankannya (`flutter test`).

---

## 15. Rencana Kerja

| Tahap | Pekerjaan | Estimasi |
|---|---|---|
| 1 | Setup proyek, dependensi, struktur folder, lint | 0,5 hari |
| 2 | `Pura`, `OdalanCalculator` + unit test (TDD dulu) | 1 hari |
| 3 | Database sqflite + repository | 0,5 hari |
| 4 | Provider + layar daftar, pencarian, `StateView` | 1 hari |
| 5 | Form tambah/ubah + validasi, detail, hapus | 1 hari |
| 6 | Kalender bulanan | 0,5 hari |
| 7 | Polish UI, tangani edge case, `flutter analyze` | 0,5 hari |
| 8 | README + screenshot, build APK, rekam video | 0,5 hari |
| 9 | Bonus notifikasi (jika waktu cukup) | 0,5 hari |

---

## 16. Risiko dan Mitigasi

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Bug zona waktu/jam pada selisih hari | Odalan meleset 1 hari | Normalisasi ke tanggal UTC, test #8 |
| Tanggal acuan masa depan salah dihitung | Contoh uji #3 gagal | Cabang eksplisit `acuan >= hariIni` |
| Penanda kalender tidak muncul untuk siklus berulang | Fitur F4 tidak lengkap | `odalanInRange` + test #10 |
| `flutter analyze` ada error saat deadline | Kehilangan poin | Jalankan analyze tiap selesai satu fitur |
| APK release crash (izin, plugin) | Demo gagal | Uji APK release di perangkat nyata sebelum submit |
| Waktu habis sebelum bonus | Tidak ada | Bonus hanya setelah semua wajib selesai |

---

## 17. Penilaian (dari dokumen dosen)

Komponen **"Fitur wajib berjalan" berbobot 35**. Bobot komponen lainnya tidak terlihat jelas di foto yang dikirim; periksa halaman penilaian di dokumen asli. Demo di kelas disertai tanya jawab dan permintaan perubahan aturan, sehingga pemahaman kode sama pentingnya dengan aplikasi yang berjalan.

---

## 18. Definition of Done

Proyek dianggap selesai jika:
1. Semua fitur F1 sampai F6 berjalan di APK release.
2. Tiga contoh uji dosen lulus sebagai unit test.
3. `flutter analyze` tanpa error dan `flutter test` hijau.
4. Keempat deliverable (GitHub, README, APK, video) siap dikumpulkan.
