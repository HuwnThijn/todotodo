
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../provider/shared.dart';

class SqliteDatabase {
  late final Database _database;

  // Use a consistent table name that matches the foreign key in notes
  static final String _groupNotesTable = 'groups';
  static final String _notesTable = 'notes';

  static late final SqliteDatabase instance;

  SqliteDatabase() {
    instance = this;
    //_init();
  }

  Future<void> init() async {
    final dbPath = join(
      await getDatabasesPath(),
      '${Shared.instance.packageInfo.packageName}.db',
    );
    final database = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await _createTables(db);
      },
    );
    SqliteDatabase.instance._database = database;
    createTables();
  }

  void createTables() {
    _createTables(_database);
  }

  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_groupNotesTable (
        id INTEGER PRIMARY KEY,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      );
    ''');
    // Ensure a single group per day (created_at at start-of-day)
    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_groups_created_at
      ON $_groupNotesTable(created_at);
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_notesTable (
        id TEXT PRIMARY KEY,
        group_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        created_at INTEGER NOT NULL,
        updated_at INTEGER,
        color TEXT NOT NULL,
        date_reminder INTEGER NOT NULL,
        is_reminder_set INTEGER NOT NULL,
        reminder_option INTEGER NOT NULL,

        FOREIGN KEY (group_id) REFERENCES $_groupNotesTable(id) ON DELETE CASCADE
      );
    ''');
  }
}
