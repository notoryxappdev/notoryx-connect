import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart'
    show databaseFactoryFfi, sqfliteFfiInit;

import '../services/bastion_node_vault.dart';
import '../services/bastion_sqlite_guard.dart';

/// SQLite-backed persistence for node encounter records and annotations.
///
/// Schema version 1:
///   node_records (radio, num) — encounter history per connected radio.
///   annotations (num)        — favorites and notes, shared across radios.
class ContactDatabase {
  ContactDatabase._(this._db);

  final Database _db;

  Database get database => _db;

  static Future<ContactDatabase> open({
    DatabaseFactory? factory,
    String? path,
  }) async {
    if (!kIsWeb && Platform.isWindows) sqfliteFfiInit();
    final df = factory ??
        (!kIsWeb && Platform.isWindows ? databaseFactoryFfi : databaseFactory);
    final dbPath = path ?? '${await df.getDatabasesPath()}/contacts.db';
    final result = await openCheckedDatabase(
      factory: df,
      path: dbPath,
      open: _openDb,
      databaseOf: (d) => d,
    );
    return ContactDatabase._(result.value);
  }

  static Future<Database> _openDb(DatabaseFactory factory, String path) =>
      factory.openDatabase(
        path,
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: (db, _) => _createSchema(db),
        ),
      );

  static Future<void> _createSchema(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS node_records (
        radio      TEXT    NOT NULL,
        num        INTEGER NOT NULL,
        id         TEXT,
        long_name  TEXT,
        short_name TEXT,
        hardware   INTEGER,
        first_seen INTEGER NOT NULL,
        last_seen  INTEGER NOT NULL,
        encounters INTEGER NOT NULL,
        latitude   REAL,
        longitude  REAL,
        pos_time   INTEGER,
        PRIMARY KEY (radio, num)
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS annotations (
        num      INTEGER PRIMARY KEY,
        favorite INTEGER NOT NULL DEFAULT 0,
        note     TEXT    NOT NULL DEFAULT ''
      )
    ''');
  }

  Future<Map<int, BastionNodeRecord>> loadRecords(String radioHex) async {
    final rows = await _db.query(
      'node_records',
      where: 'radio = ?',
      whereArgs: [radioHex],
    );
    final result = <int, BastionNodeRecord>{};
    for (final row in rows) {
      try {
        final r = _rowToRecord(row);
        result[r.num] = r;
      } catch (_) {}
    }
    return result;
  }

  Future<bool> saveRecords(
    String radioHex,
    Iterable<BastionNodeRecord> records,
  ) async {
    try {
      await _db.transaction((txn) async {
        await txn.delete(
          'node_records',
          where: 'radio = ?',
          whereArgs: [radioHex],
        );
        final batch = txn.batch();
        for (final r in records) {
          batch.insert('node_records', _recordToRow(radioHex, r));
        }
        await batch.commit(noResult: true);
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<Map<int, ({bool favorite, String note})>> loadAnnotations() async {
    final rows = await _db.query('annotations');
    final result = <int, ({bool favorite, String note})>{};
    for (final row in rows) {
      result[row['num']! as int] = (
        favorite: (row['favorite'] as int) != 0,
        note: row['note'] as String,
      );
    }
    return result;
  }

  Future<bool> saveAnnotations(
    Map<int, ({bool favorite, String note})> annotations,
  ) async {
    try {
      await _db.transaction((txn) async {
        await txn.delete('annotations');
        final batch = txn.batch();
        for (final e in annotations.entries) {
          if (!e.value.favorite && e.value.note.isEmpty) continue;
          batch.insert('annotations', {
            'num': e.key,
            'favorite': e.value.favorite ? 1 : 0,
            'note': e.value.note,
          });
        }
        await batch.commit(noResult: true);
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> close() => _db.close();

  static Map<String, Object?> _recordToRow(
    String radio,
    BastionNodeRecord r,
  ) =>
      {
        'radio': radio,
        'num': r.num,
        'id': r.id,
        'long_name': r.longName,
        'short_name': r.shortName,
        'hardware': r.hardwareModel,
        'first_seen': r.firstSeen.millisecondsSinceEpoch,
        'last_seen': r.lastSeen.millisecondsSinceEpoch,
        'encounters': r.encounters,
        'latitude': r.latitude,
        'longitude': r.longitude,
        'pos_time': r.positionTime?.millisecondsSinceEpoch,
      };

  static BastionNodeRecord _rowToRecord(Map<String, Object?> row) =>
      BastionNodeRecord(
        num: row['num']! as int,
        id: row['id'] as String?,
        longName: row['long_name'] as String?,
        shortName: row['short_name'] as String?,
        hardwareModel: row['hardware'] as int?,
        firstSeen: DateTime.fromMillisecondsSinceEpoch(
          row['first_seen']! as int,
        ).toLocal(),
        lastSeen: DateTime.fromMillisecondsSinceEpoch(
          row['last_seen']! as int,
        ).toLocal(),
        encounters: row['encounters']! as int,
        latitude: row['latitude'] as double?,
        longitude: row['longitude'] as double?,
        positionTime: row['pos_time'] == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(
                row['pos_time']! as int,
              ).toLocal(),
      );
}
