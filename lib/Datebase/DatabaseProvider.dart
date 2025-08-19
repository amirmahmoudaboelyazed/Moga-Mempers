
import 'Datebase/datebase.dart';

class DatabaseProvider {
  static AppDatabase? _database;

  static Future<AppDatabase> get database async {
    if (_database == null) {
      _database = await $FloorAppDatabase
          .databaseBuilder('app_database.db')
          .build();
    }
    return _database!;
  }

  // لو حابب تعمل reset للـ DB
  static Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
