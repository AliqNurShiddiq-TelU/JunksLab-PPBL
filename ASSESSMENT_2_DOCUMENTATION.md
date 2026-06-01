# JunksLab - Aplikasi Manajemen Distribusi Limbah Organik

## 📋 Dokumentasi Fitur untuk Assessment 2

### 🎯 Requirements (dari dosen)
- **SQLite Database**: ✅ Implementasi penuh dengan DatabaseHelper
- **Shared Preferences**: ✅ Implementasi dengan PreferencesHelper
- **Demo & Testing**: Siap untuk testing coding
- **Project Context**: Aplikasi manajemen limbah organik

---

## 🏗️ Struktur Fitur yang Telah Dibuat

### 1. **Input Data Limbah (Listing)** ✅
**File**: `lib/screens/input_waste_screen.dart`

**Fitur**:
- Form input untuk memasukkan data limbah:
  - **Kategori Limbah** (dropdown): 
    - Sisa Makanan Matang
    - Potongan Sayur Mentah
  - **Estimasi Berat** (kg): Input decimal dengan validasi
  - **Deskripsi Limbah**: Detail kondisi limbah (min 10 karakter)
  
**Database**:
- Menyimpan ke SQLite table `waste_items`
- Fields: id, category, weight_kg, description, image_path, created_at, is_listed

**Status**: Data limbah disimpan dalam database untuk siap disalurkan

---

### 2. **Set Lokasi & Jadwal** ✅
**File**: `lib/screens/set_location_schedule_screen.dart`

**Fitur**:
- **Tab 1 - Tambah Lokasi Baru**:
  - Nama lokasi
  - Alamat lengkap
  - Nomor telepon
  - Jam operasional mulai & selesai (time picker)
  - Koordinat GPS (latitude, longitude) - default Jakarta
  
- **Tab 2 - Lokasi Tersimpan**:
  - Daftar semua lokasi yang sudah tersimpan
  - Pilih lokasi sebagai default (save ke Shared Preferences)
  - Detail: Alamat, jam operasional

**Database**:
- SQLite table `pickup_locations`
- Fields: name, address, latitude, longitude, phone_number, operational_start, operational_end, is_active

**Shared Preferences**:
- `selected_pickup_location_id`: ID lokasi yang dipilih user
- `default_pickup_time_start`: Jam mulai default
- `default_pickup_time_end`: Jam selesai default

---

### 3. **Pantau Status Penjemputan** ✅
**File**: `lib/screens/pickup_tracking_screen.dart`

**Fitur**:
- Menampilkan semua limbah yang sedang dalam status penjemputan
- Kartu tracking untuk setiap item dengan informasi:
  - Kategori limbah & berat
  - **Status real-time** dengan warna dan icon:
    - 🟠 Menunggu Penjemput (pending)
    - 🟢 Sudah Diklaim (claimed)
    - 🔵 Sedang Dijemput (in_transit)
    - ✅ Selesai (completed)
    - ❌ Dibatalkan (cancelled)
  - Deskripsi limbah
  - Tanggal & waktu input
  - Info driver (jika tersedia)
  - Info penyerap (jika sudah diklaim)

**Database**:
- SQLite table `pickup_status`
- Tracking history untuk setiap waste item
- Fields: waste_item_id, status, claimed_by, driver_name, driver_phone, tracking_url, etc.

**Fitur Tambahan**:
- Tombol "Batalkan" untuk status pending
- Link ke tracking (jika tersedia)

---

## 🗄️ Database Implementation

### SQLite Tables

```sql
-- Table 1: Waste Items (Limbah)
CREATE TABLE waste_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  category TEXT NOT NULL,          -- 'Sisa Makanan Matang' atau 'Potongan Sayur Mentah'
  weight_kg REAL NOT NULL,         -- Estimasi berat dalam kg
  description TEXT NOT NULL,       -- Detail limbah
  image_path TEXT,                 -- Foto limbah (opsional)
  created_at TEXT NOT NULL,        -- ISO8601 timestamp
  is_listed INTEGER NOT NULL       -- 0 = draft, 1 = listed untuk penjemputan
)

-- Table 2: Pickup Locations (Lokasi Jemput)
CREATE TABLE pickup_locations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,              -- Nama lokasi (Dapur Utama, dll)
  address TEXT NOT NULL,           -- Alamat lengkap
  latitude REAL NOT NULL,          -- Koordinat GPS
  longitude REAL NOT NULL,         -- Koordinat GPS
  phone_number TEXT NOT NULL,      -- No telepon
  operational_start TEXT NOT NULL, -- Format HH:mm (08:00)
  operational_end TEXT NOT NULL,   -- Format HH:mm (17:00)
  is_active INTEGER NOT NULL       -- 1 = aktif, 0 = tidak aktif
)

-- Table 3: Pickup Status (Status Penjemputan)
CREATE TABLE pickup_status (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  waste_item_id INTEGER NOT NULL,  -- FK ke waste_items
  status TEXT NOT NULL,            -- pending, claimed, in_transit, completed, cancelled
  claimed_by TEXT,                 -- Nama organisasi penyerap
  created_at TEXT NOT NULL,        -- Kapan dibuat
  updated_at TEXT,                 -- Update terakhir
  tracking_url TEXT,               -- URL untuk tracking armada
  driver_name TEXT,                -- Nama driver penjemput
  driver_phone TEXT,               -- Telepon driver
  FOREIGN KEY (waste_item_id) REFERENCES waste_items(id)
)
```

---

## 💾 Shared Preferences Implementation

| Key | Value Type | Keterangan |
|-----|-----------|-----------|
| `user_id` | String | ID user yang login |
| `user_name` | String | Nama user |
| `user_email` | String | Email user |
| `user_phone` | String | Nomor telepon user |
| `selected_pickup_location_id` | Int | ID lokasi yang dipilih user |
| `default_pickup_time_start` | String | Jam operasional mulai (default: 08:00) |
| `default_pickup_time_end` | String | Jam operasional selesai (default: 17:00) |
| `notifications_enabled` | Bool | Notifikasi aktif/tidak (default: true) |
| `last_login` | String | ISO8601 timestamp login terakhir |

---

## 📁 Struktur File yang Dibuat

```
lib/
├── models/
│   ├── waste_item.dart           # Model data limbah
│   ├── pickup_location.dart      # Model lokasi penjemputan
│   └── pickup_status.dart        # Model status penjemputan
├── database/
│   └── database_helper.dart      # SQLite database operations
├── helpers/
│   └── preferences_helper.dart   # Shared Preferences operations
└── screens/
    ├── input_waste_screen.dart   # Form input limbah
    ├── set_location_schedule_screen.dart  # Set lokasi & jadwal
    └── pickup_tracking_screen.dart  # Pantau status penjemputan
```

---

## 🔧 Tech Stack

- **Database**: SQLite (sqflite package)
- **Local Storage**: Shared Preferences
- **UI Framework**: Flutter Material Design
- **State Management**: StatefulWidget + FutureBuilder

---

## 📦 Dependencies Tambahan

```yaml
dependencies:
  sqflite: ^2.3.0        # SQLite database
  path: ^1.8.3           # Path utilities untuk database
  shared_preferences: ^2.2.2  # Local preferences storage
```

**Install dependencies:**
```bash
flutter pub get
```

---

## ✅ Requirements Checklist

- ✅ **SQLite Implementation**: DatabaseHelper dengan 3 tables
- ✅ **Shared Preferences**: PreferencesHelper untuk user preferences
- ✅ **Input Data Limbah**: Form dengan validasi & simpan ke database
- ✅ **Set Lokasi & Jadwal**: Form dengan time picker & dropdown
- ✅ **Pantau Status**: Real-time tracking dengan status colors
- ✅ **Data Persistence**: Semua data tersimpan di database
- ✅ **User Preferences**: Lokasi default & waktu operasional di preferences

---

## 🚀 Cara Testing

### 1. Test Input Limbah
- Buka app
- Navigasi ke "Input Data Limbah"
- Isi form dengan data limbah
- Klik "Simpan Data Limbah"
- Cek database (akan tersimpan di SQLite)

### 2. Test Set Lokasi & Jadwal
- Buka "Set Lokasi & Jadwal"
- Tab 1: Tambah lokasi baru (nama, alamat, jam operasional)
- Klik "Simpan Lokasi & Jadwal"
- Tab 2: Lihat daftar lokasi tersimpan
- Pilih lokasi untuk set sebagai default (akan tersimpan di SharedPreferences)

### 3. Test Status Tracking
- Buka "Pantau Status Penjemputan"
- Lihat daftar limbah yang di-listing
- Cek status real-time untuk setiap item
- Klik "Batalkan" untuk mengubah status

---

## 📝 Catatan untuk Dosen

### Database Implementation
- Menggunakan SQLite dengan proper schema & relationships
- Sudah implementasikan foreign keys untuk integrity
- CRUD operations lengkap di DatabaseHelper

### Shared Preferences Implementation  
- Menyimpan user preferences (lokasi default, jadwal)
- Cache untuk data user session
- Sinistem login tracking (last_login)

### Code Quality
- Model-based architecture untuk data consistency
- Helper classes untuk database & preferences
- Error handling & validation pada semua form
- Async/await patterns untuk database operations

---

## 🎓 Assessment Compliance

✅ **Mata Kuliah**: Pemrograman Perangkat Bergerak Lanjut  
✅ **Assessment 2**: Demo & Tes Coding  
✅ **Requirements**:
- SQLite Database: ✅
- Shared Preferences: ✅
- Project Theme: Manajemen Distribusi Limbah Organik ✅

---

**Terakhir diupdate**: 31 Mei 2026
