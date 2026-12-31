import 'dart:convert';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../screens/damage_log_screen.dart';

class DamageDatabase {
  DamageDatabase._();

  static final DamageDatabase instance = DamageDatabase._();

  static const _dbName = 'damageva.db';
  static const _dbVersion = 1;
  static const _table = 'damage_records';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, _dbName);
    _database = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            date TEXT NOT NULL,
            severity TEXT NOT NULL,
            status TEXT NOT NULL,
            location TEXT NOT NULL,
            description TEXT NOT NULL,
            category TEXT NOT NULL,
            photo_path TEXT,
            photo_paths TEXT NOT NULL
          )
        ''');
      },
    );
    return _database!;
  }

  Future<List<DamageRecord>> getAllRecords() async {
    final db = await database;
    final rows = await db.query(_table, orderBy: 'id DESC');
    return rows.map((row) {
      final rawPaths = row['photo_paths'] as String? ?? '[]';
      final decoded = (jsonDecode(rawPaths) as List<dynamic>)
          .map((e) => e.toString())
          .toList();
      return DamageRecord(
        id: row['id'] as int?,
        title: row['title'] as String,
        date: row['date'] as String,
        severity: row['severity'] as String,
        status: row['status'] as String,
        location: row['location'] as String,
        description: row['description'] as String? ?? '',
        category: row['category'] as String? ?? 'Structural',
        photoPath: row['photo_path'] as String?,
        photoPaths: decoded,
      );
    }).toList();
  }

  Future<DamageRecord> insertRecord(DamageRecord record) async {
    final db = await database;
    final id = await db.insert(_table, {
      'title': record.title,
      'date': record.date,
      'severity': record.severity,
      'status': record.status,
      'location': record.location,
      'description': record.description,
      'category': record.category,
      'photo_path': record.photoPath,
      'photo_paths': jsonEncode(record.photoPaths),
    });
    return DamageRecord(
      id: id,
      title: record.title,
      date: record.date,
      severity: record.severity,
      status: record.status,
      location: record.location,
      description: record.description,
      category: record.category,
      photoPath: record.photoPath,
      photoPaths: record.photoPaths,
    );
  }

  Future<void> updateRecord(DamageRecord record) async {
    if (record.id == null) return;
    final db = await database;
    await db.update(
      _table,
      {
        'title': record.title,
        'date': record.date,
        'severity': record.severity,
        'status': record.status,
        'location': record.location,
        'description': record.description,
        'category': record.category,
        'photo_path': record.photoPath,
        'photo_paths': jsonEncode(record.photoPaths),
      },
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<void> deleteRecord(int id) async {
    final db = await database;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
