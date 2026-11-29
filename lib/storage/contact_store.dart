import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../services/bastion_node_vault.dart';
import 'contact_database.dart';

/// SQLite-backed node encounter store.
///
/// Replaces direct SharedPreferences JSON blobs for record and annotation
/// persistence.  On first open it migrates any existing SharedPreferences
/// data, then sets itself as the active instance so the vault picks it up
/// without further configuration.
class ContactStore {
  ContactStore._(this._db);

  final ContactDatabase _db;

  static ContactStore? _instance;

  static ContactStore? get instance => _instance;

  static bool get isOpen => _instance != null;

  static Future<void> open({
    ContactDatabase? database,
    SharedPreferencesAsync? prefs,
    DatabaseFactory? factory,
    String? path,
  }) async {
    final db = database ??
        await ContactDatabase.open(factory: factory, path: path);
    final store = ContactStore._(db);
    _instance = store;
    await store._migrateFromPrefs(prefs ?? SharedPreferencesAsync());
  }

  static const _migratedPref = 'bastion.nodevault.sqflite.migrated';

  Future<void> _migrateFromPrefs(SharedPreferencesAsync prefs) async {
    try {
      if (await prefs.getBool(_migratedPref) == true) return;
    } catch (_) {
      return;
    }
    final Set<String> keys;
    try {
      keys = await prefs.getKeys();
    } catch (_) {
      return;
    }
    final radioKeys = keys.where((k) =>
        k.startsWith('bastion.nodevault.v2.radio.') ||
        k == BastionNodeVault.legacyKey);
    for (final key in radioKeys) {
      try {
        final raw = await prefs.getString(key);
        if (raw == null) continue;
        final decoded = jsonDecode(raw);
        if (decoded is! List) continue;
        final records = <BastionNodeRecord>[];
        for (final item in decoded) {
          try {
            records.add(
              BastionNodeRecord.fromJson(Map<String, Object?>.from(item as Map)),
            );
          } catch (_) {}
        }
        if (records.isEmpty) continue;
        final radioHex = key == BastionNodeVault.legacyKey
            ? 'legacy'
            : key.substring('bastion.nodevault.v2.radio.'.length);
        await _db.saveRecords(radioHex, records);
      } catch (e) {
        debugPrint('ContactStore: could not migrate $key: $e');
      }
    }
    try {
      final raw = await prefs.getString(BastionNodeVault.annotationsKey);
      if (raw != null) {
        final decoded = jsonDecode(raw);
        if (decoded is Map) {
          final annotations = <int, ({bool favorite, String note})>{};
          decoded.forEach((k, v) {
            final num = int.tryParse('$k');
            if (num != null && v is Map) {
              annotations[num] = (
                favorite: v['favorite'] == true,
                note: v['note'] as String? ?? '',
              );
            }
          });
          if (annotations.isNotEmpty) await _db.saveAnnotations(annotations);
        }
      }
    } catch (e) {
      debugPrint('ContactStore: could not migrate annotations: $e');
    }
    try {
      await prefs.setBool(_migratedPref, true);
    } catch (_) {}
  }

  Future<Map<int, BastionNodeRecord>?> readRecords(String radioHex) async {
    try {
      return await _db.loadRecords(radioHex);
    } catch (_) {
      return null;
    }
  }

  Future<bool> writeRecords(
    String radioHex,
    Iterable<BastionNodeRecord> records,
  ) =>
      _db.saveRecords(radioHex, records);

  Future<Map<int, ({bool favorite, String note})>?> readAnnotations() async {
    try {
      return await _db.loadAnnotations();
    } catch (_) {
      return null;
    }
  }

  Future<bool> writeAnnotations(
    Map<int, ({bool favorite, String note})> annotations,
  ) =>
      _db.saveAnnotations(annotations);
}
