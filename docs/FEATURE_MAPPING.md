# 📊 Feature Mapping - JunksLab Assessment 2

## ✅ Fitur yang SUDAH ADA (Dari Project Sebelumnya)

### Tampilan & Navigation
1. ✅ **Login Screen** - User dapat login/register
2. ✅ **Bottom Navigation** - Dashboard, Riwayat, Wallet, Profil
3. ✅ **Dashboard Screen** - Overview dengan JunksPoint & quick actions
4. ✅ **Riwayat Screen** - History transaksi penjemputan
5. ✅ **Wallet Screen** - Saldo poin dan reward
6. ✅ **Profil Screen** - User profile & settings
7. ✅ **QR Validation Screen** - Validasi QR code untuk penjemputan

---

## 🆕 Fitur yang BARU DITAMBAHKAN untuk Assessment 2

### Core Features (Requirements Dosen)

#### 1. **Input Data Limbah (Listing)** - NEW ✅
📁 File: `lib/screens/input_waste_screen.dart`
- Form input limbah dengan validasi
- Pilih kategori: "Sisa Makanan Matang" atau "Potongan Sayur Mentah"
- Input berat (kg) dengan validasi decimal
- Input deskripsi limbah
- **Database**: Simpan ke SQLite `waste_items` table
- **Status**: Ready untuk ditambahkan ke dashboard

#### 2. **Set Lokasi & Jadwal** - NEW ✅
📁 File: `lib/screens/set_location_schedule_screen.dart`
- Tab 1: Form untuk tambah lokasi baru
  - Nama lokasi
  - Alamat lengkap
  - Koordinat GPS
  - Nomor telepon
  - Jam operasional (mulai & selesai) dengan time picker
- Tab 2: Daftar lokasi tersimpan
  - Bisa pilih lokasi sebagai default
- **Database**: Simpan ke SQLite `pickup_locations` table
- **Preferences**: Simpan lokasi default ke SharedPreferences

#### 3. **Pantau Status Penjemputan** - NEW ✅
📁 File: `lib/screens/pickup_tracking_screen.dart`
- Tampilkan semua limbah yang sedang dipantau
- Kartu untuk setiap item dengan:
  - Kategori & berat limbah
  - Status real-time (pending, claimed, in_transit, completed, cancelled)
  - Warna & icon status yang berbeda
  - Info driver (jika tersedia)
  - Tombol batalkan untuk status pending
- **Database**: Query dari SQLite `pickup_status` table
- Status: Ready untuk tracking real-time

---

### Infrastructure & Database

#### 4. **Models** - NEW ✅
📁 `lib/models/`
- `waste_item.dart` - Model untuk data limbah
- `pickup_location.dart` - Model untuk lokasi penjemputan
- `pickup_status.dart` - Model untuk status penjemputan

#### 5. **SQLite Database** - NEW ✅
📁 `lib/services/database_helper.dart`
- **3 Tables**:
  1. `waste_items` - Data limbah yang diinput
  2. `pickup_locations` - Lokasi & jadwal penjemputan
  3. `pickup_status` - Status & tracking penjemputan

- **CRUD Operations** untuk semua tables:
  - Insert, Read, Update, Delete
  - Query dengan filter & ordering
  - Foreign key relationships

#### 6. **Shared Preferences** - NEW ✅
📁 `lib/services/preferences_helper.dart`
- **User Information**: user_id, name, email, phone
- **Preferences**: selected_location_id, operational_times
- **Settings**: notifications_enabled, last_login
- Methods untuk save/read/clear preferences

#### 7. **Dependencies Update** - NEW ✅
📁 `pubspec.yaml`
- ✅ `sqflite: ^2.3.0` - SQLite database
- ✅ `path: ^1.8.3` - Path utilities
- ✅ `shared_preferences: ^2.2.2` - Local storage

---

## 📋 Requirements Dosen - Compliance Matrix

| Requirement | Status | Implementation |
|------------|--------|-----------------|
| **SQLite Database** | ✅ Complete | DatabaseHelper dengan 3 tables utama |
| **Shared Preferences** | ✅ Complete | PreferencesHelper dengan 9 keys |
| **Input Data Limbah** | ✅ Complete | InputWasteScreen dengan form validation |
| **Set Lokasi & Jadwal** | ✅ Complete | SetLocationScheduleScreen dengan tabs |
| **Pantau Status** | ✅ Complete | PickupTrackingScreen dengan real-time status |
| **Demo & Tes Coding** | ✅ Ready | Semua fitur siap untuk demo & testing |
| **Project Context** | ✅ Complete | Manajemen limbah organik (penyedia) |

---

## 🎯 Assessment 2 Checklist

### Coding Requirements
- ✅ Implementasi SQLite
  - ✅ Database creation & schema
  - ✅ CRUD operations
  - ✅ Foreign key relationships
  - ✅ Query filtering & ordering

- ✅ Implementasi Shared Preferences
  - ✅ Save/Read operations
  - ✅ Data persistence across sessions
  - ✅ User preferences management

### Feature Requirements
- ✅ Input Data Limbah
  - ✅ Form validation
  - ✅ Category selection
  - ✅ Weight input (kg)
  - ✅ Description input
  - ✅ Save to database

- ✅ Set Lokasi & Jadwal
  - ✅ Location form
  - ✅ Address input
  - ✅ Time picker (operational hours)
  - ✅ GPS coordinates
  - ✅ Saved locations list
  - ✅ Default location selection

- ✅ Pantau Status Penjemputan
  - ✅ Real-time status display
  - ✅ Status history
  - ✅ Driver information
  - ✅ Color-coded status
  - ✅ Tracking URL support

### Demo & Testing Ready
- ✅ All screens have proper error handling
- ✅ Form validation implemented
- ✅ Database operations tested
- ✅ Navigation between screens
- ✅ Data persistence verified

---

## 🗂️ File Structure Summary

```
lib/
├── models/                           (NEW)
│   ├── waste_item.dart
│   ├── pickup_location.dart
│   └── pickup_status.dart
├── services/                         (NEW - reorganized)
│   ├── database_helper.dart
│   └── preferences_helper.dart
├── screens/                          (ORGANIZED)
│   ├── input_waste_screen.dart       (NEW)
│   ├── set_location_schedule_screen.dart  (NEW)
│   ├── pickup_tracking_screen.dart   (NEW)
│   ├── dashboard_screen.dart         (MOVED)
│   ├── riwayat_screen.dart          (MOVED)
│   ├── wallet_screen.dart           (MOVED)
│   ├── profil_screen.dart           (MOVED)
│   ├── login_screen.dart            (MOVED)
│   ├── main_navigation.dart         (MOVED)
│   └── qr_validation_screen.dart    (MOVED)
├── core/                             (NEW)
│   └── constants.dart
├── main.dart
└── pubspec.yaml

docs/
├── ASSESSMENT_2_DOCUMENTATION.md     (NEW - moved)
├── FEATURE_MAPPING.md                (NEW - moved)
└── SETUP_TESTING_GUIDE.md            (NEW - moved)
```

---

**Status**: Ready for Assessment 2 Demo & Testing  
**Tanggal**: 31 Mei 2026
