
import 'Datebase/datebase.dart';
import 'dart:async'; // Added for Completer

class DatabaseProvider {
  static AppDatabase? _database;
  static bool _isInitializing = false;
  static final List<Completer<AppDatabase>> _waitingCompleters = [];

  static Future<AppDatabase> get database async {
    // If database is already initialized, return it
    if (_database != null) {
      return _database!;
    }

    // If database is being initialized, wait for it
    if (_isInitializing) {
      final completer = Completer<AppDatabase>();
      _waitingCompleters.add(completer);
      return completer.future;
    }

    // Start initialization
    _isInitializing = true;
    
    try {
      _database = await $FloorAppDatabase
          .databaseBuilder('app_database.db')
          .build();
      
      // Resolve all waiting completers
      for (final completer in _waitingCompleters) {
        completer.complete(_database!);
      }
      _waitingCompleters.clear();
      
      return _database!;
    } catch (e) {
      // print("Database initialization error: $e");
      _isInitializing = false;
      
      // Reject all waiting completers
      for (final completer in _waitingCompleters) {
        completer.completeError(e);
      }
      _waitingCompleters.clear();
      
      rethrow;
    } finally {
      _isInitializing = false;
    }
  }

  // Enhanced database reset with proper cleanup
  static Future<void> closeDatabase() async {
    try {
      if (_database != null) {
        await _database!.close();
        _database = null;
        // print("Database closed successfully");
      }
    } catch (e) {
      // print("Error closing database: $e");
    }
  }

  // Check if database is initialized
  static bool get isInitialized => _database != null;

  // Get database status
  static String get databaseStatus {
    if (_database == null) {
      return _isInitializing ? "Initializing" : "Not initialized";
    }
    return "Initialized";
  }
}
