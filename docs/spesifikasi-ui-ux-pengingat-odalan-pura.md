# Spesifikasi UI/UX: Pengingat Odalan Pura

| Atribut | Detail |
| :--- | :--- |
| **Produk** | Pengingat Odalan Pura (Mobile App) |
| **Platform** | Android (Flutter, Dart 3) |
| **Referensi Visual** | Mobile Calendar Minimalis (*Warm Neutral + Terracotta Accent + Floating Dark Nav*) |
| **Basis Dokumen** | `PRD-Pengingat-Odalan-Pura.md` (v1.0) |

---

## 1. Arah Desain & Identitas Visual

Aplikasi ini menggunakan pendekatan **calm utility**: antarmuka yang tenang, terang, dan tidak bising agar pengguna (umat/pemangku) dapat langsung melihat pura mana yang odalannya paling dekat dan kapan tanggalnya jatuh.

Mengikuti referensi yang diberikan, hierarki visual dibangun melalui kontras permukaan (*surface stacking*)—latar abu-abu hangat dengan kartu putih lembut—serta **satu warna aksen utama** (*Terracotta/Coral*) yang hanya digunakan untuk menandai hal paling penting: tanggal odalan, indikator hari libur/akhir pekan, tombol tambah utama (FAB), dan aksi fokus.

---

## 2. Design System (Token Visual)

### 2.1 Palet Warna

| Token | Hex | Penggunaan |
| :--- | :--- | :--- |
| `surface-bg` | `#EFEFEF` | Latar belakang utama layar (*scaffold*) |
| `surface-card` | `#F8F8F8` | Kontainer kalender, grup form, dan kartu pura |
| `surface-elevated` | `#FFFFFF` | *Bottom sheet* pemilih tanggal & item aktif di nav bar |
| `ink-primary` | `#242426` | Judul layar, nama pura, angka tanggal utama, tombol simpan |
| `ink-secondary` | `#6E6E73` | Lokasi pura, label hari (Sen–Jum), teks deskripsi/helper |
| `ink-muted` | `#A1A1A6` | Tanggal bulan sebelum/sesudah pada kalender, placeholder input |
| `accent-primary` | `#E06348` | Tombol `+` (FAB), ikon form, indikator titik odalan, label akhir pekan |
| `accent-soft` | `#F9D5CC` | *Highlight* rentang/bar jadwal odalan di kalender & pil tanggal aktif |
| `nav-dark` | `#2B2B2E` | Latar *floating bottom navigation bar* & pil tanggal terpilih |
| `status-error` | `#C93B2B` | Pesan error validasi form & tombol konfirmasi hapus |

### 2.2 Tipografi

Gunakan keluarga huruf sans-serif modern dengan angka *tabular* (`tabular-nums`) agar kolom tanggal kalender dan hitung mundur sejajar sempurna.

* **Display / Countdown:** `36sp`, Bold (`700`) — untuk angka sisa hari di Detail Pura.
* **Screen Title (Bulan / Judul):** `24sp`, SemiBold (`600`), `#242426` — contoh: "Agustus 2026".
* **Section / Card Title:** `16sp`, SemiBold (`600`) — nama pura & judul *bottom sheet*.
* **Body / Input Value:** `14sp`, Medium (`500`) — tanggal acuan, lokasi pura.
* **Caption / Day Label:** `12sp`, Medium (`500`) — label `Sen, Sel, Rab...` & label nav bar.

### 2.3 Radius & Elevasi

* **Card / Group Container:** `20px` (tanpa bayangan berat; cukup kontras warna `#F8F8F8` di atas `#EFEFEF`).
* **Bottom Sheet:** `28px` (sudut atas membulat dengan *drag handle* kecil di tengah).
* **Floating Nav Bar & FAB:** Pill (`32px` untuk bar navigasi, `20px` *squircle* untuk tombol `+`).
* **Badge / Date Chip:** `12px` untuk pil tanggal & jam di dalam form.
* **Selected Date Square:** `12px` kotak gelap (`#2B2B2E`) dengan teks putih dan titik `#E06348` di kanan atas angka (persis seperti referensi).

---

## 3. Arsitektur Navigasi (Bottom Bar)

Menyesuaikan referensi *floating dark bottom navigation bar* di bagian bawah layar dan kebutuhan 4+1 layar di PRD:

```text
[  ( [Kalender]  Daftar  Tentang )   ]    [ + ]
        Dark Floating Pill (3 item)       FAB Coral
```

1. **Kalender** (`/kalender`) — Tampilan utama kalender bulanan dengan bar/penanda odalan.
2. **Daftar** (`/`) — Daftar semua pura yang diurutkan dari odalan terdekat + pencarian.
3. **Tentang** (`/tentang`) — Informasi aplikasi, nama, NIM, dan aturan siklus 210 hari.
4. **Tombol `+` (FAB)** — Berada di sebelah kanan nav bar (warna `#E06348`), langsung membuka **Form Tambah Pura** (`/pura/baru`).

*Catatan: Menu "AI Assistant" dan "Akun" pada gambar referensi dihilangkan karena berada di luar cakupan PRD (tanpa akun/cloud).*

---

## 4. Rancangan Layar (Wireframe & Spesifikasi Komponen)

### 4.1 Layar Kalender Bulanan (`/kalender`)

Mengadopsi **referensi #3 dan #4** (*grid* bulanan besar di atas kartu putih membulat).

* **Header:**
  * Kiri: Judul bulan & tahun dengan ikon *dropdown* (contoh: `Agustus 2026 ▾`) untuk lompat cepat antar bulan.
  * Kanan: Tombol ikon bulat **Pencarian** (`🔍`) dan **Kembali ke Hari Ini** (`📅`).
* **Grid Kalender:**
  * Baris label hari: `Sen`, `Sel`, `Rab`, `Kam`, `Jum`, `Sab` (`#E06348`), `Min` (`#E06348`).
  * Tanggal di luar bulan aktif menggunakan warna `#A1A1A6`.
  * **Tanggal Hari Ini:** Angka di dalam kotak `#2B2B2E` teks putih.
  * **Penanda Odalan:** Mengikuti referensi #4, gunakan **bar horizontal `#F9D5CC` dengan garis aksen kiri `#E06348`** yang menampilkan nama pura (terpotong rapi jika panjang, contoh: `Pura Besakih...`).
  * Jika dalam satu tanggal ada >1 pura yang odalan, tampilkan badge kecil `+1`.
* **Interaksi:**
  * Mengetuk tanggal yang memiliki odalan akan memunculkan **Bottom Sheet** berisi daftar pura pada hari tersebut (nama, lokasi, tombol ke Detail Pura).

### 4.2 Layar Daftar Pura (`/`)

* **Header:** Judul `Daftar Pura` + kolom pencarian (`Cari nama pura...`) berbentuk kapsul `#F8F8F8` di bawah judul.
* **Urutan Daftar:** Otomatis terurut dari `sisaHari` terkecil (terdekat). Status **"Hari Ini"** selalu di posisi paling atas.
* **Desain Kartu Pura:**

  ```text
  ┌───────────────────────────────────────────────┐
  │ Pura Luhur Uluwatu               [ Hari Ini ] │  <- Badge #E06348 (putih)
  │ Pecatu, Badung                                │
  │ Odalan berikutnya: 19 Des 2026                │
  └───────────────────────────────────────────────┘
  ```
  * Untuk status mendatang, badge menggunakan latar `#F9D5CC` dan teks `#242426` (contoh: `12 hari lagi`).
  * Aksi *swipe* atau menu titik tiga pada kartu untuk **Ubah** dan **Hapus** (dengan dialog konfirmasi).
* **State Kosong, Memuat & Error:**
  * *Kosong:* Pesan jelas *"Belum ada pura yang dicatat. Tekan tombol + untuk menambahkan pura pertama Anda."*
  * *Pencarian tidak ditemukan:* *"Tidak ada pura dengan nama '<query>'."* + tombol `Reset Pencarian`.
  * *Memuat:* Indikator progres halus di tengah layar dengan teks *"Memuat data pura..."*.
  * *Error:* Pesan penyebab singkat + tombol `Coba Lagi`.

### 4.3 Layar Form Tambah / Ubah Pura (`/pura/baru` & `/pura/:id/edit`)

Mengadopsi **referensi #1 dan #2** (*grouped inset form* dengan ikon aksen `#E06348` dan *bottom sheet* kalender).

* **Header Modal:**
  * Kiri: Tombol bulat `X` untuk tutup/batal.
  * Tengah: Judul `Tambah Pura` atau `Ubah Pura`.
* **Input Utama (Langsung di atas latar `#EFEFEF`):**
  * Input besar tanpa border untuk **Nama Pura** (placeholder: `Nama pura`).
  * Input sekunder di bawahnya untuk **Lokasi** (placeholder: `Lokasi / alamat pura`).
* **Grup Kartu Pengaturan (`#F8F8F8`, radius `20px`):**
  1. **Odalan Terakhir (Acuan):** Ikon kalender `#E06348` | Label `Tanggal Acuan` | Chip tanggal `#E8E8EC` (ketuk untuk membuka *bottom sheet* pemilih tanggal).
  2. **Siklus Berulang:** Ikon *repeat* `#E06348` | Label `Perulangan` | Chip statis `Tiap 210 Hari`.
* **Bottom Sheet Pemilih Tanggal (Sesuai Referensi #1):**
  * Header `Pilih Tanggal Acuan`.
  * Kalender bulanan interaktif dengan tanggal terpilih berupa kotak gelap `#2B2B2E` + titik `#E06348`.
  * Dua tombol di bagian bawah: `Batal` (`#E8E8EC`, teks gelap) dan `Pilih` (`#2B2B2E`, teks putih).
* **Kartu Pratinjau Langsung (Muncul setelah tanggal dipilih):**
  * Menampilkan hasil hitung otomatis sebelum disimpan: *"Odalan berikutnya: **30 Juli 2026** (209 hari lagi)"*.
* **Grup Pengingat (Bonus F-B1):**
  * Ikon lonceng `#E06348` | Label `Pengingat` | Dropdown `3 hari sebelumnya` / `Nonaktif`.
* **Validasi Error:**
  * Teks pesan error muncul tepat di bawah field terkait dengan warna `#C93B2B` (misal: *"Nama pura wajib diisi"* atau *"Nama minimal 3 karakter"*).
* **Tombol Aksi Utama:** Tombol penuh berwarna `#2B2B2E` di bagian bawah bertuliskan `Simpan Pura`.

### 4.4 Layar Detail Pura (`/pura/:id`)

* **Header:** Tombol kembali, judul `Detail Pura`, dan ikon menu `Ubah` / `Hapus`.
* **Kartu Hero Hitung Mundur (`#F8F8F8`):**
  * Nama pura (Bold, `22sp`) dan lokasi (`14sp`, `#6E6E73`).
  * Angka hitung mundur besar (`36sp`): contoh **`14`** dengan subteks **`hari lagi`**, atau teks **`Hari Ini`** dengan aksen `#E06348`.
* **Grup Informasi (`#F8F8F8`):**
  * **Odalan Berikutnya:** `30 Juli 2026`
  * **Tanggal Acuan:** `1 Januari 2026`
  * **Siklus:** `210 hari (1 Pawukon)`
  * **Pengingat:** `3 hari sebelumnya (08:00 WITA)`
* **Aksi Bawah:** Dua tombol berdampingan seperti referensi #1 (`Hapus` dengan gaya sekunder & `Ubah Data` dengan gaya utama gelap `#2B2B2E`).

### 4.5 Layar Tentang (`/tentang`)

* Menampilkan kartu profil sederhana: nama aplikasi, versi `1.0.0`, nama mahasiswa, NIM, mata kuliah, serta penjelasan singkat cara kerja perhitungan siklus 210 hari (`tanggalAcuan + k × 210 hari`).

---

## 5. Pemetaan Referensi ke Fitur PRD

| Elemen pada Referensi | Adaptasi di Aplikasi Odalan | Status PRD |
| :--- | :--- | :--- |
| Grid kalender bulanan besar + bar event `#F9D5CC` | Kalender bulanan penanda odalan semua pura | F4 (Wajib) |
| Floating dark bottom nav bar + FAB `#E06348` | Navigasi Kalender, Daftar, Tentang + Tambah Pura | Navigasi (Wajib) |
| Form `New Event` + *grouped cards* | Form Tambah/Ubah Pura (Nama, Lokasi, Tanggal Acuan) | F1, F6 (Wajib) |
| *Bottom sheet* pemilih tanggal dengan kotak gelap | Date picker tanggal acuan odalan | F1 (Wajib) |
| Opsi `Repeat` di dalam form | Informasi siklus tetap `Tiap 210 Hari` | Aturan Bisnis |
| Opsi `Reminder` di dalam form | Pengingat notifikasi lokal H-3 pukul 08:00 | B1 (Bonus) |
| Opsi `Participants`, `Integrations`, `Files`, `AI` | Dihapus agar antarmuka tetap bersih & fokus | Di luar cakupan |

---

## 6. Checklist Kesiapan Desain & Aksesibilitas

* \[x\] Kontras teks utama `#242426` di atas `#F8F8F8` dan `#EFEFEF` memenuhi standar keterbacaan WCAG AA.
* \[x\] Area sentuh (*touch target*) semua tombol, tanggal kalender, dan ikon minimal `48×48dp`.
* \[x\] Seluruh layar menangani state **Kosong**, **Memuat**, dan **Error** dengan bahasa Indonesia yang jelas.
* \[x\] Struktur komponen siap diterjemahkan langsung ke widget Flutter (`Card`, `BottomSheet`, `TableCalendar`, `Provider`).