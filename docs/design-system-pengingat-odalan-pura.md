# Design System: Pengingat Odalan Pura

| Atribut | Detail |
| :--- | :--- |
| **Sumber** | Export HTML/Tailwind Google Stitch (`Kalender Bulanan`) |
| **Gaya Visual** | Warm Neutral, Minimalis, Flat Bordered Elevation dengan *Terracotta Coral* Accent |
| **Lebar Referensi Mobile** | `390px` (Android / Mobile-first) |
| **Ikonografi** | Material Symbols Outlined (`wght 100..700`, `FILL 0` default, `FILL 1` state aktif) |

---

## 1. Palet Warna (Color Tokens)

### 1.1 Warna Utama & Aksen

| Token Tailwind | Hex | Flutter `Color` | Penggunaan |
| :--- | :--- | :--- | :--- |
| `terracotta-coral` | `#E05A47` | `Color(0xFFE05A47)` | Indikator titik hari ini, garis aksen kiri event kalender, *focus ring*, aksen utama |
| `terracotta-deep` / `primary` | `#AB3425` | `Color(0xFFAB3425)` | Label dan angka tanggal akhir pekan (`Sab`, `Min`), warna primer |
| `on-primary` | `#FFFFFF` | `Color(0xFFFFFFFF)` | Teks di atas warna `primary` |
| `soft-peach` | `#FADCD6` | `Color(0xFFFADCD6)` | Latar bar event odalan di kalender, badge status `"Hari Ini"`, *text selection* |
| `soft-peach-tint` | `#FDF2F0` | `Color(0xFFFDF2F0)` | Latar tint lembut untuk kartu pratinjau / sorotan sekunder |
| `on-soft-peach` | `#410100` | `Color(0xFF410100)` | Teks di atas `soft-peach` |

### 1.2 Netral & Permukaan (Surfaces)

| Token Tailwind | Hex | Flutter `Color` | Penggunaan |
| :--- | :--- | :--- | :--- |
| `warm-bg` / `surface` | `#EFEFEF` | `Color(0xFFEFEFEF)` | Latar belakang utama layar (*scaffold*) |
| `warm-bg-alt` | `#F2F2F2` | `Color(0xFFF2F2F2)` | Variasi latar sekunder |
| `card-surface` / `surface-container-lowest` | `#FFFFFF` | `Color(0xFFFFFFFF)` | Kartu kalender, kartu daftar odalan, tombol ikon bulat, pil aktif nav bar |
| `surface-container-low` | `#F3F0EF` | `Color(0xFFF3F0EF)` | Item list odalan di dalam kartu & *hover state* |
| `surface-container` / `subtle-border` / `outline-variant` | `#E5E2E1` | `Color(0xFFE5E2E1)` | Garis tepi kartu, tombol header, pembatas header hari |
| `charcoal-nav` | `#242424` | `Color(0xFF242424)` | Latar *floating bottom nav bar*, sel tanggal terpilih / hari ini |
| `on-charcoal-nav` | `#FFFFFF` | `Color(0xFFFFFFFF)` | Teks & ikon di atas `charcoal-nav` |

### 1.3 Tipografi & Status

| Token Tailwind | Hex | Flutter `Color` | Penggunaan |
| :--- | :--- | :--- | :--- |
| `on-surface` / `on-card-surface` | `#222222` | `Color(0xFF222222)` | Teks utama, judul bulan, angka tanggal hari kerja |
| `on-surface-variant` | `#5F5E5E` | `Color(0xFF5F5E5E)` | Label hari kerja (`Sen–Jum`), lokasi pura, tanggal di luar bulan aktif |
| `muted-text` | `#777777` | `Color(0xFF777777)` | Teks pendukung / placeholder |
| `outline` | `#787776` | `Color(0xFF787776)` | Garis tepi kontrol input |
| `error` | `#BA1A1A` | `Color(0xFFBA1A1A)` | Pesan error validasi form |
| `on-error` | `#FFFFFF` | `Color(0xFFFFFFFF)` | Teks di atas warna `error` |

---

## 2. Tipografi (Typography Scale)

**Keluarga Huruf:**

* **Headline (`headline`):** `Alata` (`sans-serif`) — judul bulan & heading besar.
* **Title / Body / Label:** `Instrument Sans` (`sans-serif`) — teks antarmuka, label, dan daftar.
* **Monospace (`mono`):** `Red Hat Mono` (`monospace`) — angka teknis/kode bila diperlukan.
* **Angka Kalender:** Gunakan `tabular-nums` (`FontFeature.tabularFigures()` di Flutter) agar kolom tanggal sejajar rapi.

| Token | Font | Ukuran | Line Height | Weight | Letter Spacing |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `headline-lg` | Alata | `34px` | `42px` | `400` | `-0.5px` |
| `headline-lg-mobile` | Alata | `28px` | `34px` | `400` | `-0.3px` |
| `headline-md` | Alata | `24px` | `30px` | `400` | `-0.2px` |
| `headline-sm` | Alata | `20px` | `26px` | `400` | `-0.1px` |
| `title-md` | Instrument Sans | `16px` | `22px` | `600` | `0px` |
| `title-sm` | Instrument Sans | `14px` | `20px` | `600` | `0px` |
| `body-md` | Instrument Sans | `14px` | `20px` | `400` | `0px` |
| `body-sm` | Instrument Sans | `12px` | `16px` | `400` | `0.1px` |
| `label-lg` | Instrument Sans | `14px` | `18px` | `600` | `0.1px` |
| `label-md` | Instrument Sans | `12px` | `16px` | `500` | `0.2px` |
| `label-sm` | Instrument Sans | `12px` | `12px` | `600` | `0.2px` |
| `mono-sm` | Red Hat Mono | `12px` | `14px` | `500` | `0px` |

---

## 3. Spacing & Layout

| Token | Nilai | Penggunaan |
| :--- | :--- | :--- |
| `gutter-xs` | `4px` | Jarak mikro antar elemen, padding vertikal badge & sel tanggal |
| `gutter-sm` | `8px` | Jarak antar tombol ikon header, jarak antar item list odalan |
| `gutter-md` | `12px` | Padding internal item list & badge horizontal |
| `gutter-lg` | `16px` | Padding kartu utama & jarak antar section |
| `gutter-xl` | `24px` | Jarak besar antar blok |
| `section` | `32px` | Jarak pemisah antar bagian layar |
| `page-margin` | `16px` | Margin horizontal kiri/kanan layar |

* **Bottom Safe Padding:** Konten utama menggunakan `pb-28` (`112px`) agar item paling bawah tidak tertutup *floating bottom navigation bar*.

---

## 4. Border Radius & Motion

### 4.1 Border Radius

| Token | Nilai | Penggunaan |
| :--- | :--- | :--- |
| `sm` | `4px` | Sudut kanan bar event odalan (`rounded-r-sm`) |
| `DEFAULT` | `8px` | Elemen kecil / tombol inline |
| `md` | `12px` | Sel tanggal kalender & area klik judul bulan |
| `lg` | `16px` | Item pura di dalam kartu daftar odalan |
| `card` | `20px` | Kartu utama (Kalender Bulanan & Daftar Odalan Terpilih) |
| `pill` | `28px` | *Floating dark bottom navigation bar* |
| `full` | `9999px` | Tombol ikon header, badge status, indikator tab aktif, titik odalan |

### 4.2 Motion & Transisi

| Token | Durasi | Timing Curve | Penggunaan |
| :--- | :--- | :--- | :--- |
| `state-change` | `120ms` | `ease-out` | Perubahan warna hover, focus, active (`scale-95` pada tombol ikon) |
| `surface-enter` | `220ms` | `cubic-bezier(0.2, 0, 0, 1)` | Kemunculan *bottom sheet* / modal |
| `surface-exit` | `150ms` | `cubic-bezier(0.3, 0, 1, 1)` | Penutupan *bottom sheet* / modal |

---

## 5. Spesifikasi Komponen

### 5.1 Top Utility Bar (`button-icon`)

* Ukuran tombol: `44×44px` (`w-11 h-11`), `rounded-full`, latar `#FFFFFF`, border `1px solid #E5E2E1`.
* **Kiri:** `today` (shortcut kembali ke hari ini).
* **Kanan:** `search` (cari pura/odalan) dan `tune` (filter wilayah pura).
* Interaksi: `hover: bg-[#F3F0EF]`, `active: scale(0.95)`, `focus-visible: ring-2 #E05A47`.

### 5.2 Month Selector Header (`typography-display`)

* Judul bulan menggunakan `headline-lg-mobile` (`Alata`, `28px`) warna `#222222`.
* Didampingi ikon `keyboard_arrow_down` (`22px`, `#5F5E5E`) yang bergerak turun halus saat di-hover.

### 5.3 Kartu Kalender Bulanan (`card-elevated`)

* Kontainer: latar `#FFFFFF`, border `1px solid #E5E2E1`, radius `20px`, padding `px-2 py-3`.
* **Header Hari:** Grid 7 kolom (`Sen`–`Min`), border bawah `1px solid #E5E2E1`. `Sab` dan `Min` berwarna `#AB3425`.
* **Sel Tanggal (`calendar-day`):** Tinggi minimal `60px`, radius `12px`.
  * *Hari biasa:* angka `12px` `#222222` (`#AB3425` untuk akhir pekan).
  * *Luar bulan aktif:* angka `12px` `#5F5E5E`.
  * *Hari ini / Terpilih:* latar `#242424`, teks `#FFFFFF`, disertai `badge-dot` (`6×6px` `#E05A47`).
* **Penanda Odalan:** Bar horizontal `#FADCD6`, border kiri `2px solid #E05A47`, sudut kanan `4px`, teks `#410100` (`label-sm`).

### 5.4 Kartu Daftar Odalan Terpilih

* Kontainer: latar `#FFFFFF`, border `1px solid #E5E2E1`, radius `20px`, padding `16px`.
* **Header Kartu:** Tanggal lengkap (`title-md`), keterangan wuku/hari (`body-sm`), dan `badge-status` (`bg-[#FADCD6]`, teks `#410100`, `rounded-full`).
* **Item Pura:** Latar `#F3F0EF`, radius `16px`, padding `12px`.
  * Indikator vertikal kiri `4×32px` (`#E05A47`, `rounded-full`).
  * Nama pura (`title-sm`, `#222222`) + lokasi (`body-sm`, `#5F5E5E`).
  * Ikon pengingat di kanan (`notifications_active` / `notifications`).

### 5.5 Floating Bottom Navigation Dock + FAB

* Posisi: `fixed bottom-4`, lebar maksimal `390px`, margin horizontal `16px`.
* **Nav Pill:** Latar `#242424`, radius `28px`, padding `6px`, bayangan `shadow-lg`.
* **Tab Aktif:** Latar `#FFFFFF`, teks & ikon `#222222`, `FILL: 1`, radius `rounded-full`.
* **Tab Tidak Aktif:** Teks & ikon `#FFFFFF` (`opacity 80%`).
* **Struktur Tab:** `Daftar` (`format_list_bulleted`), `Kalender` (`calendar_month`), dan `Tentang` + tombol `+` (FAB) `#E05A47` di sebelah kanan.