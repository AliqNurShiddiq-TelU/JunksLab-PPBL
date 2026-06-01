# 🔧 Setup & Testing Guide - Assessment 2 Features

## Prerequisites

Pastikan sudah install:
- Flutter SDK >= 3.11.5
- Dart >= 3.11.5
- IDE (VS Code atau Android Studio)

---

## ⚙️ Installation Steps

### 1. Update Dependencies
```bash
cd tubes_junkslab
flutter pub get
```

Ini akan install:
- `sqflite: ^2.3.0` - SQLite database
- `path: ^1.8.3` - Path utilities
- `shared_preferences: ^2.2.2` - Local storage

### 2. Initialize Shared Preferences di main.dart

Update `lib/main.dart`:
```dart
import 'package:tubes_junkslab/helpers/preferences_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize SharedPreferences
  await PreferencesHelper().init();
  
  runApp(const JunksLabApp());
}
```

### 3. Update Routes di main.dart

Tambah routes baru:
```dart
routes: {
  '/login': (context) => const LoginScreen(),
  '/dashboard': (context) => const DashboardScreen(),
  '/riwayat': (context) => const RiwayatScreen(),
  '/wallet': (context) => const WalletScreen(),
  '/input-waste': (context) => const InputWasteScreen(),           // NEW
  '/set-location': (context) => const SetLocationScheduleScreen(),  // NEW
  '/tracking': (context) => const PickupTrackingScreen(),           // NEW
},
```

### 4. Import Screens di main.dart

Tambah imports:
```dart
import 'package:tubes_junkslab/screens/input_waste_screen.dart';
import 'package:tubes_junkslab/screens/set_location_schedule_screen.dart';
import 'package:tubes_junkslab/screens/pickup_tracking_screen.dart';
```

---

## 🧪 Testing Scenarios

### Scenario 1: Input Data Limbah

**Objective**: Test SQLite database untuk waste items

**Steps**:
1. Run app: `flutter run -d chrome`
2. Login dengan akun apapun
3. Navigate ke `InputWasteScreen` (bisa dari menu atau URL)
4. Fill form:
   - Kategori: "Sisa Makanan Matang"
   - Berat: "2.5"
   - Deskripsi: "Sisa nasi dan lauk dari restoran"
5. Click "Simpan Data Limbah"
6. Verify: Muncul SnackBar "Data limbah berhasil disimpan!"

**Expected Database Entry**:
```json
{
  "id": 1,
  "category": "Sisa Makanan Matang",
  "weight_kg": 2.5,
  "description": "Sisa nasi dan lauk dari restoran",
  "image_path": null,
  "created_at": "2026-05-31T14:30:00.000Z",
  "is_listed": 0
}
```

**Edge Cases**:
- ❌ Leave berat kosong → "Berat harus diisi"
- ❌ Input berat = "0" → "Berat harus lebih dari 0"
- ❌ Input berat = "abc" → "Masukkan angka yang valid"
- ❌ Deskripsi < 10 karakter → "Deskripsi minimal 10 karakter"

---

### Scenario 2: Set Lokasi & Jadwal

**Objective**: Test Shared Preferences & SQLite untuk locations

**Part A: Tambah Lokasi Baru**
1. Navigate ke `SetLocationScheduleScreen`
2. Stay di Tab 1 "Tambah Lokasi Baru"
3. Fill form:
   - Nama: "Dapur Utama Restoran ABC"
   - Alamat: "Jl. Sudirman No. 123, Jakarta Pusat"
   - Telepon: "021-1234567"
   - Jam Mulai: Click → Select 08:00
   - Jam Selesai: Click → Select 17:00
4. Click "Simpan Lokasi & Jadwal"
5. Verify: SnackBar "Lokasi dan jadwal berhasil disimpan!"

**Expected Database Entry**:
```json
{
  "id": 1,
  "name": "Dapur Utama Restoran ABC",
  "address": "Jl. Sudirman No. 123, Jakarta Pusat",
  "latitude": -6.2088,
  "longitude": 106.6753,
  "phone_number": "021-1234567",
  "operational_start": "08:00",
  "operational_end": "17:00",
  "is_active": 1
}
```

**Expected SharedPreferences Entry**:
```
selected_pickup_location_id = 1
```

**Part B: Lihat Lokasi Tersimpan**
1. Click Tab 2 "Lokasi Tersimpan"
2. Verify: Lokasi "Dapur Utama Restoran ABC" tampil di list
3. Click lokasi → Muncul SnackBar "Dapur Utama Restoran ABC dipilih sebagai lokasi default"
4. Verify: SharedPreferences update dengan location ID

**Edge Cases**:
- ❌ Nama kosong → "Nama lokasi harus diisi"
- ❌ Alamat kosong → "Alamat harus diisi"
- ❌ Telepon kosong → "Nomor telepon harus diisi"

---

### Scenario 3: Pantau Status Penjemputan

**Objective**: Test tracking & status display

**Setup** (sebelum testing):
- Pastikan sudah punya waste items di database (dari Scenario 1)
- Insert mock status ke database:
```sql
INSERT INTO pickup_status (waste_item_id, status, claimed_by, created_at, driver_name, driver_phone)
VALUES (1, 'pending', NULL, datetime('now'), NULL, NULL);
```

**Steps**:
1. Navigate ke `PickupTrackingScreen`
2. Verify: Daftar limbah yang sedang dipantau muncul
3. Setiap item menampilkan:
   - ✅ Kategori & berat
   - ✅ Status dengan warna (Menunggu Penjemput = 🟠)
   - ✅ Deskripsi limbah
   - ✅ Tanggal input
   - ✅ Tombol "Batalkan"

**Change Status** (manual di database):
```sql
UPDATE pickup_status 
SET status = 'claimed', claimed_by = 'PT Sampah Hijau'
WHERE waste_item_id = 1;
```

Refresh screen → Status berubah menjadi "Sudah Diklaim" (🟢)

**Status Colors Test**:
| Status | Color | Icon |
|--------|-------|------|
| pending | 🟠 Orange | schedule |
| claimed | 🟢 Green | check_circle |
| in_transit | 🔵 Blue | local_shipping |
| completed | ✅ Green | done_all |
| cancelled | ❌ Red | cancel |

---

## 🗄️ Database Verification

### Check SQLite Database

**Using sqlite3 CLI** (jika available):
```bash
sqlite3 /path/to/junkslab.db
```

**View all tables**:
```sql
.tables
```

**Query waste items**:
```sql
SELECT * FROM waste_items;
```

**Query pickup locations**:
```sql
SELECT * FROM pickup_locations;
```

**Query pickup status**:
```sql
SELECT * FROM pickup_status;
```

---

## 💾 Shared Preferences Verification

### Check Stored Preferences

Dapat di-check melalui code:
```dart
PreferencesHelper prefs = PreferencesHelper();
await prefs.init();

print('User ID: ${prefs.getUserId()}');
print('Selected Location: ${prefs.getSelectedPickupLocationId()}');
print('Is Logged In: ${prefs.isUserLoggedIn()}');
```

Atau gunakan package `shared_preferences_debugger` untuk UI:
```bash
flutter pub add shared_preferences_debugger
```

---

## ✅ Testing Checklist

### Database Operations
- [ ] ✅ Create waste item → berhasil simpan
- [ ] ✅ Read waste items → retrieve dari database
- [ ] ✅ Update waste item → status berubah
- [ ] ✅ Delete waste item → remove dari database
- [ ] ✅ Foreign key constraint bekerja
- [ ] ✅ Timestamp auto-generate

### Shared Preferences
- [ ] ✅ Set user ID → tersimpan
- [ ] ✅ Read user ID → retrieve dengan benar
- [ ] ✅ Set selected location → tersimpan
- [ ] ✅ Read selected location → retrieve dengan benar
- [ ] ✅ Clear preferences → semua data hilang
- [ ] ✅ Data persist setelah app restart

### UI/UX
- [ ] ✅ Form validation berfungsi
- [ ] ✅ Error messages jelas
- [ ] ✅ Success feedback ditampilkan
- [ ] ✅ Loading state visible
- [ ] ✅ Tab switching lancar
- [ ] ✅ Time picker berfungsi
- [ ] ✅ Dropdown filtering works

### Data Flow
- [ ] ✅ Input → Validation → Save → Display
- [ ] ✅ Database query → Model mapping → UI render
- [ ] ✅ Preferences read → Default values applied
- [ ] ✅ Status update reflected in tracking

---

## 🐛 Troubleshooting

### Error: "sqlite_error: no such table: waste_items"
**Solution**: Database belum ter-initialize. Cek:
```dart
// Dalam main() sebelum runApp()
await DatabaseHelper().database;  // Force initialization
```

### Error: "Shared Preferences tidak ada data"
**Solution**: Init preferences di awal app:
```dart
await PreferencesHelper().init();
```

### Error: "Foreign key constraint failed"
**Solution**: Pastikan waste_item_id valid sebelum insert ke pickup_status:
```dart
// Cek waste_item ada
final wasteItem = await db.getWasteItemById(wasteItemId);
if (wasteItem != null) {
  // Insert status
}
```

### Build Error: "Package sqflite not found"
**Solution**:
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

---

## 📱 Demo Flow (untuk presentation)

1. **Login** → Dashboard
2. Klik "Input Limbah" → InputWasteScreen
   - Isi data limbah
   - Simpan → Show SnackBar
3. Klik "Set Lokasi" → SetLocationScheduleScreen
   - Tab 1: Tambah lokasi baru
   - Simpan → Show SnackBar
   - Tab 2: Lihat lokasi tersimpan & pilih default
4. Klik "Pantau Status" → PickupTrackingScreen
   - Show all waste items dengan status
   - Highlight color-coded status
5. Database check
   - Show SQLite tables dengan data
   - Show Shared Preferences values

---

## 📊 Performance Metrics

**Expected Performance**:
- Form submit time: < 500ms
- Database query time: < 200ms (untuk 100 items)
- SharedPreferences read: < 50ms
- Screen transition: < 300ms

**Optimization Tips**:
- Use pagination jika items > 1000
- Add database indexing untuk frequently queried columns
- Cache SharedPreferences values di memory

---

## 🎓 Assessment Submission

### Files to Submit
1. ✅ Source code (GitHub atau ZIP)
2. ✅ `ASSESSMENT_2_DOCUMENTATION.md` - Feature documentation
3. ✅ `FEATURE_MAPPING.md` - Feature checklist
4. ✅ Database schema diagram (optional)
5. ✅ Screenshots/Video demo (optional)

### Code Quality Checklist
- [ ] Code readable & well-commented
- [ ] Error handling implemented
- [ ] No hardcoded values
- [ ] Proper naming conventions
- [ ] DRY principle applied

---

**Last Updated**: 31 Mei 2026  
**Status**: Ready for Assessment 2 Demo & Testing
