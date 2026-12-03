import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'l10n/generated/app_localizations.dart';

import 'services/meshtastic_node_database.dart';
import 'services/meshtastic_radio_coordinator.dart';
import 'services/bastion_coverage_grid.dart';
import 'services/bastion_route_map.dart';
import 'services/bastion_trace_card.dart';
import 'services/meshtastic_traceroute.dart';
import 'trace_card_page.dart';
import 'traceroute_map.dart';
import 'theme/notoryx_tokens.dart';

/// Picks a mesh node and shows the route to it and back with per-hop SNR.
class TraceroutePage extends StatefulWidget {
  const TraceroutePage({super.key, required this.radio, this.initialTarget});

  final MeshtasticRadioCoordinator radio;

  /// Node to preselect, e.g. when opened from a node's detail screen.
  final int? initialTarget;

  @override
  State<TraceroutePage> createState() => _TraceroutePageState();
}

class _TraceroutePageState extends State<TraceroutePage> {
  late int? _target = widget.initialTarget;
  TracerouteResult? _result;
  DateTime? _sentAt;
  Duration? _roundTrip;
  Object? _error;
  bool _running = false;

  // Last route that worked to each node this session, for the fallback.
  final Map<int, TracerouteResult> _lastGood = {};

  // When a trace times out, the relays of the last working route are traced
  // from the far end inward until one answers, to show where the path stops.
  bool _findingBreak = false;
  int _hopsStripped = 0;
  int _pathHops = 0;

  Future<void> _run() async {
    final target = _target;
    if (target == null) return;
    setState(() {
      _running = true;
      _findingBreak = false;
      _result = null;
      _error = null;
      _hopsStripped = 0;
      _pathHops = 0;
    });
    final sentAt = DateTime.now();
    final clock = Stopwatch()..start();
    try {
      final result = await widget.radio.traceroute(target);
      clock.stop();
      _lastGood[target] = result;
      if (!mounted) return;
      setState(() {
        _result = result;
        _sentAt = sentAt;
        _roundTrip = clock.elapsed;
        _running = false;
      });
    } on MeshtasticTracerouteException catch (error) {
      final lastGood = _lastGood[target];
      if (!mounted) return;
      if (lastGood == null || lastGood.towards.length < 2) {
        setState(() {
          _error = error;
          _running = false;
        });
        return;
      }
      await _findWherePathStops(lastGood, error);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error;
          _running = false;
        });
      }
    }
  }

  /// Traces the relays of the last route that worked, farthest first, and
  /// shows the first one that still answers. The hops after it are the ones
  /// that stopped responding.
  Future<void> _findWherePathStops(
    TracerouteResult lastGood,
    Object firstError,
  ) async {
    // towards = [relay 1, ..., relay N, destination]
    final relays = [
      for (final hop in lastGood.towards.sublist(0, lastGood.towards.length - 1))
        hop.nodeNum,
    ].reversed;
    setState(() {
      _findingBreak = true;
      _pathHops = lastGood.towards.length;
    });
    for (final relay in relays) {
      if (!mounted) return;
      if (!widget.radio.canTraceroute) break;
      final sentAt = DateTime.now();
      final clock = Stopwatch()..start();
      try {
        final result = await widget.radio.traceroute(relay);
        clock.stop();
        if (!mounted) return;
        setState(() {
          _result = result;
          _sentAt = sentAt;
          _roundTrip = clock.elapsed;
          _hopsStripped = _pathHops - result.towards.length;
          _findingBreak = false;
          _running = false;
        });
        return;
      } on MeshtasticTracerouteException {
        continue;
      } catch (_) {
        break;
      }
    }
    if (!mounted) return;
    setState(() {
      _error = firstError;
      _hopsStripped = 0;
      _findingBreak = false;
      _running = false;
    });
  }

  bool _hasPosition(int num) {
    for (final node in widget.radio.knownNodes) {
      if (node.num == num) return node.latitude != null && node.longitude != null;
    }
    return false;
  }

  String _name(int num) {
    if (num == widget.radio.localNodeNum) return AppLocalizations.of(context).trcThisRadio;
    for (final node in widget.radio.knownNodes) {
      if (node.num == num) return node.displayName;
    }
    return '!${num.toRadixString(16).padLeft(8, '0')}';
  }

  void _openCard(TracerouteResult result, int local) {
    final card = TraceCard.from(
      result,
      local: local,
      destination: _target!,
      nodes: widget.radio.knownNodes,
      name: _name,
      sentAt: _sentAt!,
      roundTrip: _roundTrip!,
    );
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => TraceCardPage(card: card)));
  }

  /// Earlier traces to [target], newest first, marking where the route
  /// changed from the trace before it.
  List<Widget> _history(BuildContext context, int target) {
    final l = AppLocalizations.of(context);
    final traces = widget.radio.traceHistory.to(target);
    if (traces.isEmpty) return const [];
    final answered = traces.where((t) => t.answered).length;
    final when = DateFormat.MMMd(Localizations.localeOf(context).toLanguageTag()).add_Hm();
    return [
      const SizedBox(height: 24),
      Row(children: [
        Expanded(child: Text(l.trcHistTitle, style: Theme.of(context).textTheme.titleMedium)),
        TextButton(
          key: const ValueKey('trace-history-clear'),
          onPressed: _running ? null : () => widget.radio.traceHistory.clear(target),
          child: Text(l.trcHistClear),
        ),
      ]),
      Text(l.trcHistAnswered(answered, traces.length)),
      const SizedBox(height: 4),
      for (var i = 0; i < traces.length; i++)
        Builder(builder: (context) {
          final t = traces[i];
          final older = traces.skip(i + 1).where((o) => o.answered).firstOrNull;
          final changed = t.answered && older != null && !listEquals(t.relays, older.relays);
          final result = t.result;
          final summary = result == null
              ? l.trcHistNoAnswer
              : [
                  result.intermediateHops == 0 ? l.trcDirect : l.trcRelays(result.intermediateHops),
                  if (t.roundTrip case final rt?) l.trcHistSeconds((rt.inMilliseconds / 1000).toStringAsFixed(1)),
                  if (changed) l.trcHistChanged,
                ].join(' • ');
          final via = t.relays.isEmpty ? null : t.relays.map(_name).join(' → ');
          return Card(
            key: ValueKey('trace-history-$i'),
            child: ListTile(
              leading: Icon(
                result == null ? Icons.portable_wifi_off : changed ? Icons.alt_route : Icons.route,
                color: result == null ? Theme.of(context).colorScheme.error : null,
              ),
              title: Text(summary),
              subtitle: Text([when.format(t.at), ?via].join('\n')),
              onTap: result == null || _running
                  ? null
                  : () => setState(() {
                        _result = result;
                        _sentAt = t.at;
                        _roundTrip = t.roundTrip;
                        _error = null;
                        _hopsStripped = 0;
                      }),
            ),
          );
        }),
    ];
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context).trcTitle)),
        body: AnimatedBuilder(
          animation: Listenable.merge([widget.radio, widget.radio.traceHistory]),
          builder: (context, _) {
            final l = AppLocalizations.of(context);
            final local = widget.radio.localNodeNum;
            // Known nodes, not just the radio's live list: a node restored
            // from an import must still be pickable (and stay selected when
            // opened from its node page).
            final nodes = widget.radio.knownNodes.where((n) => n.num != local).toList()
              ..sort((a, b) => a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()));
            final target = _target;
            return ListView(
              padding: const EdgeInsets.all(16).safeBottom(context),
              children: [
                DropdownButtonFormField<int>(
                  initialValue: _target,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l.trcDestination),
                  items: [
                    if (target != null && target != local && !nodes.any((n) => n.num == target))
                      DropdownMenuItem(value: target, child: Text(_name(target))),
                    for (final MeshtasticNode node in nodes)
                      DropdownMenuItem(value: node.num, child: Text(node.displayName)),
                  ],
                  onChanged: _running ? null : (v) => setState(() => _target = v),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _target != null && !_running && widget.radio.canTraceroute ? _run : null,
                  icon: _running
                      ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.route),
                  label: Text(_running
                      ? (_findingBreak ? l.trcFindingBreak : l.trcRunning)
                      : l.trcRun),
                ),
                const SizedBox(height: 8),
                Text(
                  l.trcHelp,
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
                if (!widget.radio.canTraceroute && !_running)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(l.trcConnectFirst),
                  ),
                if (nodes.isEmpty && widget.radio.isReady)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(l.trcNoNodes),
                  ),
                if (_result != null && _hopsStripped > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: _PartialResultBanner(
                      hopsStripped: _hopsStripped,
                      totalHops: _pathHops,
                    ),
                  ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text('$_error', style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  ),
                if (_result case final result?) ...[
                  const SizedBox(height: 16),
                  Text(
                    result.intermediateHops == 0
                        ? l.trcDirect
                        : l.trcRelays(result.intermediateHops),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (local != null && _sentAt != null && _roundTrip != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: FilledButton.tonalIcon(
                        key: const ValueKey('traceroute-open-card'),
                        onPressed: () => _openCard(result, local),
                        icon: const Icon(Icons.ios_share),
                        label: Text(AppLocalizations.of(context).tcOpen),
                      ),
                    ),
                  _RouteCard(
                    title: l.trcRouteThere,
                    start: l.trcThisRadio,
                    hops: result.towards,
                    name: _name,
                  ),
                  if (result.back.isNotEmpty)
                    _RouteCard(
                      title: l.trcRouteBack,
                      start: _name(_target!),
                      hops: result.back,
                      name: _name,
                    )
                  else
                    Card(
                      child: ListTile(
                        title: Text(l.trcRouteBack),
                        subtitle: Text(l.trcNoRouteBack),
                      ),
                    ),
                  if (local != null) ...[
                    if (RouteMapPath.of(result, local: local, destination: _target!,
                        hasPosition: _hasPosition) case final path when path.drawable)
                      TracerouteMap(path: path, nodes: widget.radio.knownNodes, name: _name)
                    else
                      Card(child: ListTile(
                        leading: const Icon(Icons.location_off_outlined),
                        title: Text(l.trcNoMap),
                        subtitle: Text(l.trcNoMapHelp),
                      )),
                  ],
                ],
                if (target != null) ..._history(context, target),
              ],
            );
          },
        ),
      );
}

/// Shown when a trace timed out and an earlier route was traced again
/// relay by relay: the result above is the part of the path that still works.
class _PartialResultBanner extends StatelessWidget {
  const _PartialResultBanner({
    required this.hopsStripped,
    required this.totalHops,
  });

  final int hopsStripped;
  final int totalHops;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: NxPalette.amberBright.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(NxRadius.sm),
          border: Border.all(color: NxPalette.amberDeep.withValues(alpha: 0.5)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Icon(Icons.warning_amber_rounded, color: scheme.onSurface, size: 18),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l.trcPathStops(hopsStripped, totalHops),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A route as one sentence for screen readers: each step with its signal
/// in dB and as a word, so it doesn't depend on reading arrows or numbers.
String routeInWords(AppLocalizations l, String title, String start, List<TracerouteHop> hops, String Function(int) name) {
  if (hops.isEmpty) return '$title: $start.';
  var from = start;
  final steps = <String>[];
  for (final hop in hops) {
    final to = name(hop.nodeNum);
    steps.add(l.trcStep(from, to, snrInWords(l, hop.snrDb)));
    from = to;
  }
  return '$title: ${steps.join('; ')}.';
}

/// "5.0 dB, strong", or "SNR unknown". Same bands as the coverage heatmap.
String snrInWords(AppLocalizations l, double? snr) {
  if (snr == null) return l.trcSnrUnknown;
  final word = snr >= BastionCoverageGrid.strongSnr
      ? l.mapHeatStrong
      : snr >= BastionCoverageGrid.fairSnr
          ? l.mapHeatFair
          : l.mapHeatWeak;
  return '${snr.toStringAsFixed(1)} dB, ${word.toLowerCase()}';
}

class _RouteCard extends StatelessWidget {
  const _RouteCard({
    required this.title,
    required this.start,
    required this.hops,
    required this.name,
  });

  final String title;
  final String start;
  final List<TracerouteHop> hops;
  final String Function(int) name;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Card(
      child: Semantics(
        container: true,
        label: routeInWords(l, title, start, hops, name),
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(start),
                for (final hop in hops)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('↓ ${snrInWords(l, hop.snrDb)}\n${name(hop.nodeNum)}'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
