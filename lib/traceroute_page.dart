import 'package:flutter/material.dart';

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

  // Last successful result for the same target, used by the fallback.
  TracerouteResult? _lastGoodResult;
  int? _lastGoodTarget;

  // Incremental fallback: when the first trace times out and we have a
  // previous result, strip relay hops one at a time from the far end until
  // one responds, so we show exactly where the path breaks.
  bool _findingBreak = false;
  bool _partialResult = false;
  int _fallbackHopsStripped = 0;
  int _fallbackOriginalHopCount = 0;
  List<int> _fallbackRelays = [];

  Future<void> _run() async {
    final target = _target;
    if (target == null) return;
    _findingBreak = false;
    _partialResult = false;
    _fallbackHopsStripped = 0;
    _fallbackRelays = [];
    setState(() {
      _running = true;
      _result = null;
      _error = null;
    });
    final sentAt = DateTime.now();
    final clock = Stopwatch()..start();
    try {
      final result = await widget.radio.traceroute(target);
      clock.stop();
      if (!mounted) return;
      setState(() {
        _result = result;
        _sentAt = sentAt;
        _roundTrip = clock.elapsed;
        _running = false;
      });
      if (target == _target) {
        _lastGoodResult = result;
        _lastGoodTarget = target;
      }
    } on MeshtasticTracerouteException catch (error) {
      clock.stop();
      if (!mounted) {
        setState(() => _running = false);
        return;
      }
      final lastGood = _lastGoodTarget == target ? _lastGoodResult : null;
      if (lastGood != null && lastGood.towards.length >= 2) {
        // We have a previous successful route with at least one relay.
        // Try each relay from the farthest inward until one responds.
        _fallbackOriginalHopCount = lastGood.towards.length;
        // towards = [relay1, relay2, ..., relayN, destination]
        // relays = towards minus the destination at the end
        final relays = lastGood.towards
            .sublist(0, lastGood.towards.length - 1)
            .map((h) => h.nodeNum)
            .toList();
        _fallbackRelays = relays.reversed.toList(); // farthest relay first
        _findingBreak = true;
        setState(() {});
        _startFallback(target);
      } else {
        setState(() {
          _error = error;
          _running = false;
        });
      }
    } catch (error) {
      if (mounted) setState(() { _error = error; _running = false; });
    }
  }

  Future<void> _startFallback(int originalTarget) async {
    while (_fallbackRelays.isNotEmpty) {
      if (!mounted) return;
      final relay = _fallbackRelays.first;
      try {
        final result = await widget.radio.traceroute(relay);
        if (!mounted) return;
        // This relay responded: the hops after it (up to destination) are broken.
        _findingBreak = false;
        _partialResult = true;
        _fallbackHopsStripped = _fallbackOriginalHopCount - result.towards.length;
        setState(() {
          _result = result;
          _sentAt = DateTime.now();
          _roundTrip = Duration.zero;
          _running = false;
        });
        return;
      } on MeshtasticTracerouteException {
        _fallbackRelays.removeAt(0);
        if (mounted) setState(() {}); // keep "finding…" visible
      } catch (_) {
        break;
      }
    }
    // Every relay timed out too.
    if (!mounted) return;
    _findingBreak = false;
    _partialResult = true;
    _fallbackHopsStripped = _fallbackOriginalHopCount;
    _error = MeshtasticTracerouteException(
      'No relay in the last known path responded.',
    );
    setState(() { _running = false; });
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

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context).trcTitle)),
        body: AnimatedBuilder(
          animation: widget.radio,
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
                      ? (_findingBreak ? 'Finding where path stops…' : l.trcRunning)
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
                if (_partialResult && _fallbackHopsStripped > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: _PartialResultBanner(
                      hopsStripped: _fallbackHopsStripped,
                      totalHops: _fallbackOriginalHopCount,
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
              ],
            );
          },
        ),
      );
}

/// Yellow banner shown when the incremental fallback found that some hops
/// in a previously-known path no longer respond.
class _PartialResultBanner extends StatelessWidget {
  const _PartialResultBanner({
    required this.hopsStripped,
    required this.totalHops,
  });

  final int hopsStripped;
  final int totalHops;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: NxPalette.amberBright.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(NxRadius.sm),
        border: Border.all(color: NxPalette.amberDeep.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: NxPalette.amberDeep, size: 18),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'Last $hopsStripped of $totalHops hop${hopsStripped == 1 ? '' : 's'} '
                'didn\'t respond — showing where path stops.',
                style: TextStyle(fontSize: 13, color: scheme.onSurface),
              ),
            ),
          ],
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
