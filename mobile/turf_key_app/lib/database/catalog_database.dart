import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
class CatalogDatabase {
  CatalogDatabase._();
  static final instance = CatalogDatabase._();
  Database? _db;
  Future<Database> get database async {
    if (_db != null) return _db!;
    final dir = await getDatabasesPath();
    _db = await openDatabase(join(dir,'turf_key_system.db'),version:1,onCreate:(db,version) async {
      await db.execute("CREATE TABLE catalog_items (id TEXT PRIMARY KEY, manufacturer_id TEXT NOT NULL, family TEXT NOT NULL, reference TEXT NOT NULL, category TEXT NOT NULL, active INTEGER NOT NULL DEFAULT 1)");
      await db.execute("CREATE TABLE app_metadata (key TEXT PRIMARY KEY, value TEXT NOT NULL)");
      await db.insert('app_metadata',{'key':'database_version','value':'1.0.0'});
    });
    return _db!;
  }
}
