import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Keeps the phone's screen on while [child] is shown, for screens meant
/// to be glanced at on a dashboard mount.
///
/// On Android this sets FLAG_KEEP_SCREEN_ON on the window through the
/// `notoryx/secure_screen` channel that MainActivity already listens on.
/// Elsewhere it does nothing. Nested screens keep it on until the last one
/// closes.
class KeepScreenOn extends StatefulWidget {
  /// Keeps the screen on while [child] is shown.
  const KeepScreenOn({super.key, required this.child});

  /// The screen to keep lit.
  final Widget child;

  /// The channel MainActivity listens on.
  static const channel = MethodChannel('notoryx/secure_screen');

  /// How many such screens are open now.
  @visibleForTesting
  static int get openCount => _open;

  static int _open = 0;

  static bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<void> _set(bool on) async {
    if (!_supported) return;
    try {
      await channel.invokeMethod<void>('setKeepOn', on);
    } on MissingPluginException {
      // An engine without the activity's handler (tests, a plugin host).
    } on PlatformException catch (e, s) {
      debugPrint('KeepScreenOn: could not set FLAG_KEEP_SCREEN_ON: $e\n$s');
    }
  }

  @override
  State<KeepScreenOn> createState() => _KeepScreenOnState();
}

class _KeepScreenOnState extends State<KeepScreenOn> {
  @override
  void initState() {
    super.initState();
    if (KeepScreenOn._open++ == 0) KeepScreenOn._set(true);
  }

  @override
  void dispose() {
    if (--KeepScreenOn._open == 0) KeepScreenOn._set(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
