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
  - **Status real-time** dengan warna dan icon
  - Deskripsi limbah
  - Tanggal & waktu input
  - Info driver (jika tersedia)
  - Info penyerap (jika sudah diklaim)

**Database**:
- SQLite table `pickup_status`
- Tracking history untuk setiap waste item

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

## 🎓 Assessment Compliance

✅ **Mata Kuliah**: Pemrograman Perangkat Bergerak Lanjut  
✅ **Assessment 2**: Demo & Tes Coding  
✅ **Requirements**:
- SQLite Database: ✅
- Shared Preferences: ✅
- Project Theme: Manajemen Distribusi Limbah Organik ✅

---

**Terakhir diupdate**: 31 Mei 2026
