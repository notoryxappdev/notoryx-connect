import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart'
    show databaseFactoryFfi, sqfliteFfiInit;

import '../generated/meshtastic/mesh.pb.dart' as pb;
import 'bastion_sqlite_guard.dart';
import 'bastion_geo.dart';
import 'bastion_phone_position.dart';

/// How a packet reached this radio.
enum HopClass {
  /// Heard straight from the sender: proves RF coverage to that node.
  direct,

  /// Passed on by at least one other node: proves coverage only to the
  /// last relayer, whose ID is known by its last byte at most.
  relayed,

  /// The sender's firmware doesn't say (before 2.3.0, `hop_start` is 0).
  unknown,
}

/// Classifies a packet from its hop fields. `hop_start` is the hop limit
/// the sender used; each relay takes one off `hop_limit`.
HopClass classifyHops(int hopStart, int hopLimit) {
  if (hopStart <= 0 || hopLimit < 0 || hopLimit > hopStart)
    return HopClass.unknown;
  return hopStart == hopLimit ? HopClass.direct : HopClass.relayed;
}

/// One drive, Start to Stop.
@immutable
class DriveTrip {
  const DriveTrip({
    required this.id,
    required this.name,
    required this.started,
    this.ended,
    this.radio,
    this.settings,
  });

  final int id;
  final String name;
  final DateTime started;
  final DateTime? ended;
  final int? radio;

  /// The radio settings the drive was recorded on; null for drives saved
  /// before they were kept.
  final DriveRadioSettings? settings;

  bool get running => ended == null;

  /// This trip with a new [name] or [ended] time.
  DriveTrip copyWith({String? name, DateTime? ended}) => DriveTrip(
    id: id,
    name: name ?? this.name,
    started: started,
    ended: ended ?? this.ended,
    radio: radio,
    settings: settings,
  );

  Map<String, Object?> toRow() => {
    'id': id,
    'name': name,
    'started': started.toUtc().toIso8601String(),
    'ended': ended?.toUtc().toIso8601String(),
    'radio': radio,
    ...DriveRadioSettings.row(settings),
  };

  static DriveTrip fromRow(Map<String, Object?> r) => DriveTrip(
    id: r['id']! as int,
    name: r['name']! as String,
    started: DateTime.parse(r['started']! as String),
    ended: r['ended'] == null ? null : DateTime.parse(r['ended']! as String),
    radio: r['radio'] as int?,
    settings: DriveRadioSettings.fromJson(r),
  );
}

/// The radio settings a drive was recorded on, so drives on different
/// settings can be told apart. Any part may be unknown.
@immutable
class DriveRadioSettings {
  const DriveRadioSettings({this.region, this.preset, this.slot, this.channel});

  /// Region code, such as "US" or "EU_868".
  final String? region;

  /// Modem preset, such as "LongFast", or "Custom" for custom LoRa settings.
  final String? preset;

  /// Frequency slot; 0 means the radio picks it from the channel name.
  final int? slot;

  /// The primary channel's name.
  final String? channel;

  bool get isEmpty =>
      region == null && preset == null && slot == null && channel == null;

  /// Database columns for [s], all null when unknown.
  static Map<String, Object?> row(DriveRadioSettings? s) => {
    'region': s?.region,
    'preset': s?.preset,
    'slot': s?.slot,
    'channel': s?.channel,
  };

  /// For drive files: only the known parts.
  Map<String, Object?> toJson() => {
    for (final e in row(this).entries)
      if (e.value != null) e.key: e.value,
  };

  /// Reads settings from a database row or a drive file, ignoring anything
  /// out of range. Null when nothing is known.
  static DriveRadioSettings? fromJson(Object? json) {
    if (json is! Map) return null;
    String? text(Object? v) =>
        v is String && v.trim().isNotEmpty && v.length <= 40 ? v.trim() : null;
    final slot = json['slot'];
    final s = DriveRadioSettings(
      region: text(json['region']),
      preset: text(json['preset']),
      slot: slot is int && slot >= 0 && slot <= 10000 ? slot : null,
      channel: text(json['channel']),
    );
    return s.isEmpty ? null : s;
  }

  @override
  bool operator ==(Object other) =>
      other is DriveRadioSettings &&
      other.region == region &&
      other.preset == preset &&
      other.slot == slot &&
      other.channel == channel;

  @override
  int get hashCode => Object.hash(region, preset, slot, channel);
}

/// One packet heard during a drive. The position is always the phone's,
/// never the sender's.
@immutable
class DriveSample {
  const DriveSample({
    required this.trip,
    required this.time,
    required this.latitude,
    required this.longitude,
    required this.from,
    required this.hops,
    this.accuracyMeters,
    this.packetId,
    this.port,
    this.channel,
    this.snr,
    this.rssi,
    this.hopStart,
    this.hopLimit,
    this.relayByte,
  });

  final int trip;
  final DateTime time;
  final double latitude;
  final double longitude;
  final double? accuracyMeters;
  final int from;
  final int? packetId;
  final int? port;
  final int? channel;
  final double? snr;
  final int? rssi;
  final int? hopStart;
  final int? hopLimit;
  final HopClass hops;

  /// Last byte of the node that passed the packet on, when the firmware
  /// says. A hint, not an ID: many nodes share each byte.
  final int? relayByte;

  Map<String, Object?> toRow() => {
    'trip': trip,
    'ts': time.toUtc().toIso8601String(),
    'lat': latitude,
    'lon': longitude,
    'accuracy': accuracyMeters,
    'from_node': from,
    'packet': packetId,
    'port': port,
    'channel': channel,
    'snr': snr,
    'rssi': rssi,
    'hop_start': hopStart,
    'hop_limit': hopLimit,
    'class': hops.name,
    'relay': relayByte,
  };

  static DriveSample fromRow(Map<String, Object?> r) => DriveSample(
    trip: r['trip']! as int,
    time: DateTime.parse(r['ts']! as String),
    latitude: (r['lat']! as num).toDouble(),
    longitude: (r['lon']! as num).toDouble(),
    accuracyMeters: (r['accuracy'] as num?)?.toDouble(),
    from: r['from_node']! as int,
    packetId: r['packet'] as int?,
    port: r['port'] as int?,
    channel: r['channel'] as int?,
    snr: (r['snr'] as num?)?.toDouble(),
    rssi: r['rssi'] as int?,
    hopStart: r['hop_start'] as int?,
    hopLimit: r['hop_limit'] as int?,
    hops: HopClass.values.asNameMap()[r['class']] ?? HopClass.unknown,
    relayByte: r['relay'] as int?,
  );
}

/// Where the phone was during a drive, for the trail and distance.
@immutable
class DrivePoint {
  const DrivePoint({
    required this.trip,
    required this.time,
    required this.latitude,
    required this.longitude,
  });

  final int trip;
  final DateTime time;
  final double latitude;
  final double longitude;

  Map<String, Object?> toRow() => {
    'trip': trip,
    'ts': time.toUtc().toIso8601String(),
    'lat': latitude,
    'lon': longitude,
  };

  static DrivePoint fromRow(Map<String, Object?> r) => DrivePoint(
    trip: r['trip']! as int,
    time: DateTime.parse(r['ts']! as String),
    latitude: (r['lat']! as num).toDouble(),
    longitude: (r['lon']! as num).toDouble(),
  );
}

/// When to say a node was heard for the first time.
enum NewNodeAlert {
  /// Never (the default).
  off,

  /// The first time it is heard on this drive.
  trip,

  /// The first time it is heard on any saved drive.
  ever,
}

/// A node heard for the first time on the running drive.
@immutable
class NewNodeHeard {
  const NewNodeHeard(this.node, {required this.firstEver});
  final int node;

  /// Not heard on any earlier saved drive either.
  final bool firstEver;
}

/// Totals for one drive.
@immutable
class DriveSummary {
  const DriveSummary({
    required this.duration,
    required this.meters,
    required this.readings,
    required this.nodes,
    required this.directNodes,
    required this.newNodes,
    required this.squares,
    this.bestSnr,
  });

  final Duration duration;

  /// Distance along the trail.
  final double meters;
  final int readings;

  /// Nodes heard at all.
  final int nodes;

  /// Nodes heard straight from the sender at least once.
  final int directNodes;

  /// Nodes heard on this drive and on no earlier one.
  final int newNodes;

  /// 300 m squares with a direct reading.
  final int squares;
  final double? bestSnr;
}

/// Where trips and samples are kept.
abstract interface class DriveLogStore {
  Future<List<DriveTrip>> trips();
  Future<List<DriveSample>> samples();
  Future<int> addTrip(
    String name,
    DateTime started,
    int? radio, {
    DriveRadioSettings? settings,
  });
  Future<void> endTrip(int id, DateTime ended);
  Future<void> addSamples(List<DriveSample> samples);
  Future<void> deleteTrip(int id);
  Future<List<DrivePoint>> points();
  Future<void> addPoint(DrivePoint point);
  Future<void> addPoints(List<DrivePoint> points);
  Future<void> renameTrip(int id, String name);
}

/// Kept in memory only: tests, and phones where the database won't open.
class MemoryDriveLogStore implements DriveLogStore {
  final _trips = <DriveTrip>[];
  final _samples = <DriveSample>[];
  final _points = <DrivePoint>[];
  var _next = 1;

  @override
  Future<List<DriveTrip>> trips() async => List.of(_trips);
  @override
  Future<List<DriveSample>> samples() async => List.of(_samples);
  @override
  Future<int> addTrip(
    String name,
    DateTime started,
    int? radio, {
    DriveRadioSettings? settings,
  }) async {
    final id = _next++;
    _trips.add(
      DriveTrip(
        id: id,
        name: name,
        started: started,
        radio: radio,
        settings: settings,
      ),
    );
    return id;
  }

  @override
  Future<void> endTrip(int id, DateTime ended) async {
    final i = _trips.indexWhere((t) => t.id == id);
    if (i < 0) return;
    _trips[i] = _trips[i].copyWith(ended: ended);
  }

  @override
  Future<void> addSamples(List<DriveSample> samples) async =>
      _samples.addAll(samples);
  @override
  Future<void> deleteTrip(int id) async {
    _trips.removeWhere((t) => t.id == id);
    _samples.removeWhere((s) => s.trip == id);
    _points.removeWhere((p) => p.trip == id);
  }

  @override
  Future<List<DrivePoint>> points() async => List.of(_points);
  @override
  Future<void> addPoint(DrivePoint point) async => _points.add(point);
  @override
  Future<void> addPoints(List<DrivePoint> points) async =>
      _points.addAll(points);
  @override
  Future<void> renameTrip(int id, String name) async {
    final i = _trips.indexWhere((t) => t.id == id);
    if (i < 0) return;
    _trips[i] = _trips[i].copyWith(name: name);
  }
}

/// Trips and samples in an SQLite database, one row per sample.
class SqliteDriveLogStore implements DriveLogStore {
  SqliteDriveLogStore._(this._db);
  final Database _db;

  /// The open database, for the soundness check on open.
  Database get database => _db;

  static const schemaVersion = 3;

  static Future<SqliteDriveLogStore> open(
    DatabaseFactory factory,
    String path,
  ) async {
    final db = await factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: schemaVersion,
        onCreate: (db, _) async {
          await db.execute(
            'CREATE TABLE trips (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, '
            'started TEXT NOT NULL, ended TEXT, radio INTEGER, '
            'region TEXT, preset TEXT, slot INTEGER, channel TEXT)',
          );
          await db.execute(
            'CREATE TABLE samples (id INTEGER PRIMARY KEY AUTOINCREMENT, '
            'trip INTEGER NOT NULL REFERENCES trips(id) ON DELETE CASCADE, ts TEXT NOT NULL, '
            'lat REAL NOT NULL, lon REAL NOT NULL, accuracy REAL, from_node INTEGER NOT NULL, '
            'packet INTEGER, port INTEGER, channel INTEGER, snr REAL, rssi INTEGER, '
            'hop_start INTEGER, hop_limit INTEGER, class TEXT NOT NULL, relay INTEGER)',
          );
          await db.execute('CREATE INDEX samples_trip ON samples (trip, ts)');
          await _createPoints(db);
        },
        onUpgrade: (db, from, _) async {
          if (from < 2) await _createPoints(db);
          if (from < 3) {
            for (final column in [
              'region TEXT',
              'preset TEXT',
              'slot INTEGER',
              'channel TEXT',
            ]) {
              await db.execute('ALTER TABLE trips ADD COLUMN $column');
            }
          }
        },
      ),
    );
    return SqliteDriveLogStore._(db);
  }

  static Future<void> _createPoints(Database db) async {
    await db.execute(
      'CREATE TABLE points (id INTEGER PRIMARY KEY AUTOINCREMENT, '
      'trip INTEGER NOT NULL REFERENCES trips(id) ON DELETE CASCADE, ts TEXT NOT NULL, '
      'lat REAL NOT NULL, lon REAL NOT NULL)',
    );
    await db.execute('CREATE INDEX points_trip ON points (trip, ts)');
  }

  Future<void> close() => _db.close();

  @override
  Future<List<DriveTrip>> trips() async => [
    for (final r in await _db.query('trips', orderBy: 'id'))
      DriveTrip.fromRow(r),
  ];
  @override
  Future<List<DriveSample>> samples() async => [
    for (final r in await _db.query('samples', orderBy: 'id'))
      DriveSample.fromRow(r),
  ];
  @override
  Future<int> addTrip(
    String name,
    DateTime started,
    int? radio, {
    DriveRadioSettings? settings,
  }) => _db.insert('trips', {
    'name': name,
    'started': started.toUtc().toIso8601String(),
    'radio': radio,
    ...DriveRadioSettings.row(settings),
  });
  @override
  Future<void> endTrip(int id, DateTime ended) => _db.update(
    'trips',
    {'ended': ended.toUtc().toIso8601String()},
    where: 'id = ?',
    whereArgs: [id],
  );
  @override
  Future<void> addSamples(List<DriveSample> samples) =>
      _db.transaction((txn) async {
        final batch = txn.batch();
        for (final s in samples) {
          batch.insert('samples', s.toRow());
        }
        await batch.commit(noResult: true);
      });
  @override
  Future<void> deleteTrip(int id) => _db.transaction((txn) async {
    await txn.delete('samples', where: 'trip = ?', whereArgs: [id]);
    await txn.delete('points', where: 'trip = ?', whereArgs: [id]);
    await txn.delete('trips', where: 'id = ?', whereArgs: [id]);
  });
  @override
  Future<List<DrivePoint>> points() async => [
    for (final r in await _db.query('points', orderBy: 'id'))
      DrivePoint.fromRow(r),
  ];
  @override
  Future<void> addPoint(DrivePoint point) =>
      _db.insert('points', point.toRow());
  @override
  Future<void> addPoints(List<DrivePoint> points) =>
      _db.transaction((txn) async {
        final batch = txn.batch();
        for (final p in points) {
          batch.insert('points', p.toRow());
        }
        await batch.commit(noResult: true);
      });
  @override
  Future<void> renameTrip(int id, String name) =>
      _db.update('trips', {'name': name}, where: 'id = ?', whereArgs: [id]);
}

/// Drive recording: every RF packet the radio hears while a drive runs is
/// saved with the phone's position, signal and how many hops it took.
/// Kept on this phone only; nothing is sent.
class BastionDriveLog extends ChangeNotifier {
  BastionDriveLog({DriveLogStore? store})
    : _store = store ?? MemoryDriveLogStore();

  static final instance = BastionDriveLog();

  /// The oldest finished trips are dropped beyond this many.
  static const maxTrips = 200;

  /// The oldest finished trips are dropped while samples exceed this.
  static const maxSamples = 100000;

  /// A node is logged at most once per square of this size...
  static const throttleCellMeters = 100.0;

  /// ...within this long.
  static const throttleWindow = Duration(seconds: 60);

  /// The oldest finished trips are dropped while trail points exceed this.
  static const maxPoints = 200000;

  /// A trail point is kept once the phone has moved this far, or further
  /// than the fix's own accuracy when that is larger: a parked phone's GPS
  /// wanders within its accuracy, and those wobbles must not add distance.
  static const pointSpacingMeters = 15.0;

  /// A drive cut off by a crash or a killed app is picked up again if the
  /// app comes back within this long of its last reading; older ones end.
  static const resumeWindow = Duration(hours: 6);

  /// Name of the trip that holds readings from before trips existed.
  static const earlierTripName = 'Earlier readings';

  static const _importedPref = 'bastion.drive_log.imported';
  static const _oldLogPref = 'bastion.field_log.v1';
  static const _alertPref = 'bastion.drive.new_node_alert';
  static const _opacityPref = 'bastion.drive.square_opacity';
  static const _autoStartPref = 'bastion.drive.auto_start';

  DriveLogStore _store;
  final _trips = <DriveTrip>[];
  final _samples = <DriveSample>[];
  final _points = <DrivePoint>[];
  final _lastLogged = <(int, int, int), DateTime>{};
  final _tripNodes = <int>{};
  final _earlierNodes = <int>{};
  final _newNodes = StreamController<NewNodeHeard>.broadcast();
  NewNodeAlert _alert = NewNodeAlert.off;
  Future<void> _pending = Future.value();
  int? _radio;
  bool _paused = false;
  String? error;

  /// Trips, oldest first.
  List<DriveTrip> get trips => List.unmodifiable(_trips);

  /// Every saved sample, oldest first.
  List<DriveSample> get samples => List.unmodifiable(_samples);

  /// The open trip: recording, or paused until the radio is back.
  DriveTrip? get current => _trips.where((t) => t.running).lastOrNull;

  /// Whether the open trip is saving readings right now.
  bool get recording => current != null && !_paused;

  /// Whether the open trip is waiting for its radio: the link dropped, or
  /// the app was closed while it ran. [start] with the same radio resumes it.
  bool get paused => current != null && _paused;

  /// Trail points of every trip, oldest first.
  List<DrivePoint> get points => List.unmodifiable(_points);

  /// Trail points of [trip].
  Iterable<DrivePoint> pointsOf(int trip) =>
      _points.where((p) => p.trip == trip);

  /// When to say a node was heard for the first time.
  NewNodeAlert get newNodeAlert => _alert;

  /// Nodes heard for the first time on the running drive, filtered by
  /// [newNodeAlert]. Nothing is sent while it is [NewNodeAlert.off].
  Stream<NewNodeHeard> get newNodes => _newNodes.stream;

  Future<void> setNewNodeAlert(NewNodeAlert alert) async {
    _alert = alert;
    notifyListeners();
    await SharedPreferencesAsync().setString(_alertPref, alert.name);
  }

  /// How strongly coverage squares are drawn over the map, from
  /// [minSquareOpacity] to 1. Lower shows more of the streets under them.
  double get squareOpacity => _opacity;
  double _opacity = 1;

  static const minSquareOpacity = 0.1;

  /// Whether a drive starts by itself when a radio connects. Off unless
  /// turned on.
  bool get autoStart => _autoStart;
  bool _autoStart = false;

  Future<void> setAutoStart(bool on) async {
    _autoStart = on;
    notifyListeners();
    await SharedPreferencesAsync().setBool(_autoStartPref, on);
  }

  /// Sets [squareOpacity]; [save] keeps it for next time.
  Future<void> setSquareOpacity(double value, {bool save = true}) async {
    _opacity = value.clamp(minSquareOpacity, 1).toDouble();
    notifyListeners();
    if (save) await SharedPreferencesAsync().setDouble(_opacityPref, _opacity);
  }

  /// Samples of [trip], or of every trip.
  Iterable<DriveSample> samplesOf({int? trip}) =>
      trip == null ? _samples : _samples.where((s) => s.trip == trip);

  /// Swaps the store, for tests. Call [load] afterwards.
  @visibleForTesting
  void useStore(DriveLogStore store) {
    _store = store;
    _trips.clear();
    _samples.clear();
    _points.clear();
    _lastLogged.clear();
    _tripNodes.clear();
    _earlierNodes.clear();
    _radio = null;
    _paused = false;
  }

  /// Opens the database (falling back to memory), loads it and moves
  /// coverage readings from the old field log over once.
  Future<void> load({
    DatabaseFactory? factory,
    String? path,
    bool useDatabase = true,
    DateTime? now,
  }) async {
    error = null;
    if (useDatabase) {
      try {
        if (!kIsWeb && Platform.isWindows) sqfliteFfiInit();
        final db =
            factory ??
            (!kIsWeb && Platform.isWindows
                ? databaseFactoryFfi
                : databaseFactory);
        final checked = await openCheckedDatabase(
          factory: db,
          path: path ?? '${await db.getDatabasesPath()}/notoryx_drives.db',
          open: SqliteDriveLogStore.open,
          databaseOf: (s) => s.database,
        );
        _store = checked.value;
        if (checked.setAsidePath != null) {
          error =
              'Your saved drives file was damaged, so a new one was started. '
              'The damaged copy was kept on this phone.';
        }
      } catch (e) {
        debugPrint('Drive database unavailable, keeping drives in memory: $e');
      }
    }
    try {
      _trips
        ..clear()
        ..addAll(await _store.trips());
      _samples
        ..clear()
        ..addAll(await _store.samples());
      _points
        ..clear()
        ..addAll(await _store.points());
      _alert =
          NewNodeAlert.values.asNameMap()[await SharedPreferencesAsync()
              .getString(_alertPref)] ??
          NewNodeAlert.off;
      _opacity = ((await SharedPreferencesAsync().getDouble(_opacityPref)) ?? 1)
          .clamp(minSquareOpacity, 1)
          .toDouble();
      _autoStart =
          await SharedPreferencesAsync().getBool(_autoStartPref) ?? false;
      // A drive left running by a crash or a killed app waits, paused, for
      // its radio if it was active recently; any other open drive ends at
      // its last reading.
      final open = _trips.where((t) => t.running).toList();
      final at = (now ?? DateTime.now()).toUtc();
      _paused = false;
      if (open.isNotEmpty &&
          at.difference(_lastActivity(open.last)) <= resumeWindow) {
        _paused = true;
        open.removeLast();
      }
      for (final t in open) {
        final end = _lastActivity(t);
        await _store.endTrip(t.id, end);
        _trips[_trips.indexOf(t)] = t.copyWith(ended: end);
      }
      await _importOldReadings();
    } catch (e) {
      error = 'Saved drives could not be loaded. Recording is disabled.';
    }
    notifyListeners();
  }

  /// Copies coverage readings from the old field log into one finished
  /// trip, once. Their hop count was never saved, so they are "unknown".
  Future<void> _importOldReadings() async {
    final prefs = SharedPreferencesAsync();
    if (await prefs.getBool(_importedPref) == true) return;
    final raw = await prefs.getString(_oldLogPref);
    final old = <Map<String, Object?>>[];
    if (raw != null) {
      try {
        for (final e in jsonDecode(raw) as List) {
          final r = Map<String, Object?>.from(e as Map);
          if (r['kind'] == 'coverage' &&
              r['lat'] is num &&
              r['lon'] is num &&
              r['from'] is int &&
              r['time'] is String)
            old.add(r);
        }
      } catch (_) {
        // Unreadable old data is left where it is.
      }
    }
    if (old.isNotEmpty) {
      old.sort(
        (a, b) => (a['time']! as String).compareTo(b['time']! as String),
      );
      final start = DateTime.parse(old.first['time']! as String);
      final end = DateTime.parse(old.last['time']! as String);
      final id = await _store.addTrip(
        earlierTripName,
        start,
        old.first['radio'] as int?,
      );
      await _store.endTrip(id, end);
      final imported = [
        for (final r in old)
          DriveSample(
            trip: id,
            time: DateTime.parse(r['time']! as String),
            latitude: (r['lat']! as num).toDouble(),
            longitude: (r['lon']! as num).toDouble(),
            accuracyMeters: (r['accuracy'] as num?)?.toDouble(),
            from: r['from']! as int,
            packetId: r['packet'] as int?,
            snr: (r['snr'] as num?)?.toDouble(),
            rssi: (r['rssi'] as num?)?.toInt(),
            hops: HopClass.unknown,
          ),
      ];
      await _store.addSamples(imported);
      _trips.add(
        DriveTrip(
          id: id,
          name: earlierTripName,
          started: start,
          ended: end,
          radio: old.first['radio'] as int?,
        ),
      );
      _samples.addAll(imported);
    }
    await prefs.setBool(_importedPref, true);
  }

  /// When [trip] last recorded anything: its newest reading or trail point.
  DateTime _lastActivity(DriveTrip trip) {
    var last = trip.started;
    for (final s in _samples) {
      if (s.trip == trip.id && s.time.isAfter(last)) last = s.time;
    }
    for (final p in _points) {
      if (p.trip == trip.id && p.time.isAfter(last)) last = p.time;
    }
    return last;
  }

  /// Starts a new trip for [radio] on [settings]. Does nothing if one is
  /// recording. A paused trip of the same radio resumes, unless its known
  /// settings have changed; any other paused trip ends first.
  Future<DriveTrip> start(
    int radio, {
    String? name,
    DateTime? now,
    DriveRadioSettings? settings,
  }) async {
    if (error != null) throw StateError(error!);
    final open = current;
    if (open != null) {
      if (!_paused) return open;
      final was = open.settings;
      if (open.radio == radio &&
          (was == null || settings == null || was == settings)) {
        _paused = false;
        _radio = radio;
        _lastLogged.clear();
        _tripNodes
          ..clear()
          ..addAll(_samples.where((s) => s.trip == open.id).map((s) => s.from));
        _earlierNodes
          ..clear()
          ..addAll(_samples.where((s) => s.trip != open.id).map((s) => s.from));
        notifyListeners();
        return open;
      }
      await stop(now: now);
    }
    final at = (now ?? DateTime.now()).toUtc();
    final label = name?.trim().isNotEmpty == true
        ? name!.trim()
        : _defaultName(at.toLocal());
    final id = await _store.addTrip(label, at, radio, settings: settings);
    final trip = DriveTrip(
      id: id,
      name: label,
      started: at,
      radio: radio,
      settings: settings,
    );
    _trips.add(trip);
    _radio = radio;
    _lastLogged.clear();
    _tripNodes.clear();
    _earlierNodes
      ..clear()
      ..addAll(_samples.map((s) => s.from));
    await _enforceLimits();
    notifyListeners();
    return trip;
  }

  /// Stops saving readings but keeps the trip open, so [start] with the
  /// same radio carries on with it. Used when the radio link drops.
  void pause() {
    if (current == null || _paused) return;
    _paused = true;
    _radio = null;
    _lastLogged.clear();
    notifyListeners();
  }

  /// Ends the open trip, if any, recording or paused.
  Future<void> stop({DateTime? now}) async {
    final running = current;
    _radio = null;
    _paused = false;
    _lastLogged.clear();
    if (running == null) return;
    final at = (now ?? DateTime.now()).toUtc();
    final i = _trips.indexOf(running);
    _trips[i] = running.copyWith(ended: at);
    notifyListeners();
    try {
      await _store.endTrip(running.id, at);
    } catch (_) {
      error = 'The drive could not be saved.';
      notifyListeners();
    }
  }

  /// Deletes a finished trip and its samples.
  Future<void> deleteTrip(int id) async {
    if (current?.id == id)
      throw StateError('Stop the drive before deleting it.');
    await _store.deleteTrip(id);
    _trips.removeWhere((t) => t.id == id);
    _samples.removeWhere((s) => s.trip == id);
    _points.removeWhere((p) => p.trip == id);
    notifyListeners();
  }

  /// Renames a trip. A blank name is ignored.
  Future<void> renameTrip(int id, String name) async {
    final label = name.trim();
    final i = _trips.indexWhere((t) => t.id == id);
    if (label.isEmpty || i < 0) return;
    await _store.renameTrip(id, label);
    _trips[i] = _trips[i].copyWith(name: label);
    notifyListeners();
  }

  /// Saves a drive read from a file as a new finished drive. [points] and
  /// [samples] may carry any trip id; they are moved to the new one.
  /// Returns the new drive.
  Future<DriveTrip> importTrip({
    required String name,
    required DateTime started,
    DateTime? ended,
    required List<DrivePoint> points,
    required List<DriveSample> samples,
    DriveRadioSettings? settings,
  }) async {
    if (error != null) throw StateError(error!);
    final end =
        ended ?? samples.lastOrNull?.time ?? points.lastOrNull?.time ?? started;
    final id = await _store.addTrip(
      name,
      started.toUtc(),
      null,
      settings: settings,
    );
    final moved = [
      for (final s in samples) DriveSample.fromRow({...s.toRow(), 'trip': id}),
    ];
    final trail = [
      for (final p in points)
        DrivePoint(
          trip: id,
          time: p.time,
          latitude: p.latitude,
          longitude: p.longitude,
        ),
    ];
    try {
      await _store.endTrip(id, end.toUtc());
      await _store.addSamples(moved);
      await _store.addPoints(trail);
    } catch (_) {
      await _store.deleteTrip(id);
      rethrow;
    }
    final trip = DriveTrip(
      id: id,
      name: name,
      started: started.toUtc(),
      ended: end.toUtc(),
      settings: settings,
    );
    _trips.add(trip);
    _samples.addAll(moved);
    _points.addAll(trail);
    await _enforceLimits();
    notifyListeners();
    return trip;
  }

  /// Adds the phone's position to the running drive's trail once it has
  /// moved [pointSpacingMeters] and more than the fix's accuracy. Rough
  /// fixes are skipped. Returns whether the point was kept.
  Future<bool> addFix(PhoneFix fix) {
    final operation = _pending.then((_) => _addFix(fix));
    _pending = operation.then((_) {}, onError: (Object _) {});
    return operation;
  }

  Future<bool> _addFix(PhoneFix fix) async {
    final trip = current;
    final accuracy = fix.accuracyMeters;
    if (trip == null ||
        _paused ||
        error != null ||
        accuracy == null ||
        !accuracy.isFinite ||
        accuracy > 50)
      return false;
    if (!fix.latitude.isFinite ||
        !fix.longitude.isFinite ||
        fix.latitude.abs() > 90 ||
        fix.longitude.abs() > 180)
      return false;
    final last = _points.where((p) => p.trip == trip.id).lastOrNull;
    if (last != null &&
        BastionGeo.distanceMeters(
              last.latitude,
              last.longitude,
              fix.latitude,
              fix.longitude,
            ) <
            math.max(pointSpacingMeters, accuracy))
      return false;
    final point = DrivePoint(
      trip: trip.id,
      time: fix.time.toUtc(),
      latitude: fix.latitude,
      longitude: fix.longitude,
    );
    try {
      await _store.addPoint(point);
    } catch (e) {
      // A lost trail point is not worth stopping the drive for.
      debugPrint('Drive trail point not saved: $e');
      return false;
    }
    _points.add(point);
    if (_points.length > maxPoints) await _enforceLimits();
    notifyListeners();
    return true;
  }

  /// Totals for [trip] at [now] (for a drive still running).
  DriveSummary summary(int trip, {DateTime? now}) {
    final t = _trips.where((t) => t.id == trip).firstOrNull;
    final samples = samplesOf(trip: trip).toList();
    final trail = pointsOf(trip).toList();
    final path = trail.length >= 2
        ? [for (final p in trail) (p.latitude, p.longitude)]
        : [for (final s in samples) (s.latitude, s.longitude)];
    var meters = 0.0;
    for (var i = 1; i < path.length; i++) {
      meters += BastionGeo.distanceMeters(
        path[i - 1].$1,
        path[i - 1].$2,
        path[i].$1,
        path[i].$2,
      );
    }
    final before = <int>{
      for (final s in _samples)
        if (s.trip != trip && t != null && s.time.isBefore(t.started)) s.from,
    };
    final nodes = {for (final s in samples) s.from};
    final squares = {
      for (final s in samples)
        if (s.hops != HopClass.relayed && s.snr != null)
          squareOf(s.latitude, s.longitude, 300),
    };
    final snrs = [
      for (final s in samples)
        if (s.snr case final v?) v,
    ];
    return DriveSummary(
      duration: t == null
          ? Duration.zero
          : (t.ended ?? (now ?? DateTime.now()).toUtc()).difference(t.started),
      meters: meters,
      readings: samples.length,
      nodes: nodes.length,
      directNodes: {
        for (final s in samples)
          if (s.hops == HopClass.direct) s.from,
      }.length,
      newNodes: nodes.difference(before).length,
      squares: squares.length,
      bestSnr: snrs.isEmpty ? null : snrs.reduce(math.max),
    );
  }

  /// Saves [packet] if it is a fresh RF packet and the phone has a recent,
  /// accurate fix. Returns whether it was saved.
  Future<bool> observe(pb.MeshPacket packet, PhoneFix? fix, DateTime now) {
    final operation = _pending.then((_) => _observe(packet, fix, now));
    _pending = operation.then((_) {}, onError: (Object _) {});
    return operation;
  }

  Future<bool> _observe(
    pb.MeshPacket packet,
    PhoneFix? fix,
    DateTime now,
  ) async {
    final trip = current;
    if (trip == null || _paused || error != null || fix == null) return false;
    if (packet.from == 0 ||
        packet.from == 0xffffffff ||
        packet.from == _radio ||
        packet.viaMqtt)
      return false;
    if (!packet.hasRxTime() || (!packet.hasRxSnr() && !packet.hasRxRssi()))
      return false;
    if (packet.hasRxSnr() && !packet.rxSnr.isFinite) return false;
    final age = now.difference(
      DateTime.fromMillisecondsSinceEpoch(packet.rxTime * 1000, isUtc: true),
    );
    final fixAge = now.difference(fix.time);
    if (age.isNegative ||
        age > const Duration(minutes: 2) ||
        fixAge.isNegative ||
        fixAge > const Duration(seconds: 30))
      return false;
    final accuracy = fix.accuracyMeters;
    if (accuracy == null || !accuracy.isFinite || accuracy < 0 || accuracy > 50)
      return false;
    if (!fix.latitude.isFinite ||
        !fix.longitude.isFinite ||
        fix.latitude.abs() > 90 ||
        fix.longitude.abs() > 180)
      return false;
    final (row, col) = squareOf(
      fix.latitude,
      fix.longitude,
      throttleCellMeters,
    );
    final key = (packet.from, row, col);
    final last = _lastLogged[key];
    if (last != null && now.difference(last) < throttleWindow) return false;
    final sample = DriveSample(
      trip: trip.id,
      time: now.toUtc(),
      latitude: fix.latitude,
      longitude: fix.longitude,
      accuracyMeters: accuracy,
      from: packet.from,
      packetId: packet.id == 0 ? null : packet.id,
      port: packet.hasDecoded() ? packet.decoded.portnum.value : null,
      channel: packet.channel,
      snr: packet.hasRxSnr() ? packet.rxSnr : null,
      rssi: packet.hasRxRssi() ? packet.rxRssi : null,
      hopStart: packet.hopStart,
      hopLimit: packet.hopLimit,
      hops: classifyHops(packet.hopStart, packet.hopLimit),
      relayByte: packet.relayNode == 0 ? null : packet.relayNode & 0xff,
    );
    try {
      await _store.addSamples([sample]);
    } catch (_) {
      error = 'Drive readings could not be saved. Recording stopped.';
      await stop(now: now);
      notifyListeners();
      rethrow;
    }
    _lastLogged[key] = now;
    _samples.add(sample);
    if (_tripNodes.add(packet.from)) {
      final firstEver = !_earlierNodes.contains(packet.from);
      if (_alert == NewNodeAlert.trip ||
          (_alert == NewNodeAlert.ever && firstEver))
        _newNodes.add(NewNodeHeard(packet.from, firstEver: firstEver));
    }
    if (_samples.length > maxSamples) await _enforceLimits();
    notifyListeners();
    return true;
  }

  /// Drops the oldest finished trips while there are too many trips or
  /// samples. The running trip is never dropped.
  Future<void> _enforceLimits() async {
    while (_trips.length > maxTrips ||
        _samples.length > maxSamples ||
        _points.length > maxPoints) {
      final oldest = _trips.where((t) => !t.running).firstOrNull;
      if (oldest == null) return;
      await _store.deleteTrip(oldest.id);
      _trips.remove(oldest);
      _samples.removeWhere((s) => s.trip == oldest.id);
      _points.removeWhere((p) => p.trip == oldest.id);
    }
  }

  /// Samples of [trip] (or all) as CSV, oldest first.
  String exportCsv({int? trip}) {
    const fields = [
      'trip',
      'ts',
      'lat',
      'lon',
      'accuracy',
      'from_node',
      'packet',
      'port',
      'channel',
      'snr',
      'rssi',
      'hop_start',
      'hop_limit',
      'class',
      'relay',
    ];
    String cell(Object? v) =>
        '"${(v?.toString() ?? '').replaceAll('"', '""')}"';
    final rows = samplesOf(trip: trip).map((s) {
      final row = s.toRow();
      return fields.map((f) => cell(row[f])).join(',');
    });
    return '${fields.join(',')}\r\n${rows.join('\r\n')}\r\n';
  }

  static String _defaultName(DateTime local) {
    String two(int n) => n.toString().padLeft(2, '0');
    return 'Drive ${local.year}-${two(local.month)}-${two(local.day)} ${two(local.hour)}:${two(local.minute)}';
  }

  /// Row and column of the square of [meters] holding a position. Squares
  /// are the same size in metres everywhere: columns narrow with latitude.
  static (int, int) squareOf(double lat, double lon, double meters) {
    final latStep = meters / _metersPerDegree;
    final row = (lat / latStep).floor();
    return (row, (lon / _lonStep(row, latStep, meters)).floor());
  }

  /// Edges of the square at [row], [col] (see [squareOf]).
  static ({double south, double west, double north, double east}) squareBounds(
    int row,
    int col,
    double meters,
  ) {
    final latStep = meters / _metersPerDegree;
    final lonStep = _lonStep(row, latStep, meters);
    return (
      south: row * latStep,
      north: (row + 1) * latStep,
      west: col * lonStep,
      east: (col + 1) * lonStep,
    );
  }

  static const _metersPerDegree = 111320.0;

  static double _lonStep(int row, double latStep, double meters) {
    final centre = (row + 0.5) * latStep;
    return meters /
        (_metersPerDegree * math.max(0.01, math.cos(centre * math.pi / 180)));
  }
}
