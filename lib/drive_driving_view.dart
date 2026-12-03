import 'dart:async';

import 'package:flutter/material.dart';

import 'l10n/generated/app_localizations.dart';
import 'services/bastion_drive_log.dart';
import 'services/bastion_keep_screen_on.dart';
import 'services/bastion_preferences.dart';
import 'services/bastion_units.dart';
import 'services/meshtastic_radio_coordinator.dart';
import 'theme/notoryx_tokens.dart';
import 'track_log_page.dart';

/// The running drive in large type for a phone on a dashboard mount: Stop
/// at the top, the numbers below, and the screen kept on while it is open.
/// The numbers wrap into as many columns as fit, so it works upright or on
/// its side.
class DrivingView extends StatefulWidget {
  const DrivingView({super.key, required this.radio, required this.log});

  final MeshtasticRadioCoordinator radio;
  final BastionDriveLog log;

  @override
  State<DrivingView> createState() => _DrivingViewState();
}

class _DrivingViewState extends State<DrivingView> {
  /// Redraws the drive's time while nothing else changes.
  Timer? _clock;
  bool _busy = false;

  BastionDriveLog get log => widget.log;
  AppLocalizations get l => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    _clock = Timer.periodic(const Duration(seconds: 5), (_) {
      if (mounted && log.recording) setState(() {});
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() operation) async {
    if (_busy) return;
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await operation();
    } catch (error) {
      messenger.showSnackBar(SnackBar(content: Text('$error')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _stop() => _run(() async {
    final navigator = Navigator.of(context);
    await widget.radio.setCoverageRecording(false);
    if (mounted) navigator.pop();
  });

  Future<void> _resume() => _run(() => widget.radio.setCoverageRecording(true));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(l.drvDrivingView)),
    body: SafeArea(
      top: false,
      child: KeepScreenOn(
        child: ListenableBuilder(
          listenable: Listenable.merge([
            widget.radio,
            log,
            BastionPreferences.instance,
          ]),
          builder: (context, _) {
            final trip = log.current;
            if (trip == null)
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(NxSpace.md),
                  child: Text(l.drvDrivingNone, textAlign: TextAlign.center),
                ),
              );
            return _body(context, trip);
          },
        ),
      ),
    ),
  );

  Widget _body(BuildContext context, DriveTrip trip) {
    final theme = Theme.of(context);
    final units = BastionPreferences.instance.units;
    final s = log.summary(trip.id);
    const big = Size.fromHeight(64);
    return ListView(
      padding: NxSpace.page.safeBottom(context),
      children: [
        FilledButton.icon(
          key: const ValueKey('driving-stop'),
          style: FilledButton.styleFrom(
            minimumSize: big,
            backgroundColor: theme.colorScheme.error,
            foregroundColor: theme.colorScheme.onError,
          ),
          onPressed: _busy ? null : _stop,
          icon: const Icon(Icons.stop),
          label: Text(l.drvStop),
        ),
        const SizedBox(height: NxSpace.sm),
        Semantics(
          liveRegion: true,
          child: Row(
            children: [
              Icon(
                log.paused
                    ? Icons.pause_circle_outline
                    : Icons.fiber_manual_record,
                size: 20,
              ),
              const SizedBox(width: NxSpace.xs),
              Expanded(
                child: Text(
                  log.paused
                      ? l.drvPausedName(trip.name)
                      : '${l.drvRecording}: ${trip.name}',
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ],
          ),
        ),
        if (log.paused) ...[
          const SizedBox(height: NxSpace.xs),
          Text(l.drvPausedBanner),
          const SizedBox(height: NxSpace.sm),
          FilledButton.icon(
            key: const ValueKey('driving-resume'),
            style: FilledButton.styleFrom(minimumSize: big),
            onPressed: _busy || !widget.radio.isReady ? null : _resume,
            icon: const Icon(Icons.play_arrow),
            label: Text(l.drvResume),
          ),
        ],
        const SizedBox(height: NxSpace.sm),
        Wrap(
          spacing: NxSpace.sm,
          runSpacing: NxSpace.sm,
          children: [
            _stat(context, l.drvStatTime, TrackLogPage.duration(s.duration)),
            _stat(
              context,
              l.drvStatDistance,
              BastionUnitFormat.distance(s.meters, units),
            ),
            _stat(context, l.drvStatReadings, '${s.readings}'),
            _stat(context, l.drvStatNodes, '${s.nodes}'),
            _stat(context, l.drvStatNew, '${s.newNodes}'),
            _stat(
              context,
              l.drvStatBestSnr,
              s.bestSnr == null ? '—' : '${s.bestSnr!.toStringAsFixed(1)} dB',
            ),
          ],
        ),
        const SizedBox(height: NxSpace.sm),
        Text(l.drvDrivingAwake, style: theme.textTheme.bodySmall),
      ],
    );
  }

  /// One number in large type with its name under it, read out as one.
  Widget _stat(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Semantics(
      container: true,
      label: '$label: $value',
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 150, maxWidth: 240),
          child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(NxSpace.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(label, style: theme.textTheme.titleSmall),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
