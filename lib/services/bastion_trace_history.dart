import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'meshtastic_traceroute.dart';

/// One traceroute this radio ran: the route found, or none when it timed
/// out.
class PastTrace {
  const PastTrace({
    required this.destination,
    required this.at,
    this.result,
    this.roundTrip,
  });

  final int destination;
  final DateTime at;

  /// Null when nothing answered.
  final TracerouteResult? result;
  final Duration? roundTrip;

  bool get answered => result != null;

  /// The relays on the way there, without the destination.
  List<int> get relays => result == null
      ? const []
      : [for (final h in result!.towards.take(result!.towards.length - 1)) h.nodeNum];

  static List<Map<String, Object?>> _hops(List<TracerouteHop> hops) => [
        for (final h in hops) {'n': h.nodeNum, if (h.snrDb != null) 's': h.snrDb},
      ];

  static List<TracerouteHop>? _readHops(Object? raw) {
    if (raw is! List) return null;
    final hops = <TracerouteHop>[];
    for (final h in raw) {
      if (h is! Map || h['n'] is! int) return null;
      hops.add(TracerouteHop(h['n'] as int, (h['s'] as num?)?.toDouble()));
    }
    return hops;
  }

  Map<String, Object?> toJson() => {
        'to': destination,
        'at': at.millisecondsSinceEpoch,
        if (result != null) 'there': _hops(result!.towards),
        if (result != null) 'back': _hops(result!.back),
        if (roundTrip != null) 'ms': roundTrip!.inMilliseconds,
      };

  static PastTrace? fromJson(Object? json) {
    if (json is! Map || json['to'] is! int || json['at'] is! int) return null;
    final there = _readHops(json['there']);
    final back = _readHops(json['back']) ?? const [];
    final ms = json['ms'];
    return PastTrace(
      destination: json['to'] as int,
      at: DateTime.fromMillisecondsSinceEpoch(json['at'] as int),
      result: there == null || there.isEmpty ? null : TracerouteResult(towards: there, back: back),
      roundTrip: ms is int ? Duration(milliseconds: ms) : null,
    );
  }
}

/// Traceroutes this radio ran, newest first, kept on this phone so a route
/// can be compared over time (phone backups include them: `bastion.`
/// prefix).
class BastionTraceHistory extends ChangeNotifier {
  BastionTraceHistory({SharedPreferencesAsync? prefs}) : _prefs = prefs;

  static const storageName = 'bastion.trace_history_v1';

  /// Traces kept for each destination.
  static const maxPerNode = 20;

  /// Traces kept in all.
  static const maxKept = 400;

  SharedPreferencesAsync? _prefs;
  final List<PastTrace> _traces = [];

  /// Traces to [destination], newest first.
  List<PastTrace> to(int destination) =>
      List.unmodifiable(_traces.where((t) => t.destination == destination));

  Future<void> load() async {
    try {
      _prefs ??= SharedPreferencesAsync();
      final raw = await _prefs!.getString(storageName);
      _traces.clear();
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          for (final item in decoded) {
            final t = PastTrace.fromJson(item);
            if (t != null) _traces.add(t);
          }
        }
      }
    } catch (e) {
      debugPrint('Trace history: could not load ($e)');
    }
    notifyListeners();
  }

  Future<void> add(PastTrace trace) async {
    _traces.insert(0, trace);
    var kept = 0;
    _traces.removeWhere((t) => t.destination == trace.destination && ++kept > maxPerNode);
    if (_traces.length > maxKept) _traces.removeRange(maxKept, _traces.length);
    notifyListeners();
    try {
      await (_prefs ??= SharedPreferencesAsync()).setString(
        storageName,
        jsonEncode([for (final t in _traces) t.toJson()]),
      );
    } catch (e) {
      debugPrint('Trace history: could not save ($e)');
    }
  }

  Future<void> clear(int destination) async {
    _traces.removeWhere((t) => t.destination == destination);
    notifyListeners();
    try {
      await (_prefs ??= SharedPreferencesAsync()).setString(
        storageName,
        jsonEncode([for (final t in _traces) t.toJson()]),
      );
    } catch (_) {}
  }
}
