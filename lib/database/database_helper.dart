import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:tubes_junkslab/models/waste_item.dart';
import 'package:tubes_junkslab/models/pickup_location.dart';
import 'package:tubes_junkslab/models/pickup_status.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      final dbPath = await getDatabasesPath();
      final String path = join(dbPath, 'junkslab.db');
      
      return await openDatabase(
        path,
        version: 2,
        onCreate: _onCreate,
       onUpgrade: (db, oldVersion, newVersion) async {
          // Logika jika aplikasi di-update dari versi 1 ke versi 2
          if (oldVersion < 2) {
            await db.execute('''
              CREATE TABLE users (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                identity TEXT NOT NULL UNIQUE,
                password TEXT NOT NULL,
                role TEXT NOT NULL,           
                created_at TEXT NOT NULL
              )
            ''');
          }
        },
      );
    } catch (e) {
      print('Error initializing database: $e');
      rethrow;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    // Tabel untuk data limbah
    await db.execute('''
      CREATE TABLE waste_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT NOT NULL,
        weight_kg REAL NOT NULL,
        description TEXT NOT NULL,
        image_path TEXT,
        created_at TEXT NOT NULL,
        is_listed INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // Tabel untuk lokasi penjemputan
    await db.execute('''
      CREATE TABLE pickup_locations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        address TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        phone_number TEXT NOT NULL,
        operational_start TEXT NOT NULL,
        operational_end TEXT NOT NULL,
        is_active INTEGER NOT NULL DEFAULT 1
      )
    ''');

    // Tabel untuk status penjemputan
    await db.execute('''
      CREATE TABLE pickup_status (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        waste_item_id INTEGER NOT NULL,
        status TEXT NOT NULL,
        claimed_by TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT,
        tracking_url TEXT,
        driver_name TEXT,
        driver_phone TEXT,
        FOREIGN KEY (waste_item_id) REFERENCES waste_items(id)
      )
    ''');

    // 1. Tambahkan baris kode ini di dalam fungsi _onCreate setelah tabel pickup_status
await db.execute('''
  CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    identity TEXT NOT NULL UNIQUE, -- Bisa berupa email atau nomor HP
    password TEXT NOT NULL,
    role TEXT NOT NULL,           -- 'Penyedia' atau 'Mitra'
    created_at TEXT NOT NULL
  )
''');
  }

 Future<List<Map<String, dynamic>>> getWasteHistoryWithStatus() async {
    final db = await database;
    
    // Menggunakan query SQL JOIN untuk menyatukan tabel waste_items dan pickup_status
    final List<Map<String, dynamic>> results = await db.rawQuery('''
      SELECT 
        w.id,
        w.category,
        w.weight_kg,
        w.description,
        w.created_at,
        w.is_listed,
        COALESCE(p.status, 'Menunggu') AS status 
      FROM waste_items w
      LEFT JOIN (
        SELECT waste_item_id, status 
        FROM pickup_status 
        GROUP BY waste_item_id 
        HAVING id = MAX(id)
      ) p ON w.id = p.waste_item_id
      ORDER BY w.created_at DESC
    ''');
    
    return results;
  }

Future<int> registerUser(String identity, String password, String role) async {
  final db = await database;
  try {
    return await db.insert('users', {
      'identity': identity.trim(),
      'password': password, 
      'role': role,
      'created_at': DateTime.now().toIso8601String(),
    });
  } catch (e) {
    print('Error register: $e');
    return -1; // Mengembalikan -1 jika identity sudah terdaftar (Unique Constraint Violate)
  }
}

Future<Map<String, dynamic>?> checkUserLogin(String identity, String password, String role) async {
  final db = await database;
  final List<Map<String, dynamic>> maps = await db.query(
    'users',
    where: 'identity = ? AND password = ? AND role = ?',
    whereArgs: [identity.trim(), password, role],
    limit: 1,
  );
  
  if (maps.isNotEmpty) {
    return maps.first;
  }
  return null;
}  
  Future<int> insertWasteItem(WasteItem item) async {
    final db = await database;
    return await db.insert('waste_items', item.toMap());
  }

  Future<List<WasteItem>> getAllWasteItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('waste_items');
    return List.generate(maps.length, (i) => WasteItem.fromMap(maps[i]));
  }

  Future<List<WasteItem>> getListedWasteItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('waste_items', where: 'is_listed = ?', whereArgs: [1]);
    return List.generate(maps.length, (i) => WasteItem.fromMap(maps[i]));
  }

  Future<WasteItem?> getWasteItemById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('waste_items', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      return WasteItem.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateWasteItem(WasteItem item) async {
    final db = await database;
    return await db.update('waste_items', item.toMap(), where: 'id = ?', whereArgs: [item.id]);
  }

  Future<int> deleteWasteItem(int id) async {
    final db = await database;
    return await db.delete('waste_items', where: 'id = ?', whereArgs: [id]);
  }

  // ========== PICKUP LOCATION OPERATIONS ==========

  Future<int> insertPickupLocation(PickupLocation location) async {
    final db = await database;
    return await db.insert('pickup_locations', location.toMap());
  }

  Future<List<PickupLocation>> getAllPickupLocations() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('pickup_locations');
    return List.generate(maps.length, (i) => PickupLocation.fromMap(maps[i]));
  }

  Future<List<PickupLocation>> getActivePickupLocations() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('pickup_locations', where: 'is_active = ?', whereArgs: [1]);
    return List.generate(maps.length, (i) => PickupLocation.fromMap(maps[i]));
  }

  Future<PickupLocation?> getPickupLocationById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('pickup_locations', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      return PickupLocation.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updatePickupLocation(PickupLocation location) async {
    final db = await database;
    return await db.update('pickup_locations', location.toMap(), 
        where: 'id = ?', whereArgs: [location.id]);
  }

  Future<int> deletePickupLocation(int id) async {
    final db = await database;
    return await db.delete('pickup_locations', where: 'id = ?', whereArgs: [id]);
  }

  // ========== PICKUP STATUS OPERATIONS ==========

  Future<int> insertPickupStatus(PickupStatus status) async {
    final db = await database;
    return await db.insert('pickup_status', status.toMap());
  }

  Future<List<PickupStatus>> getPickupStatusByWasteItemId(int wasteItemId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('pickup_status', 
            where: 'waste_item_id = ?', 
            whereArgs: [wasteItemId],
            orderBy: 'created_at DESC');
    return List.generate(maps.length, (i) => PickupStatus.fromMap(maps[i]));
  }

  Future<PickupStatus?> getLatestPickupStatus(int wasteItemId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('pickup_status', 
            where: 'waste_item_id = ?', 
            whereArgs: [wasteItemId],
            orderBy: 'created_at DESC',
            limit: 1);
    if (maps.isNotEmpty) {
      return PickupStatus.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updatePickupStatus(PickupStatus status) async {
    final db = await database;
    return await db.update('pickup_status', status.toMap(), 
        where: 'id = ?', whereArgs: [status.id]);
  }

  Future<void> closeDatabase() async {
    final db = await database;
    await db.close();
  }

 
}
