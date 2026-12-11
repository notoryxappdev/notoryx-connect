// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tabHome => 'Home';

  @override
  String get tabNodes => 'Nodes';

  @override
  String get tabChats => 'Chats';

  @override
  String get tabMap => 'Map';

  @override
  String get tabTools => 'Tools';

  @override
  String get tabSettings => 'Settings';

  @override
  String get connOffline => 'Offline';

  @override
  String get connScanning => 'Scanning';

  @override
  String get connConnecting => 'Connecting';

  @override
  String get connSyncing => 'Syncing';

  @override
  String get connConnected => 'Connected';

  @override
  String get connError => 'Error';

  @override
  String radioStatus(String status) {
    return 'Radio: $status';
  }

  @override
  String radioStatusTip(String status) {
    return 'Radio: $status. Tap to manage.';
  }

  @override
  String get radioStatusHint => 'manage the radio';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolsSubtitle =>
      'Utilities for planning, testing and running a deployment.';

  @override
  String get toolsDoctor => 'Connection doctor';

  @override
  String get toolsDoctorSub =>
      'Find out why a radio won\'t connect or keeps dropping';

  @override
  String get tlTitle => 'Timeline';

  @override
  String get tlToolSub =>
      'Messages, new nodes, signal changes and waypoints in one feed';

  @override
  String get tlSubtitle =>
      'Kept on this phone for each radio. A signal change is a direct link moving by 6 dB or more.';

  @override
  String get tlSearch => 'Search the timeline';

  @override
  String get tlClearSearch => 'Clear search';

  @override
  String get tlKindMessages => 'Messages';

  @override
  String get tlKindNodes => 'New nodes';

  @override
  String get tlKindSignal => 'Signal changes';

  @override
  String get tlKindWaypoints => 'Waypoints';

  @override
  String tlShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '$count entry',
    );
    return '$_temp0';
  }

  @override
  String get tlEmpty =>
      'Nothing yet. Connect a radio and the timeline fills in as the mesh is heard.';

  @override
  String get tlNoMatch => 'Nothing matches these filters.';

  @override
  String get tlYouSent => 'You sent a message';

  @override
  String tlMessageFrom(String name) {
    return 'Message from $name';
  }

  @override
  String tlNodeJoined(String name) {
    return 'New node: $name';
  }

  @override
  String tlSignalUp(String name, String from, String to) {
    return 'Signal up: $name, $from → $to dB';
  }

  @override
  String tlSignalDown(String name, String from, String to) {
    return 'Signal down: $name, $from → $to dB';
  }

  @override
  String tlWaypoint(String name) {
    return 'Waypoint: $name';
  }

  @override
  String get toolsBeforeYouGo => 'Before you go';

  @override
  String get toolsChecklist => 'Deployment checklist';

  @override
  String get toolsBattery => 'Battery runtime';

  @override
  String get toolsBatterySub => 'Estimate hours from capacity and average draw';

  @override
  String get toolsCalculate => 'Calculate';

  @override
  String get toolsMeshTools => 'Mesh tools';

  @override
  String get toolsHealth => 'Mesh health & airtime';

  @override
  String get toolsHealthSub =>
      'How busy the channel is and how much your radio transmits';

  @override
  String get toolsLink => 'Link planner';

  @override
  String get toolsLinkSub =>
      'Check line of sight between two nodes over the terrain';

  @override
  String get toolsRange => 'Range test';

  @override
  String get toolsRangeSub =>
      'Log packets from a range test sender with signal and distance';

  @override
  String get toolsTraceroute => 'Traceroute';

  @override
  String get toolsStore => 'Store & forward';

  @override
  String get toolsStoreSub => 'Replay messages you missed from a router';

  @override
  String get toolsBeacons => 'Mesh beacons';

  @override
  String get toolsRecords => 'Records';

  @override
  String get toolsIncident => 'Incident log, templates & coverage';

  @override
  String get toolsIncidentSub => 'Saved field records and exports';

  @override
  String get toolsSignal => 'Signal';

  @override
  String get toolsTelemetry => 'Live telemetry';

  @override
  String get toolsNothingYet =>
      'Nothing received yet. Metrics appear when nodes send them.';

  @override
  String get toolsGuide => 'Bluetooth signal guide';

  @override
  String get toolsGuideSub => 'What the signal numbers (RSSI) mean';

  @override
  String get toolsScan => 'Scan for radios';

  @override
  String get toolsCheck0 => 'Radio charged';

  @override
  String get toolsCheck1 => 'Antenna attached';

  @override
  String get toolsCheck2 => 'Region configured';

  @override
  String get toolsCheck3 => 'Primary channel verified';

  @override
  String get toolsCheck4 => 'GPS / position policy checked';

  @override
  String toolsReady(int done, int total) {
    return '$done of $total ready';
  }

  @override
  String get toolsBatteryField => 'Battery (mAh)';

  @override
  String get toolsDrawField => 'Average draw (mA)';

  @override
  String toolsAboutHours(String hours) {
    return 'About $hours hours';
  }

  @override
  String get toolsTraceReady => 'Show the relay path to a node and back';

  @override
  String get toolsTraceOff => 'Connect to a radio to trace routes';

  @override
  String get tcOpen => 'Trace card';

  @override
  String get tcTitle => 'Trace card';

  @override
  String tcFrom(String name) {
    return 'From $name';
  }

  @override
  String tcTo(String name) {
    return 'To $name';
  }

  @override
  String tcSentAt(String time) {
    return 'Sent $time';
  }

  @override
  String tcRoundTrip(String seconds) {
    return 'Round trip $seconds s';
  }

  @override
  String tcRelays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relays',
      one: '$count relay',
      zero: 'Direct, no relays',
    );
    return '$_temp0';
  }

  @override
  String tcDistance(String distance) {
    return 'About $distance as drawn';
  }

  @override
  String tcWeakest(String snr) {
    return 'Weakest link $snr';
  }

  @override
  String get tcThere => 'Route there';

  @override
  String get tcBack => 'Route back';

  @override
  String get tcBackUnknown => 'Not reported by this firmware';

  @override
  String get tcStart => 'Start';

  @override
  String get tcSnrUnknown => 'SNR unknown';

  @override
  String get tcNoMap =>
      'Not enough positions to draw the route. At least two nodes on it need a known position.';

  @override
  String tcMapLabel(String sender, String stops) {
    return 'Sketch of the round trip from $sender through $stops';
  }

  @override
  String tcUnplaced(String names) {
    return 'No position for $names, so the line goes straight past.';
  }

  @override
  String get tcShareImage => 'Share image';

  @override
  String get tcShareText => 'Share text';

  @override
  String get tcShareFailed => 'Couldn\'t open the share sheet.';

  @override
  String get toolsBeaconsSub =>
      'Hear mesh invitations nearby and send your own';

  @override
  String toolsBeaconsHeard(int count) {
    return '$count heard • send your own';
  }

  @override
  String toolsReporting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes reporting device metrics',
      one: '$count node reporting device metrics',
    );
    return '$_temp0';
  }

  @override
  String get toolsTelemetryOff => 'Connect to a radio to receive telemetry';

  @override
  String toolsBatteryPct(int pct) {
    return 'Battery $pct%';
  }

  @override
  String toolsChannelBusy(String pct) {
    return 'Channel busy $pct%';
  }

  @override
  String toolsTransmitting(String pct) {
    return 'Transmitting $pct%';
  }

  @override
  String get toolsSigExcellent => 'Excellent, very close';

  @override
  String get toolsSigStrong => 'Strong';

  @override
  String get toolsSigUsable => 'Usable';

  @override
  String get toolsSigWeak => 'Weak';

  @override
  String get toolsSigVeryWeak => 'Very weak, may drop';

  @override
  String get toolsScanning => 'Scanning…';

  @override
  String toolsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bluetooth devices found',
      one: '$count Bluetooth device found',
    );
    return '$_temp0';
  }

  @override
  String get deliveryReceived => 'Received';

  @override
  String get deliveryQueued => 'Queued';

  @override
  String get deliverySent => 'Sent';

  @override
  String get deliveryHeardByMesh => 'Heard by mesh';

  @override
  String get deliveryWhyNoRelay =>
      'No other radio repeated it. Nobody may be in range: move higher or closer to a repeater, then send again.';

  @override
  String get deliveryAskingForKey =>
      'Asked them for their key. Sending again in a moment.';

  @override
  String get deliveryWhyDisconnected =>
      'Not confirmed: the radio disconnected before a receipt came back. It may still have arrived.';

  @override
  String get whyTitle => 'Why didn\'t it arrive?';

  @override
  String get whyTryThis => 'Try this';

  @override
  String get whyNeverHeard => 'Your radio has never heard them.';

  @override
  String get whyDirect => 'Heard directly, no relays.';

  @override
  String get whyKeyKnown => 'Your radio has their key.';

  @override
  String get whyKeyUnknown => 'Your radio doesn\'t have their key yet.';

  @override
  String get whyTipKey =>
      'Wait until their radio shows up in Nodes again so your radio learns their key, then send again.';

  @override
  String get whyTipTheirKey =>
      'Their radio doesn\'t know yours yet. Send them a channel message so your radio is heard, then try again.';

  @override
  String get whyTipAway =>
      'They haven\'t been heard lately. Their radio may be off or out of range; try again later.';

  @override
  String get whyTipFar =>
      'They are several relays away. Move higher or closer to a repeater.';

  @override
  String get whyTipWeak =>
      'Their signal is weak. Move higher, go outside, or point the antenna straight up.';

  @override
  String get whyTipWait =>
      'Your radio hit its sending limit. Wait a few minutes, then send again.';

  @override
  String get whyTipDisconnected =>
      'Reconnect the radio. If a receipt turns up, the message changes to Delivered by itself.';

  @override
  String get whyTipRetry =>
      'Send it again. Mesh messages sometimes collide with other traffic.';

  @override
  String whyLastHeard(String ago) {
    return 'Last heard $ago.';
  }

  @override
  String whyHops(int hops) {
    return '$hops relays away.';
  }

  @override
  String whySnr(String snr) {
    return 'Signal to noise $snr dB.';
  }

  @override
  String get deliveryDelivered => 'Delivered';

  @override
  String get deliveryFailed => 'Not delivered';

  @override
  String get hopsDirect => 'Direct';

  @override
  String hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops',
      one: '$count hop',
    );
    return '$_temp0';
  }

  @override
  String get chatsNoMention => 'No nodes heard yet to mention.';

  @override
  String get chatsMentionNode => 'Mention a node';

  @override
  String get chatsViaMqttFull =>
      'Arrived over MQTT (the internet), not over the air';

  @override
  String get chatsPathUnknown => 'Path not reported by the sender\'s firmware';

  @override
  String get chatsHeardDirect => 'Heard directly, no relays';

  @override
  String chatsLastThrough(String name) {
    return ', last through $name';
  }

  @override
  String chatsLastThroughEnding(String hex) {
    return ', last through a node ending in $hex';
  }

  @override
  String chatsCameThrough(int hops, String via) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Came through $hops relays$via',
      one: 'Came through $hops relay$via',
    );
    return '$_temp0';
  }

  @override
  String get chatsReply => 'Reply';

  @override
  String chatsReplyTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get chatsCancelReply => 'Cancel reply';

  @override
  String get chatsReact => 'React';

  @override
  String chatsReactEmoji(String emoji) {
    return 'React $emoji';
  }

  @override
  String get chatsNoSignal => 'No signal reading';

  @override
  String get chatsUnpin => 'Unpin';

  @override
  String get chatsPin => 'Pin';

  @override
  String get chatsCopyText => 'Copy text';

  @override
  String get chatsCopied => 'Message copied';

  @override
  String chatsReactionFailed(String error) {
    return 'Reaction not sent: $error';
  }

  @override
  String chatsSendFailed(String error) {
    return 'Message not sent: $error';
  }

  @override
  String get chatsYou => 'You';

  @override
  String get chatsYouLower => 'you';

  @override
  String chatsChannelN(int n) {
    return 'Channel $n';
  }

  @override
  String get chatsReactHint => 'react to this message';

  @override
  String get chatsViaMqtt => 'via MQTT';

  @override
  String get chatsPinned => 'Pinned';

  @override
  String get chatsMentionsYou => 'Mentions you';

  @override
  String chatsReactions(String list) {
    return 'Reactions: $list';
  }

  @override
  String chatsReactionFrom(String emoji, String name) {
    return '$emoji from $name';
  }

  @override
  String get chatsConnectedSub => 'Connected. Messages send right away.';

  @override
  String get chatsOfflineSub =>
      'Offline. Messages wait in a queue and send when your radio connects.';

  @override
  String get chatsStorageProblem => 'Message storage problem';

  @override
  String get chatsFilterShowing =>
      'Showing messages that match your word filters';

  @override
  String chatsFilterHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages hidden by your word filters',
      one: '$count message hidden by your word filters',
    );
    return '$_temp0';
  }

  @override
  String get chatsHide => 'Hide';

  @override
  String get chatsShow => 'Show';

  @override
  String get chatsStatLink => 'Link';

  @override
  String get chatsOnline => 'Online';

  @override
  String get chatsStatMessages => 'Messages';

  @override
  String get chatsStatQueued => 'Queued';

  @override
  String get chatsNewMessage => 'New message';

  @override
  String get chatsKeyChanged => 'Security key changed';

  @override
  String chatsKeyChangedBody(String name) {
    return '$name now shows a different key. Check with its owner before sending anything private. Open the node to review or trust the new key.';
  }

  @override
  String get chatsTo => 'To';

  @override
  String get chatsEveryone => 'Everyone on the channel';

  @override
  String chatsDirect(String name) {
    return 'Direct • $name';
  }

  @override
  String get chatsChannelLabel => 'Channel';

  @override
  String get chatsChannelBroadcast => 'Channel 0 • Broadcast';

  @override
  String chatsChannelOffline(int n) {
    return 'Channel $n • Offline';
  }

  @override
  String chatsChannelNamed(int n, String name) {
    return 'Channel $n • $name';
  }

  @override
  String get chatsDefault => 'Default';

  @override
  String chatsMessageChannel(int n) {
    return 'Message Channel $n';
  }

  @override
  String chatsMessageNode(String name) {
    return 'Message $name';
  }

  @override
  String get chatsSend => 'Send';

  @override
  String chatsAirtime(int used, int max, String seconds) {
    return '$used/$max · ≈$seconds s on air';
  }

  @override
  String get chatsQuickReplies => 'Quick replies';

  @override
  String get chatsMessages => 'Messages';

  @override
  String get chatsHoldHint => 'Hold a message for more';

  @override
  String get chatsSearch => 'Search message history';

  @override
  String get chatsClearSearch => 'Clear search';

  @override
  String get chatsNoMatches => 'No matches';

  @override
  String get chatsNoMatchesBody => 'No messages match your search.';

  @override
  String get chatsEmpty => 'No mesh messages yet';

  @override
  String get chatsEmptyBody =>
      'Channel and direct messages appear here once your radio hears them.';

  @override
  String get chatsNewAbove => 'New messages above';

  @override
  String get chatsAutoReplies => 'Automatic replies';

  @override
  String get chatsBot => 'Bot mode';

  @override
  String get chatsBotOn =>
      'On. Replies to direct messages and answers !help and !status, within quiet hours and airtime limits.';

  @override
  String get chatsBotOff => 'Off. No automatic replies are sent.';

  @override
  String get chatsBotReply => 'Bot reply message';

  @override
  String get chatsBotReplyField => 'Message to send while Bot mode is on';

  @override
  String chatsBotReplyHint(String hops, String hopsEmoji, String snr) {
    return 'You can use $hops for how many hops the message took, $hopsEmoji for the same as an emoji, and $snr for its signal in dB.';
  }

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonConnect => 'Connect';

  @override
  String get commonDisconnect => 'Disconnect';

  @override
  String get agoNow => 'just now';

  @override
  String agoMin(int n) {
    return '$n min ago';
  }

  @override
  String agoHours(int n) {
    return '$n h ago';
  }

  @override
  String agoDays(int n) {
    return '$n d ago';
  }

  @override
  String get rssiStrong => 'Strong Bluetooth signal';

  @override
  String get rssiUsable => 'Usable Bluetooth signal';

  @override
  String get rssiWeak => 'Weak Bluetooth signal';

  @override
  String get rssiVeryWeak => 'Very weak Bluetooth signal';

  @override
  String get heardAny => 'Any time';

  @override
  String get heardHour => '1 hour';

  @override
  String get heardDay => '24 hours';

  @override
  String get heardWeek => '7 days';

  @override
  String nodesConnectFailed(String error) {
    return 'Could not connect: $error';
  }

  @override
  String nodesUsbFailed(String error) {
    return 'Could not connect over USB: $error';
  }

  @override
  String nodesNotesFor(String name) {
    return 'Notes for $name';
  }

  @override
  String get nodesNotesHint => 'Location, antenna, observations…';

  @override
  String nodesConnectedTo(String name) {
    return 'Connected to $name.';
  }

  @override
  String get nodesYourRadio => 'your radio';

  @override
  String get nodesFindRadio =>
      'Find your radio nearby and connect over Bluetooth.';

  @override
  String get nodesRadiosFound => 'Radios found';

  @override
  String get nodesMeshNodes => 'Mesh nodes';

  @override
  String get nodesStatus => 'Status';

  @override
  String get nodesConnProblem => 'Connection problem';

  @override
  String get nodesDiagnose => 'Diagnose';

  @override
  String get nodesNearby => 'Radios nearby';

  @override
  String get nodesLooking => 'Looking for radios…';

  @override
  String get nodesStopScan => 'Stop scan';

  @override
  String get nodesRadio => 'Radio';

  @override
  String get nodesOverUsb => 'Over USB';

  @override
  String get nodesOverWifi => 'Over Wi-Fi';

  @override
  String get nodesOverBluetooth => 'Over Bluetooth';

  @override
  String get nodesConnectWifi => 'Connect over Wi-Fi';

  @override
  String get nodesConnectUsb => 'Connect over USB';

  @override
  String get nodesNoRadios => 'No radios found yet';

  @override
  String get nodesNoRadiosBody =>
      'Turn your radio on, keep it close, then tap Scan for radios.';

  @override
  String get nodesTryDemo => 'No radio? Try the demo';

  @override
  String get nodesMeshtasticRadio => 'Meshtastic radio';

  @override
  String get nodesBluetoothDevice => 'Bluetooth device';

  @override
  String nodesCount(int count) {
    return 'Mesh nodes ($count)';
  }

  @override
  String nodesCountOf(int shown, int total) {
    return 'Mesh nodes ($shown of $total)';
  }

  @override
  String nodesNoneHeard(String window) {
    return 'No nodes heard in the last $window';
  }

  @override
  String get nodesPickLonger => 'Pick a longer time to see older nodes.';

  @override
  String get nodesShowAll => 'Show all nodes';

  @override
  String get nodesHealth => 'Mesh health';

  @override
  String get nodesDetails => 'Details';

  @override
  String get nodesKnown => 'Known nodes';

  @override
  String get nodesWaiting => 'Waiting to send';

  @override
  String get nodesSignalQuality => 'Signal quality';

  @override
  String nodesSignalSummary(int count, String snr) {
    return '$count messages heard • latest signal-to-noise $snr';
  }

  @override
  String get nodesNotMeasured => 'not yet measured';

  @override
  String nodesSignalHistory(int count) {
    return 'Signal history of the last $count messages';
  }

  @override
  String get nodesSignalStarts =>
      'Signal history starts when another node sends a message.';

  @override
  String get nodesMeasuredFrom => 'Measured from received text messages only.';

  @override
  String get nodesEncounters => 'Saved encounters';

  @override
  String nodesSeen(int count, String when) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seen $count times • last $when',
      one: 'Seen $count time • last $when',
    );
    return '$_temp0';
  }

  @override
  String get nodesTapNotes => 'Tap to add notes';

  @override
  String get nodesRemoveFav => 'Remove favorite';

  @override
  String get nodesAddFav => 'Add to favorites';

  @override
  String get nodesMore => 'More';

  @override
  String get nodesFieldTools => 'Field tools';

  @override
  String get nodesFieldToolsSub =>
      'Signal reference, checklists, backups and more';

  @override
  String get nodesReadyBanner =>
      'Your radio is connected. Nodes update live as they are heard.';

  @override
  String get nodesHelpBanner =>
      'Tap Scan for radios, then Connect. The app checks it is a Meshtastic radio and downloads its node list before it is ready to use.';

  @override
  String get nodesHeardWithin => 'Show nodes heard within';

  @override
  String get nodesWifiHelp =>
      'For radios with Wi-Fi or Ethernet turned on. Your phone must be on the same network.';

  @override
  String get nodesAddress => 'Radio address';

  @override
  String get nodesAddressHint => 'e.g. 192.168.1.42 or meshtastic.local';

  @override
  String get nodesPort => 'Port';

  @override
  String get nodesLinkTcp => 'TCP';

  @override
  String get nodesLinkWebSocket => 'WebSocket';

  @override
  String get nodesWebSocketHelp =>
      'Firmware 2.8.3 or newer on ESP32 radios and Linux nodes. Usually port 80.';

  @override
  String get nodesPortHelp => 'Meshtastic uses 4403';

  @override
  String get nodesUsbHelp =>
      'Plug the radio into the phone with a USB data cable (an OTG adapter may be needed). Android asks for permission the first time.';

  @override
  String nodesUsbListFailed(String error) {
    return 'Could not list USB devices: $error';
  }

  @override
  String get nodesNoUsb => 'No USB devices found';

  @override
  String get nodesNoUsbBody =>
      'Check the cable carries data, not just power, then refresh.';

  @override
  String nodesLikelyRadio(String chip) {
    return 'Likely a radio • $chip';
  }

  @override
  String get nodesOtherUsb => 'Other USB device';

  @override
  String get nodesRefresh => 'Refresh';

  @override
  String get setRadioSec => 'Radio';

  @override
  String get setRadioConfig => 'Radio configuration';

  @override
  String get setIdentity => 'Node identity';

  @override
  String get setChange => 'Change radio settings';

  @override
  String get setChangeSub => 'Owner, LoRa, channels, device role and position';

  @override
  String get setDeviceLora => 'Device & LoRa';

  @override
  String get setChannels => 'Channels';

  @override
  String get setModules => 'Modules';

  @override
  String get setShareLoc => 'Share phone location with mesh';

  @override
  String get setPrecision => 'Location precision';

  @override
  String get setPrecisionSub => 'Rounded on this phone before it is sent';

  @override
  String get setLowPower => 'Low-power field mode';

  @override
  String get setApp => 'App';

  @override
  String get setWidget => 'Show messages on the home-screen widget';

  @override
  String get setYourData => 'Your data';

  @override
  String get setRadioBackup => 'Encrypted radio backup';

  @override
  String get setRadioBackupSub =>
      'Save or restore settings and channel keys, protected by a password';

  @override
  String get setPhoneBackup => 'Phone data backup';

  @override
  String get setPhoneBackupSub =>
      'Chats, nodes, waypoints, records and settings, for moving to a new phone';

  @override
  String get setPrivacy => 'Privacy & data';

  @override
  String get setPrivacySub =>
      'What is stored and sent; delete chat history or all phone data';

  @override
  String get setDemo => 'Demo mode';

  @override
  String get setAbout => 'About';

  @override
  String get setLicenses => 'Third-party licenses';

  @override
  String get supportReportTitle => 'Support report';

  @override
  String get supportReportSettingsSub =>
      'A text report to send when asking for help';

  @override
  String get supportReportIntro =>
      'This report helps someone work out what went wrong. It lists the app and radio versions, your on/off settings, recent app errors and the connection log. The app never sends it: you choose where it goes.';

  @override
  String get supportReportLeftOut =>
      'Left out: keys, messages, positions, node names and IDs, e-mail addresses and your radio\'s name.';

  @override
  String get supportReportCopy => 'Copy';

  @override
  String get supportReportCopied => 'Support report copied.';

  @override
  String get supportReportShare => 'Share';

  @override
  String get supportReportPreview => 'What will be shared';

  @override
  String get setReadAloud => 'Read messages aloud';

  @override
  String get setReadSub =>
      'Uses the phone\'s text-to-speech, including with the screen off';

  @override
  String get setMqttTitle => 'Carry MQTT through this phone';

  @override
  String get setBackground => 'Background connection';

  @override
  String get setOpenSettings => 'Open settings';

  @override
  String get setOfflineTiles => 'Offline map tiles';

  @override
  String get setClear => 'Clear';

  @override
  String get setAlerts => 'Field alerts';

  @override
  String get setAlertsSub =>
      'Phone notifications only; nothing is sent over the mesh';

  @override
  String get setLowBattery => 'Low battery';

  @override
  String get setThreshold => 'Battery threshold';

  @override
  String get setNewNode => 'New node';

  @override
  String get setNewNodeSub => 'Your radio hears a node for the first time';

  @override
  String get setFavQuiet => 'Favorite goes quiet';

  @override
  String get setMeshQuiet => 'Mesh goes quiet';

  @override
  String get setMeshQuietSub =>
      'Half or more of the nodes you were hearing stop being heard';

  @override
  String get setQuietAfter => 'Quiet after';

  @override
  String get setRadioData => 'Radio data';

  @override
  String get setRadioDataSub =>
      'Lost or replaced a radio? Move its messages, nodes and history to the new one';

  @override
  String get setMoveToConnected => 'Move to connected';

  @override
  String get setDataUnreadable => 'Radio data could not be read.';

  @override
  String get setNoData => 'No radio data on this phone yet.';

  @override
  String get setFilters => 'Filters';

  @override
  String get setFilterHelp =>
      'Incoming messages with these words are hidden, not deleted.';

  @override
  String get setShowFiltered => 'Show filtered messages';

  @override
  String get setIgnored => 'Ignored';

  @override
  String get setUnignore => 'Unignore';

  @override
  String get setMuted => 'Muted';

  @override
  String get setUnmute => 'Unmute';

  @override
  String get setOffLoc => 'Off. Your phone location is never sent.';

  @override
  String get setOnNoRadio => 'On. Starts when a radio is connected.';

  @override
  String get setOnNoFix => 'On. Waiting for a GPS fix.';

  @override
  String setOnSent(String time) {
    return 'On. Last sent $time.';
  }

  @override
  String get setSubtitle => 'Your radio, how the app behaves, and your data.';

  @override
  String get setCanChange => 'Connected • settings can be changed';

  @override
  String setReadOnly(String version, String minimum, String url) {
    return 'Read-only: firmware $version is older than $minimum. Update at $url.';
  }

  @override
  String get setConnectToView =>
      'Connect to a radio to view and change its settings';

  @override
  String get setWaitingNode => 'Waiting for this radio\'s node information';

  @override
  String get setNoLong => 'No long name';

  @override
  String get setNoShort => 'No short name';

  @override
  String get setNoId => 'ID not reported';

  @override
  String setConfigWait(int count) {
    return 'Not received yet ($count configuration messages)';
  }

  @override
  String setChannelWait(int count) {
    return 'Not received yet ($count channel messages)';
  }

  @override
  String setModulesSub(int count) {
    return '$count module messages received. Change them in radio settings.';
  }

  @override
  String setShareLocSub(String status) {
    return '$status\nUsed when the radio has no GPS of its own. Updates every 5 min, or sooner when you move.';
  }

  @override
  String get setPrecise => 'Precise';

  @override
  String setAbout2(String distance) {
    return 'About $distance';
  }

  @override
  String get setLowPowerSub =>
      'Shared location uses balanced GPS and updates every 15 min, or after 200 m of movement. The radio link and coverage recording are unchanged.';

  @override
  String get setWidgetSub =>
      'Off: the widget shows only how many messages are unread. On: it also shows the sender and text, which anyone holding the phone can see.';

  @override
  String get setWidgetTrack => 'Track a node';

  @override
  String get setWidgetTrackSub =>
      'Show one node\'s status at a glance on the widget.';

  @override
  String get setWidgetTrackNone => 'No node selected';

  @override
  String get setWidgetTrackTitle => 'Track a node on the widget';

  @override
  String get setWidgetTrackClear => 'No tracking';

  @override
  String get setDemoSub =>
      'Explore the app with a pretend radio and mesh. Nothing is sent, and your own messages and settings are left alone.';

  @override
  String get setDevBuild => 'Development build • Independent mesh companion';

  @override
  String get setConnection => 'Connection';

  @override
  String get setConnectionSub =>
      'Bluetooth LE • Safety mode on: no unverified device is treated as a mesh node';

  @override
  String get setTrademark => 'Trademark & compatibility';

  @override
  String get setDevWarning =>
      'Do not rely on this development build as your only way to call for help.';

  @override
  String get setChannelsKept => 'Channel messages kept';

  @override
  String setChannelsDeleted(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Channel messages deleted after $days days',
      one: 'Channel messages deleted after $days day',
    );
    return '$_temp0';
  }

  @override
  String setNewestPer(String count) {
    return 'newest $count per conversation';
  }

  @override
  String get setReadOn => 'read aloud on';

  @override
  String get setDeleteOld => 'Delete old channel messages';

  @override
  String get setDirectKept => 'Direct messages are always kept';

  @override
  String get setNever => 'Never';

  @override
  String setAfterDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'After $days days',
      one: 'After $days day',
    );
    return '$_temp0';
  }

  @override
  String get setHistory => 'Message history';

  @override
  String get setHistoryHelp =>
      'Per channel or direct conversation. A lower limit deletes older messages.';

  @override
  String setKeepNewest(String count) {
    return 'Keep newest $count';
  }

  @override
  String get setMqttOff => 'Off. Uses your phone\'s data when on.';

  @override
  String get setMqttWait => 'On. Waits for your radio.';

  @override
  String get setMqttNoConfig =>
      'Your radio isn\'t set to use this. Turn on MQTT and \"Proxy to client\" in its settings.';

  @override
  String setMqttConnected(String host, int up, int down, String kb) {
    return 'Connected to $host. $up sent, $down received, about $kb KB of data.';
  }

  @override
  String setMqttConnecting(String host) {
    return 'Connecting to $host…';
  }

  @override
  String get setMqttFailed => 'Couldn\'t connect.';

  @override
  String get setMqttStarting => 'Starting…';

  @override
  String get setBgOptimized =>
      'Battery optimization can pause NOTORYX Connect when it is not on screen and drop the radio link. Set its battery use to Unrestricted to stay connected.';

  @override
  String get setBgAllowed =>
      'Allowed to run in the background. A notification shows while a radio is connected.';

  @override
  String get setSizeUnknown => 'Size unknown';

  @override
  String setMbSaved(String mb) {
    return '$mb MB saved';
  }

  @override
  String get setTilesHelp =>
      'Map areas you view online stay available offline for a year (up to 500 MB).';

  @override
  String get setAlertSaveFailed =>
      'Alert settings apply now, but could not be saved.';

  @override
  String setLowBatterySub(int pct) {
    return 'Your radio or a favorite reports $pct% or less';
  }

  @override
  String setFavQuietSub(String time) {
    return 'A favorite is not heard for $time while connected';
  }

  @override
  String get setTheConnected => 'the connected radio';

  @override
  String setMoveTitle(String label) {
    return 'Move $label?';
  }

  @override
  String setMoveBody(String to, String id) {
    return 'Its messages, offline queue, NodeVault history, trails and telemetry history move to $to. Whatever $to already has is kept, so nothing is overwritten. $id then no longer has an entry of its own.\n\nTo be safe, make a phone data backup first.';
  }

  @override
  String get setMove => 'Move';

  @override
  String setMoved(String label, String to) {
    return 'Moved $label to $to.';
  }

  @override
  String setDataCounts(int messages, int nodes, int trails) {
    return '$messages messages • $nodes nodes • $trails trails';
  }

  @override
  String get setConnectNew =>
      'Connect to the new radio to move an old radio\'s data to it.';

  @override
  String setFilterCounts(int ignored, int muted, int words) {
    return '$ignored ignored • $muted muted • $words filtered words';
  }

  @override
  String get setFilteredWords => 'Filtered words';

  @override
  String get setWordField => 'Word or phrase';

  @override
  String get setAddWord => 'Add filtered word';

  @override
  String setRemoveWord(String word) {
    return 'Remove $word';
  }

  @override
  String get setIgnoredMuted => 'Ignored and muted nodes';

  @override
  String get setNoneIgnored => 'None. Open a node to ignore or mute it.';

  @override
  String get chatsForward => 'Forward';

  @override
  String get chatsForwardTo => 'Forward to';

  @override
  String get chatsForwardReview => 'Check the message, then tap Send.';

  @override
  String chatsChannelNumbered(int index, String name) {
    return 'Channel $index: $name';
  }

  @override
  String get chatsSchedule => 'Send later';

  @override
  String get chatsSchedule15 => 'In 15 minutes';

  @override
  String get chatsSchedule60 => 'In 1 hour';

  @override
  String get chatsSchedule240 => 'In 4 hours';

  @override
  String get chatsScheduleTomorrow => 'Tomorrow at 8:00';

  @override
  String get chatsSchedulePick => 'Pick a date and time';

  @override
  String get chatsScheduleNote =>
      'Goes out only while the app is running and the radio is connected.';

  @override
  String chatsScheduleFull(int max) {
    return 'You can schedule up to $max messages.';
  }

  @override
  String get chatsScheduled => 'Scheduled';

  @override
  String chatsScheduledFor(String day, String time) {
    return '$day at $time';
  }

  @override
  String get chatsScheduleMissed =>
      'Not sent: the radio was not connected in time';

  @override
  String get chatsScheduleCancel => 'Cancel scheduled message';

  @override
  String get mapNoPositions => 'No node has reported a position yet';

  @override
  String get mapConnectForPositions => 'Connect a radio to show node positions';

  @override
  String mapPlaced(int placed, int total) {
    return '$placed of $total nodes placed';
  }

  @override
  String mapWaypointCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count waypoints',
      one: '$count waypoint',
    );
    return '$_temp0';
  }

  @override
  String get mapLongPressHint => 'Long-press the map to drop a waypoint';

  @override
  String get mapHeardWithin => 'Show nodes heard within';

  @override
  String get mapHeardAny => 'Heard any time';

  @override
  String get mapHeardHour => 'Heard in last hour';

  @override
  String get mapHeardDay => 'Heard in last 24 hours';

  @override
  String get mapHeardWeek => 'Heard in last 7 days';

  @override
  String get mapShowStreet => 'Show street map';

  @override
  String get mapShowTopo => 'Show topographic map';

  @override
  String get mapLinkPlanner => 'Link planner';

  @override
  String get mapRallyRoutes => 'Rally points & routes';

  @override
  String get mapTeam => 'Team';

  @override
  String get mapZones => 'Zones';

  @override
  String get mapLayers => 'Map layers';

  @override
  String get mapLayersHelp =>
      'Routes, tracks and places from GPX, KML or GeoJSON files. They stay on this phone and are never sent over the mesh.';

  @override
  String get mapLayersEmpty => 'No map files imported yet.';

  @override
  String get mapLayerImport => 'Import GPX, KML or GeoJSON';

  @override
  String get mapLayerUnreadable =>
      'That file has no points or lines the app can read.';

  @override
  String mapLayerCounts(int points, int lines) {
    return '$points places, $lines lines';
  }

  @override
  String mapLayerRemove(String name) {
    return 'Remove $name';
  }

  @override
  String mapLayerAdded(String name, int points, int lines) {
    return 'Added $name: $points places, $lines lines';
  }

  @override
  String mapLayerTooMany(int max) {
    return 'You can keep up to $max map layers. Remove one first.';
  }

  @override
  String mapLayerFrom(String name) {
    return 'From $name';
  }

  @override
  String get mapExportGpx => 'Export GPX';

  @override
  String get mapHideTrails => 'Hide trails';

  @override
  String get mapShowTrails => 'Show trails';

  @override
  String get mapHideLinks => 'Hide radio links';

  @override
  String get mapShowLinks => 'Show radio links';

  @override
  String get mapShowAll => 'Show all nodes';

  @override
  String mapPlanHint(int max) {
    return 'Tap the map to add stops, in order. Up to $max.';
  }

  @override
  String mapPlanProgress(int count, int max, String distance) {
    return '$count of $max stops • $distance';
  }

  @override
  String get mapUndo => 'Undo';

  @override
  String get mapShareRoute => 'Share route';

  @override
  String get mapRallyIntro =>
      'Rally points are where everyone should meet. Drop one with a long-press and choose \"Rally point\". Routes are shared as numbered waypoints, so other Meshtastic apps see the stops too.';

  @override
  String get mapRallyPoints => 'Rally points';

  @override
  String get mapNoneYet => 'None yet.';

  @override
  String mapDistanceOfYou(String distance, String direction) {
    return '$distance $direction of you';
  }

  @override
  String get mapNoOwnPosition => 'Your radio has no position yet';

  @override
  String get mapShowOnMap => 'Show on map';

  @override
  String get mapRoutes => 'Routes';

  @override
  String mapStops(int count) {
    return '$count stops';
  }

  @override
  String mapStopsHeard(int heard, int count) {
    return '$heard of $count stops heard';
  }

  @override
  String get mapFromYou => 'from you';

  @override
  String mapFromNode(String name) {
    return 'from $name';
  }

  @override
  String get mapPlanRoute => 'Plan a route';

  @override
  String get mapConnectForRoutes => 'Connect a radio to share routes';

  @override
  String mapRouteShared(int count) {
    return 'Route shared: $count stops on channel 0.';
  }

  @override
  String mapRouteStopped(int sent, int count, String error) {
    return 'Route stopped after $sent of $count stops: $error';
  }

  @override
  String mapGpxExported(int waypoints, int trails) {
    return 'Exported $waypoints waypoints and $trails trails as GPX.';
  }

  @override
  String mapGpxFailed(String error) {
    return 'Could not export GPX: $error';
  }

  @override
  String get mapWatchTrip => 'Trip contacts';

  @override
  String get mapWatchFavorites => 'Favorites';

  @override
  String get mapWatchAll => 'All nodes';

  @override
  String get mapAlertArrive => 'arrive';

  @override
  String get mapAlertLeave => 'leave';

  @override
  String get mapAlertBoth => 'arrive or leave';

  @override
  String get mapZonesIntro =>
      'Get a phone alert when someone arrives at or leaves a place, like camp or the trailhead. Alerts need the radio connected; nothing is sent over the mesh.';

  @override
  String get mapNoZones => 'No zones yet.';

  @override
  String mapZoneSummary(String radius, String watch, String alert) {
    return '$radius radius • $watch • alert when they $alert';
  }

  @override
  String mapDeleteZone(String name) {
    return 'Delete $name';
  }

  @override
  String get mapAddZone => 'Add zone at map center';

  @override
  String get mapTeamIntro =>
      'Your trip contacts. Tap one to find them on the map.';

  @override
  String get mapNoTeam => 'No trip contacts yet';

  @override
  String get mapNoTeamHint =>
      'Add up to 6 people on HOME → Trip. They show here and stand out on the map.';

  @override
  String get mapFreshOk => 'OK';

  @override
  String get mapFreshQuiet => 'QUIET';

  @override
  String get mapFreshLost => 'LOST';

  @override
  String get mapConnectForWaypoints => 'Connect a radio to share waypoints.';

  @override
  String mapWaypointShared(String name) {
    return 'Waypoint \"$name\" shared on channel 0.';
  }

  @override
  String mapWaypointFailed(String error) {
    return 'Could not share waypoint: $error';
  }

  @override
  String get mapNeverExpires => 'Never expires';

  @override
  String mapExpires(String time) {
    return 'Expires $time';
  }

  @override
  String mapSharedBy(String name) {
    return 'Shared by $name';
  }

  @override
  String get mapLocked => 'Locked to its creator';

  @override
  String get mapDeleteEveryone => 'Delete for everyone';

  @override
  String mapDeleted(String name) {
    return 'Deleted \"$name\".';
  }

  @override
  String mapDeleteFailed(String error) {
    return 'Could not delete: $error';
  }

  @override
  String get mapAddZoneHere => 'Add zone here';

  @override
  String get mapUnknown => 'unknown';

  @override
  String mapFromThisRadio(String distance) {
    return '$distance from this radio';
  }

  @override
  String mapPositionHeard(String position, String heard) {
    return 'Position: $position • Heard: $heard';
  }

  @override
  String get mapDirect => 'direct';

  @override
  String get mapBatteryExternal => 'Battery: external power';

  @override
  String mapBattery(int level) {
    return 'Battery: $level%';
  }

  @override
  String get mapOpenDetails => 'Open details';

  @override
  String get mapThisRadioSuffix => ', this radio';

  @override
  String mapTripContactSuffix(String summary) {
    return ', trip contact, $summary';
  }

  @override
  String get mapRallyPoint => 'Rally point';

  @override
  String get mapWaypoint => 'Waypoint';

  @override
  String get mapExpireHour => '1 hour';

  @override
  String get mapExpireDay => '1 day';

  @override
  String get mapExpireWeek => '1 week';

  @override
  String get mapExpireNever => 'Never';

  @override
  String get mapNewWaypoint => 'New waypoint';

  @override
  String get mapName => 'Name';

  @override
  String get mapDescription => 'Description (optional)';

  @override
  String get mapRallySub => 'Where everyone should meet';

  @override
  String get mapExpiresAfter => 'Expires after';

  @override
  String get mapOnlyMe => 'Only I can edit or delete';

  @override
  String get mapSharedChannel0 => 'Shared with everyone on channel 0.';

  @override
  String get mapShare => 'Share';

  @override
  String get mapNewZone => 'New zone';

  @override
  String mapCenteredOn(String lat, String lon) {
    return 'Centered on $lat, $lon';
  }

  @override
  String get mapZoneName => 'Name, e.g. Camp';

  @override
  String get mapRadius => 'Radius';

  @override
  String get mapWatch => 'Watch';

  @override
  String get mapAlertWhen => 'Alert when they';

  @override
  String get mapAdd => 'Add';

  @override
  String get mapRouteName => 'Route name';

  @override
  String mapRouteSends(int count) {
    return 'Sends $count waypoints on channel 0, about 3 seconds apart. They expire after a day.';
  }

  @override
  String get mapShowHeatmap => 'Show coverage heatmap';

  @override
  String get mapHideHeatmap => 'Hide coverage heatmap';

  @override
  String get mapHeatmapEmpty =>
      'No coverage readings yet. Turn on Record coverage in Field records.';

  @override
  String mapHeatmapSummary(int readings) {
    return 'Coverage: $readings readings. Numbers are average SNR in dB.';
  }

  @override
  String get mapHeatStrong => 'Strong';

  @override
  String get mapHeatFair => 'Fair';

  @override
  String get mapHeatWeak => 'Weak';

  @override
  String get mapShowRemembered => 'Show remembered nodes';

  @override
  String get mapHideRemembered => 'Hide remembered nodes';

  @override
  String get mapRememberedNone => 'No remembered nodes with a saved position.';

  @override
  String mapRememberedPin(String name, String when) {
    return '$name, remembered, last seen $when';
  }

  @override
  String get mapRememberedNote =>
      'Your radio no longer lists this node. This is where it last reported.';

  @override
  String mapLastSeen(String when) {
    return 'Last seen $when';
  }

  @override
  String get lockTitle => 'NOTORYX Connect is locked';

  @override
  String get lockBody => 'Your radio stays connected while the app is locked.';

  @override
  String get lockUnlock => 'Unlock';

  @override
  String get lockReason => 'Unlock NOTORYX Connect';

  @override
  String get takTitle => 'ATAK feed';

  @override
  String get toolsTakSub => 'Swap positions with ATAK on this phone';

  @override
  String get takIntro =>
      'Sends the position of each mesh node to ATAK on this phone, once every 30 seconds. Nothing leaves the phone, and nothing goes out over the mesh.';

  @override
  String get takSwitch => 'Send mesh positions to ATAK';

  @override
  String get takConsentTitle => 'Share mesh positions with ATAK?';

  @override
  String takConsentBody(int port) {
    return 'The name and last position of every mesh node you can see are sent to UDP port $port on this phone every 30 seconds, until you turn this off. ATAK picks them up, but any other app on this phone listening on that port can read them too. Nothing is sent over the mesh or off the phone.';
  }

  @override
  String get takConsentAccept => 'Share with ATAK';

  @override
  String get takPort => 'UDP port';

  @override
  String get takBadPort => 'Use a number from 1024 to 65535.';

  @override
  String takStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sending $count nodes',
      one: 'Sending $count node',
    );
    return '$_temp0';
  }

  @override
  String takProblem(String error) {
    return 'Could not send: $error';
  }

  @override
  String get takHowTo =>
      'In ATAK, open Settings, then Network Preferences, then Manage Inputs, and add a UDP input on this port. Nodes with no position in the last hour are left out.';

  @override
  String get takModeLabel => 'Send mode';

  @override
  String get takModePhone => 'This phone';

  @override
  String get takModeNetwork => 'Local network';

  @override
  String takLanConsentBody(int port) {
    return 'The name and last position of every mesh node you can see are sent every 30 seconds to UDP multicast group 239.2.3.1 port $port on your local Wi-Fi network. Any device on the same network running ATAK will receive them. Turn this off to stop sharing.';
  }

  @override
  String get takLanHowTo =>
      'In ATAK, open Settings, then Network Preferences, then Manage Inputs, and add a UDP Multicast input on group 239.2.3.1 and this port. Port 6969 is the standard ATAK SA multicast port. Nodes with no position in the last hour are left out.';

  @override
  String ndFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String ndSendFailed(String error) {
    return 'Send failed: $error';
  }

  @override
  String get ndFieldNote => 'Field note';

  @override
  String get ndRemoveFavorite => 'Remove favorite';

  @override
  String get ndAddFavorite => 'Add favorite';

  @override
  String get ndShortName => 'Short name';

  @override
  String get ndHardware => 'Hardware';

  @override
  String get ndThisRadio => 'This radio';

  @override
  String get ndYes => 'Yes';

  @override
  String get ndLastHeard => 'Last heard';

  @override
  String get ndSignal => 'Signal';

  @override
  String get ndHopsAway => 'Hops away';

  @override
  String get ndDirect => 'Direct';

  @override
  String get ndBattery => 'Battery';

  @override
  String get ndExternalPower => 'External power';

  @override
  String get ndVoltage => 'Voltage';

  @override
  String get ndChannelUse => 'Channel use';

  @override
  String get ndPosition => 'Position';

  @override
  String get ndAltitude => 'Altitude';

  @override
  String get ndPositionAge => 'Position age';

  @override
  String get ndDistance => 'Distance';

  @override
  String get ndEncounters => 'Encounters';

  @override
  String get ndTraceroute => 'Traceroute';

  @override
  String get ndRequestPosition => 'Request position';

  @override
  String get ndPositionRequested =>
      'Position requested. It updates when the node replies.';

  @override
  String get ndRequestTelemetry => 'Request telemetry';

  @override
  String get ndTelemetryRequested =>
      'Telemetry requested. It updates when the node replies.';

  @override
  String get ndRemoteAdmin => 'Remote admin';

  @override
  String get ndRequestSensors => 'Request sensors';

  @override
  String get ndSensorsRequested =>
      'Sensor readings requested. Nodes without sensors don\'t answer.';

  @override
  String get ndMute => 'Mute notifications';

  @override
  String get ndMuteSub => 'Messages still show; no alerts or read-aloud';

  @override
  String get ndIgnore => 'Ignore this node';

  @override
  String get ndIgnoreSub =>
      'Hidden from nodes, map and chats; never notifies or gets bot replies. Undo here or in Settings.';

  @override
  String get ndAddNote => 'Tap to add a note';

  @override
  String get ndDirectMessages => 'Direct messages';

  @override
  String get ndNoDirect => 'No direct messages with this node yet.';

  @override
  String get ndDirectMessage => 'Direct message';

  @override
  String get ndSend => 'Send';

  @override
  String get ndRadioLinks => 'Direct radio links';

  @override
  String get ndNoNeighbors =>
      'No neighbor reports yet. Nodes share these when the Neighbor Info module is enabled (Settings → Change radio settings → Neighborinfo).';

  @override
  String ndHears(int count) {
    return 'Hears directly ($count):';
  }

  @override
  String get ndNoneReported => '  No neighbors reported';

  @override
  String ndHeardBy(int count) {
    return 'Heard directly by ($count):';
  }

  @override
  String get ndTrustQ => 'Trust the new key?';

  @override
  String ndTrustBody(String name) {
    return 'Only do this if you have checked with $name\'s owner that they reset or replaced their radio. If not, someone else may be pretending to be this node.';
  }

  @override
  String get ndTrust => 'Trust new key';

  @override
  String get ndKeyChanged => 'Security key changed';

  @override
  String ndKeyChangedBody(String newCode, String oldCode) {
    return 'This node now shows a different key ($newCode) from the one first seen ($oldCode). Its radio may have been reset or replaced, or someone may be impersonating it. Check with its owner before sending private messages.';
  }

  @override
  String get ndSecurityKey => 'Security key';

  @override
  String get ndKeyNotShared =>
      'Not shared yet. Nodes on firmware 2.5 or newer share a key for private direct messages.';

  @override
  String ndSafetyCode(String code) {
    return 'Safety code $code\nCompare this with the owner\'s radio to be sure it\'s them.';
  }

  @override
  String get homeNodeIdMigrationTitle =>
      'Node ID changed after firmware upgrade';

  @override
  String get homeNodeIdMigrationBody =>
      'Firmware 2.8 assigns node IDs from your radio\'s encryption key instead of randomly. Your contacts may need to rediscover you on the mesh.';

  @override
  String get homeNodeIdMigrationAction => 'Got it';

  @override
  String get homeFirmwareTitle => 'Radio firmware update suggested';

  @override
  String get homeCheckIn => 'Check in';

  @override
  String get homeEmergency => 'Emergency';

  @override
  String get homeSosHint =>
      'Hold for 2 seconds. It goes to your trip contacts, and repeats every 5 minutes until someone replies.';

  @override
  String homeSosHintChannel(int channel) {
    return 'Hold for 2 seconds. It goes to your trip contacts and channel $channel, and repeats every 5 minutes until someone replies.';
  }

  @override
  String get homeNotReceived =>
      'Sent or queued does not mean received. Confirm with a reply or a call.';

  @override
  String get homeConnected => 'Radio connected';

  @override
  String get homeNotConnected => 'No radio connected';

  @override
  String get homeYourRadio => 'Your radio';

  @override
  String get homeConnectHint =>
      'Connect to check in, send an SOS and see the mesh.';

  @override
  String get homeNodes => 'Nodes';

  @override
  String get homeBattery => 'Battery';

  @override
  String get homeUnknown => 'Unknown';

  @override
  String get homePluggedIn => 'Plugged in';

  @override
  String get homeConnectRadio => 'Connect radio';

  @override
  String get homeTryDemo => 'Try the demo';

  @override
  String get homeTripRunning => 'Trip running';

  @override
  String get homeTripNotStarted => 'Trip not started';

  @override
  String homeContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '$count contact',
    );
    return '$_temp0';
  }

  @override
  String homeTripNamed(String name) {
    return 'Trip: $name';
  }

  @override
  String get homePlanTrip => 'Plan your trip';

  @override
  String homeOverdue(String names) {
    return 'Overdue: $names';
  }

  @override
  String homeCheckInLabel(String label) {
    return 'Check in: $label';
  }

  @override
  String homeDelivered(String label, String time, int delivered, int total) {
    return '$label at $time: delivered to $delivered of $total';
  }

  @override
  String homeNotDelivered(String names) {
    return 'not delivered to $names';
  }

  @override
  String homeWaiting(int count) {
    return '$count waiting';
  }

  @override
  String get homeDetails => 'Details';

  @override
  String get homeResend => 'Resend';

  @override
  String get homeSendSosQ => 'Send SOS?';

  @override
  String get homeSosRepeats =>
      'Your SOS repeats every 5 minutes until someone replies or you stop it.';

  @override
  String get homeSendSos => 'Send SOS';

  @override
  String get homeHoldSos => 'Hold for SOS';

  @override
  String homeSosReplied(String name) {
    return '$name replied. Repeats stopped.';
  }

  @override
  String homeSosNext(int sends, int max, String time) {
    return 'Sent $sends of $max. Next at $time.';
  }

  @override
  String get homeSosBusy =>
      ' The channel is busy, so repeats are spaced out to get through.';

  @override
  String homeSosDone(int max) {
    return 'Sent $max times. Repeats finished; the SOS stays shown until you stop it.';
  }

  @override
  String get homeSosActive => 'SOS active';

  @override
  String get homeImSafe => 'I\'m safe';

  @override
  String get homeStopNoMessage => 'Stop without message';

  @override
  String get frTitle => 'Field records';

  @override
  String get frTplAssistance => 'Assistance';

  @override
  String get frTplCheckIn => 'Check-in';

  @override
  String get frTplAllClear => 'All clear';

  @override
  String get frTooLong => 'Enter a message of 1–220 UTF-8 bytes.';

  @override
  String frBroadcastQ(int channel) {
    return 'Broadcast to channel $channel?';
  }

  @override
  String get frNoProof =>
      'Sending does not prove reception. Confirm with a reply or voice contact.';

  @override
  String get frSendMessage => 'Send message';

  @override
  String get frChanged =>
      'Radio or channel changed. Reconnect and review the message.';

  @override
  String get frSubmitted =>
      'Submitted to the radio. Check Chats for transmission status and replies.';

  @override
  String get frIncidentLog => 'Incident log';

  @override
  String get frIncidentLogSub => 'Private notes saved on this phone';

  @override
  String get frIncidentField => 'Incident or observation';

  @override
  String get frIncidentSaved => 'Incident saved.';

  @override
  String get frSaveIncident => 'Save incident';

  @override
  String get frIncidentCopied =>
      'Incident CSV copied. Paste into a file or spreadsheet.';

  @override
  String get frCopyIncident => 'Copy incident CSV';

  @override
  String frRadioOf(String time, String radio) {
    return '$time • Radio $radio';
  }

  @override
  String get frUnassigned => 'unassigned';

  @override
  String get frRemoveIncident => 'Remove incident';

  @override
  String get frRemoveIncidentQ => 'Remove this incident?';

  @override
  String get frKeep => 'Keep';

  @override
  String get frRemove => 'Remove';

  @override
  String get frIncidentRemoved => 'Incident removed.';

  @override
  String get frTemplates => 'Emergency & check-in templates';

  @override
  String get frTemplatesSub =>
      'Edit details, choose a channel, then review before sending';

  @override
  String get frMessageField => 'Message — replace the blank details';

  @override
  String get frBroadcastChannel => 'Broadcast channel';

  @override
  String frChannelItem(int index, String name) {
    return 'Channel $index • $name';
  }

  @override
  String get frReview => 'Review message';

  @override
  String get frNotEmergency =>
      'A template is ordinary mesh text. It does not contact emergency services.';

  @override
  String get frCoverage => 'Coverage history';

  @override
  String get frCoverageSub =>
      'Receiver location with received RF signal • local recording only';

  @override
  String get frRecord => 'Record coverage';

  @override
  String get frRecordSub =>
      'Requests phone GPS. Keeps recording with the screen off while a notification shows. Stops on disconnect. Does not send your location.';

  @override
  String get frRecordOn =>
      'Coverage recorder enabled; waiting for a fresh accurate GPS fix and RF packets.';

  @override
  String get frRecordOff => 'Coverage recorder stopped.';

  @override
  String frReadings(int count) {
    return '$count readings • up to 100,000 kept; the oldest drives are removed first';
  }

  @override
  String get frCoverageCopied =>
      'Coverage CSV copied. Paste into a file or spreadsheet.';

  @override
  String get frCopyCoverage => 'Copy coverage CSV';

  @override
  String get frBot => 'Bot safeguards & quiet hours';

  @override
  String get frBotSub =>
      '6 replies/hour • 30-second spacing • 5-minute per-node cooldown';

  @override
  String get frBotEnable => 'Enable Bot Mode in Chats for this session.';

  @override
  String get frBotRules =>
      'Only fresh messages on the selected channel qualify. Replays and bot replies (NOTORYX: or Bastion:) are ignored. Quiet hours use this phone’s local time.';

  @override
  String get frQuiet => 'Quiet hours';

  @override
  String get frQuietStart => 'Quiet hours start';

  @override
  String get frQuietEnd => 'Quiet hours end';

  @override
  String get frBotChannel => 'Bot channel slot';

  @override
  String frChannelN(int index) {
    return 'Channel $index';
  }

  @override
  String frBytes(int bytes, int max) {
    return '$bytes of $max bytes. Blank lines are left out.';
  }

  @override
  String frBytesOver(int bytes, int max) {
    return '$bytes of $max bytes. Too long to send: shorten a field.';
  }

  @override
  String get frUseReport => 'Use report';

  @override
  String get rsTitle => 'Radio settings';

  @override
  String get rsNotReady => 'Radio not ready';

  @override
  String get rsNotReadySub =>
      'Connect to a radio and wait for READY to change settings.';

  @override
  String get rsAvailability => 'Settings availability';

  @override
  String get rsAvailabilitySub =>
      'Check reads before editing. Missing startup settings do not prove a module is unsupported. Results reset on reconnect.';

  @override
  String get rsStopChecking => 'Stop checking';

  @override
  String get rsOwner => 'Owner';

  @override
  String get rsOwnerSub => 'Long and short node names';

  @override
  String get rsLoraSub => 'Region, modem preset, hop limit, transmit';

  @override
  String get rsChannels => 'Channels';

  @override
  String get rsChannelsSub => 'Names, roles and encryption keys';

  @override
  String get rsDevice => 'Device';

  @override
  String get rsDeviceSub => 'Device role and rebroadcast mode';

  @override
  String get rsPosition => 'Position';

  @override
  String get rsPositionSub => 'Broadcast interval, GPS mode, smart position';

  @override
  String get rsAllSettings => 'All radio settings';

  @override
  String get rsModules => 'Modules';

  @override
  String get rsRadioChanged =>
      'Connected radio changed while loading. Retry the read.';

  @override
  String rsSaveQ(String section) {
    return 'Save $section?';
  }

  @override
  String get rsSaveWarning =>
      'This writes the change to the connected radio. The radio may reboot and reconnect.';

  @override
  String get rsIdentityChanged =>
      'Radio identity changed or is unavailable. Reload before saving.';

  @override
  String rsSaved(String section) {
    return '$section saved and verified from radio.';
  }

  @override
  String rsNotVerified(String error) {
    return 'Save not verified: $error\nThe radio may have applied the change. Reload to inspect its current value; nothing will be resent automatically.';
  }

  @override
  String get rsSaveButton => 'SAVE';

  @override
  String rsUnavailable(String section) {
    return '$section settings are unavailable through this radio’s firmware API.';
  }

  @override
  String rsReadFailed(String error) {
    return 'Could not read from the radio: $error';
  }

  @override
  String get rsRetry => 'Retry';

  @override
  String get rsWaitingReconnect =>
      'Waiting for reconnect and a fresh settings read…';

  @override
  String get rsReload => 'Reload from radio';

  @override
  String get rsLongName => 'Long name';

  @override
  String get rsShortName => 'Short name';

  @override
  String get rsChooseRegion =>
      'Choose a region before saving; the radio will not transmit without one.';

  @override
  String get rsCustomInvalid =>
      'Custom settings require a positive bandwidth, spreading factor 5–12 and coding rate denominator 5–8. Check your radio’s supported values.';

  @override
  String get rsRegionWarning =>
      'Changing region or modem preset disconnects this radio from nodes that keep the old settings.';

  @override
  String get rsRegion => 'Region';

  @override
  String get rsUsePreset => 'Use modem preset';

  @override
  String get rsModemPreset => 'Modem preset';

  @override
  String get rsBandwidth => 'Bandwidth (kHz)';

  @override
  String get rsSpreadFactor => 'Spreading factor';

  @override
  String get rsCodingRate => 'Coding rate denominator (5–8)';

  @override
  String get rsRxBoost => 'RX boosted gain';

  @override
  String get rsRxBoostSub =>
      'Internal SX126x receiver gain; separate from external LNA';

  @override
  String get rsLna => 'External LNA';

  @override
  String get rsLnaReported =>
      'External receive amplifier reported by this radio';

  @override
  String get rsLnaNone =>
      'This radio has not reported a controllable external LNA';

  @override
  String rsHopLimit(int hops) {
    return 'Hop limit: $hops';
  }

  @override
  String get rsTransmit => 'Transmit enabled';

  @override
  String get rsTransmitSub => 'Off makes the radio receive-only';

  @override
  String rsInfraWarning(String role) {
    return '$role is for fixed infrastructure with good coverage. On a handheld it wastes airtime and battery.';
  }

  @override
  String get rsRole => 'Role';

  @override
  String get rsRebroadcast => 'Rebroadcast mode';

  @override
  String get rsIntervalInvalid =>
      'Broadcast interval must be 0 (firmware default) or at least 30 seconds.';

  @override
  String get rsGpsMode => 'GPS mode';

  @override
  String get rsInterval => 'Broadcast interval (seconds, 0 = default)';

  @override
  String get rsSmart => 'Smart position broadcast';

  @override
  String get rsSmartSub => 'Send extra updates when the node moves';

  @override
  String get rsFixed => 'Fixed position';

  @override
  String get rsFixedSub => 'Report the last known position instead of GPS';

  @override
  String get rsShareQr => 'Share as QR code';

  @override
  String get rsImportLink => 'Import channel link';

  @override
  String get rsDisabled => 'Disabled';

  @override
  String get rsDefaultName => '(default name)';

  @override
  String rsChannelsFailed(String error) {
    return 'Could not read channels: $error';
  }

  @override
  String get rsNoEncryption => 'No encryption';

  @override
  String get rsDefaultKey => 'Default key';

  @override
  String get rsAes128 => 'AES-128 key';

  @override
  String get rsAes256 => 'AES-256 key';

  @override
  String get rsUnknownKey => 'Unrecognized key';

  @override
  String rsChannelN(int index) {
    return 'Channel $index';
  }

  @override
  String get rsKeyWarning =>
      'The encryption key changes. Nodes without the new key can no longer read this channel. Share it from the channel QR code.';

  @override
  String get rsChannelName => 'Name (blank uses the preset name)';

  @override
  String rsEncryption(String key) {
    return 'Encryption: $key';
  }

  @override
  String get rsNewAes256 => 'New random AES-256';

  @override
  String rsGpsHidden(String model) {
    return 'GPS pins are hidden: $model has its GPS wired by the maker, so they do nothing.';
  }

  @override
  String get bcShareQ => 'Share your primary channel?';

  @override
  String get bcShareBody =>
      'The beacon will include your primary channel\'s name and key. Anyone in range can then join it and read its messages.';

  @override
  String get bcShare => 'Share';

  @override
  String get bcSent => 'Beacon sent.';

  @override
  String bcNotSent(String error) {
    return 'Beacon not sent: $error';
  }

  @override
  String get bcTitle => 'Mesh beacons';

  @override
  String get bcClear => 'Clear heard beacons';

  @override
  String get bcIntro =>
      'A beacon is a short broadcast that tells nearby radios a mesh is here, and can invite them to a channel. Radios on the newer Meshtastic firmware show it; NOTORYX Connect shows beacons it hears with any firmware.';

  @override
  String get bcSendTitle => 'Send a beacon';

  @override
  String get bcMessage => 'Beacon message';

  @override
  String get bcMessageHelp =>
      'Sent on your primary channel. At most one beacon an hour.';

  @override
  String bcBytes(int used, int max) {
    return '$used/$max bytes';
  }

  @override
  String get bcTooLong => 'Too long';

  @override
  String get bcAddLocationNone => 'Add my location (no position yet)';

  @override
  String get bcAddLocation => 'Add my location as a Plus Code';

  @override
  String get bcInvite => 'Invite to my primary channel';

  @override
  String get bcInviteSub =>
      'Includes the channel name and key, and your region and preset';

  @override
  String get bcSending => 'Sending…';

  @override
  String get bcSend => 'Send beacon';

  @override
  String get bcConnect => 'Connect to a radio to send a beacon.';

  @override
  String bcNext(String time) {
    return 'Next beacon can be sent at $time.';
  }

  @override
  String get bcHeard => 'Heard beacons';

  @override
  String get bcNoneHeard => 'No beacons heard yet';

  @override
  String get bcNoneHeardSub =>
      'Beacons from radios in range on your channels appear here.';

  @override
  String bcFrom(String name) {
    return 'From $name';
  }

  @override
  String bcHeardAt(String time) {
    return 'heard $time';
  }

  @override
  String bcChannel(String name) {
    return 'Channel \"$name\"';
  }

  @override
  String get bcDefault => 'Default';

  @override
  String bcRegion(String name) {
    return 'region $name';
  }

  @override
  String bcPreset(String name) {
    return 'preset $name';
  }

  @override
  String bcSlot(int slot) {
    return 'slot $slot';
  }

  @override
  String get bcNoMessage => '(no message)';

  @override
  String bcInvitesTo(String offer) {
    return 'Invites to: $offer';
  }

  @override
  String get bcJoin => 'Review and join channel';

  @override
  String get csShareTitle => 'Share channels';

  @override
  String csReadFailed(String error) {
    return 'Could not read channels: $error';
  }

  @override
  String get csRetry => 'Retry';

  @override
  String csPrimary(String name) {
    return 'Primary: $name';
  }

  @override
  String csSecondary(String name) {
    return 'Secondary: $name';
  }

  @override
  String get csDefaultName => '(default name)';

  @override
  String get csCopyLink => 'Copy link';

  @override
  String get csCopied => 'Channel link copied.';

  @override
  String get csNfcWrite => 'Write NFC tag';

  @override
  String get csNfcTitle => 'Write to NFC tag';

  @override
  String get csNfcWaiting => 'Hold an NFC tag near the back of your phone.';

  @override
  String get csNfcDone => 'NFC tag written.';

  @override
  String csNfcError(String reason) {
    return 'NFC write failed: $reason';
  }

  @override
  String get csKeysWarning =>
      'This code contains your channel encryption keys. Anyone who scans it can read and send on these channels.';

  @override
  String get csReplaceQ => 'Replace all channels?';

  @override
  String get csAddQ => 'Add channels?';

  @override
  String get csReplaceBody =>
      'All 8 channel slots will be overwritten. You will lose access to current channels unless you have their link. The radio will reboot.';

  @override
  String get csReplaceLoraBody =>
      'All 8 channel slots and the LoRa settings will be overwritten. You will lose access to current channels unless you have their link. The radio will reboot.';

  @override
  String get csAddBody =>
      'New channels from the link go into free slots. Existing channels and LoRa settings stay the same.';

  @override
  String get csApply => 'Apply';

  @override
  String get csAlreadyThere =>
      'All channels from the link are already on the radio.';

  @override
  String csWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count channels written and verified from radio.',
      one: '$count channel written and verified from radio.',
    );
    return '$_temp0';
  }

  @override
  String csNotVerified(String error) {
    return 'Import not verified: $error\nNothing will be resent automatically.';
  }

  @override
  String csRefused(String error) {
    return 'Import refused: $error';
  }

  @override
  String csFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get csImportTitle => 'Import channels';

  @override
  String get csScan => 'Scan channel QR code';

  @override
  String get csScanTitle => 'Scan channel QR';

  @override
  String get csLinkLabel => 'Meshtastic channel link';

  @override
  String get csPaste => 'Paste';

  @override
  String csLora(String region, String modem) {
    return 'LoRa: $region, $modem';
  }

  @override
  String get csCustomModem => 'custom modem';

  @override
  String get csAdd => 'Add to radio';

  @override
  String get csReplaceAll => 'Replace all';

  @override
  String get csApplyRadio => 'Apply to radio';

  @override
  String get trTitle => 'Plan your trip';

  @override
  String get trName => 'Trip name';

  @override
  String trContacts(int count, int max) {
    return 'TRIP CONTACTS ($count/$max)';
  }

  @override
  String get trContactsSub =>
      'Check-ins and SOS go to each of them as a direct message.';

  @override
  String get trNoNodes => 'No nodes yet';

  @override
  String get trNoNodesSub =>
      'Connect to your radio so nearby nodes and favorites appear here.';

  @override
  String get trOverdue => 'Overdue alert';

  @override
  String get trOverdueHelp =>
      'Warns you when a trip contact has not been heard for this long';

  @override
  String get trOff => 'Off';

  @override
  String trMinutes(int count) {
    return '$count min';
  }

  @override
  String trHours(int count) {
    return '$count h';
  }

  @override
  String get trReminder => 'Check-in reminder';

  @override
  String get trReminderHelp =>
      'Reminds you to check in this long after your last check-in';

  @override
  String trEvery(String time) {
    return 'Every $time';
  }

  @override
  String get trSosChannel => 'Also send SOS on a channel';

  @override
  String get trSosChannelHelp =>
      'Everyone on that channel sees your SOS, not just trip contacts';

  @override
  String get trContactsOnly => 'No, trip contacts only';

  @override
  String trChannelItem(int index, String name) {
    return 'Channel $index • $name';
  }

  @override
  String get trDefault => 'Default';

  @override
  String get trReadiness => 'Readiness check';

  @override
  String get trEnd => 'End trip';

  @override
  String get trStart => 'Start trip';

  @override
  String trRunning(String time) {
    return 'Trip running since $time. Overdue alerts and reminders are on.';
  }

  @override
  String get trNotRunning =>
      'Starting the trip turns on overdue alerts and check-in reminders. Check-ins and SOS work any time.';

  @override
  String get pvEncryptedOn => 'Chat history is now encrypted.';

  @override
  String get pvEncryptedOff => 'Chat history is no longer encrypted.';

  @override
  String get pvLockOnReason => 'Turn on app lock';

  @override
  String get pvLockOffReason => 'Turn off app lock';

  @override
  String get pvLockUnchanged => 'App lock was not changed.';

  @override
  String get pvStored1 =>
      'Chat history and offline queues for each radio (newest 500 messages per radio)';

  @override
  String get pvStored2 =>
      'NodeVault: nodes your radios have heard, plus your favorites and notes';

  @override
  String get pvStored3 => 'Waypoints received from the mesh';

  @override
  String get pvStored4 =>
      'Incident log and coverage records, only if you create them';

  @override
  String get pvStored5 => 'Field alert, bot, location and appearance settings';

  @override
  String get pvStored6 => 'Map tiles for areas you have viewed';

  @override
  String get pvSent1 =>
      'Messages you send go to your radio, which transmits them on the mesh using the channel\'s encryption key';

  @override
  String get pvSent2 =>
      'Your phone location, only while \"Share phone location\" is on, at the precision you choose';

  @override
  String get pvSent3 =>
      'Position, telemetry and traceroute requests that you start';

  @override
  String get pvSent4 =>
      'Map tile requests to OpenStreetMap servers when you view the map; they see your IP address';

  @override
  String get pvSent5 =>
      'Topographic map tile requests to OpenTopoMap servers, only while the topo map is shown; they see your IP address';

  @override
  String get pvSent6 =>
      'Points along a link to the Open-Meteo elevation service, only when you check a link in the Link planner';

  @override
  String get pvDisconnectFirst =>
      'Disconnect the radio before deleting phone data.';

  @override
  String get pvDeleteAllQ => 'Delete all phone data?';

  @override
  String get pvDeleteChatsQ => 'Delete chat history?';

  @override
  String get pvDeleteAllBody =>
      'Deletes chats and offline queues for every radio, NodeVault, favorites and notes, waypoints, field records, cached map tiles and all app settings from this phone. Radio settings are not changed. This cannot be undone; make a phone data backup first if you may need it.\n\nThe app closes afterwards.';

  @override
  String get pvDeleteChatsBody =>
      'Deletes chat history and queued messages for every radio from this phone. Messages already sent on the mesh are not affected. This cannot be undone.\n\nThe app closes afterwards.';

  @override
  String get pvDelete => 'Delete';

  @override
  String pvDeleteFailed(String error) {
    return 'Delete failed: $error';
  }

  @override
  String get pvDeleted => 'Deleted';

  @override
  String get pvDeletedBody =>
      'NOTORYX Connect will close now so nothing still in memory is saved again.';

  @override
  String get pvCloseApp => 'Close app';

  @override
  String get pvTitle => 'Privacy & data';

  @override
  String get pdTitle => 'What leaves this phone';

  @override
  String get pdEntrySub =>
      'Everything the app can send, where it goes, and what\'s on now';

  @override
  String get pdIntro =>
      'Everything NOTORYX Connect can send off this phone, where it goes, and whether it\'s on right now. Switch items off here, or leave them for when you need them.';

  @override
  String pdSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items are switched on to send.',
      one: '1 item is switched on to send.',
      zero: 'Nothing is switched on to send.',
    );
    return '$_temp0';
  }

  @override
  String get pdInternet => 'Over the internet';

  @override
  String get pdMesh => 'Over the mesh';

  @override
  String get pdOtherApps => 'To other apps on this phone';

  @override
  String get pdOn => 'On';

  @override
  String get pdOff => 'Off';

  @override
  String get pdWhenAsked => 'Only when you use it';

  @override
  String get pdMapTiles => 'Map pictures';

  @override
  String get pdMapTilesSub =>
      'Downloaded from OpenStreetMap or OpenTopoMap when you look at a new area. They see that area and your IP address. Areas you\'ve viewed stay on the phone for offline use.';

  @override
  String get pdPlaceSearch => 'Search online';

  @override
  String get pdPlaceSearchSub =>
      'When you press Search online on the map, the search text goes to OpenStreetMap\'s Nominatim.';

  @override
  String get pdTerrain => 'Terrain check';

  @override
  String get pdTerrainSub =>
      'When you check line of sight, the two positions go to the Open-Meteo elevation service.';

  @override
  String get pdTrails => 'Trail download';

  @override
  String get pdTrailsSub =>
      'When you download trails, the map area goes to the Overpass service.';

  @override
  String get pdLinkPreviewsSub =>
      'Opens web links in messages to show a title. The website sees your IP address.';

  @override
  String get pdMqtt => 'MQTT proxy';

  @override
  String get pdMqttSub =>
      'Passes your radio\'s MQTT traffic through this phone\'s internet connection, to the server set on the radio.';

  @override
  String get pdModeration => 'Moderation';

  @override
  String get pdModerationSub =>
      'Downloads the list of flagged senders. A report is sent only when you file one.';

  @override
  String get pdWebhooks => 'Automation web addresses';

  @override
  String get pdWebhooksSub =>
      'Automations you create with a web address send their details there when they run.';

  @override
  String get pdLocation => 'Share my location';

  @override
  String get pdLocationSub =>
      'Your phone\'s position goes to your radio, which shares it on the mesh.';

  @override
  String get pdTak => 'ATAK bridge';

  @override
  String get pdTakSub =>
      'Sends mesh positions and messages to ATAK on this phone. Nothing goes to the internet.';

  @override
  String get pdSms => 'SMS relay';

  @override
  String get pdSmsSub =>
      'Forwards mesh messages as text messages to the contacts you allow.';

  @override
  String get pdNeverSent =>
      'Never sent by the app: chat history, keys, backups and the support report. They leave only if you share them yourself.';

  @override
  String get pvIntro =>
      'NOTORYX Connect has no account, analytics, ads or servers of its own. Everything it keeps stays in this app\'s private storage on your phone and is removed if you uninstall it.';

  @override
  String get pvAppLock => 'App lock';

  @override
  String get pvAppLockSub =>
      'Ask for your fingerprint, face or screen lock when opening the app, and after a minute away. You will also need it to reach SOS. The radio stays connected.';

  @override
  String get pvAppLockNone =>
      'Set a screen lock on this phone to use app lock.';

  @override
  String get pvEncrypt => 'Encrypt chat history';

  @override
  String get pvEncryptSub =>
      'Scrambles saved messages using a key held in this phone\'s secure storage. If that key is lost, for example after moving to a new phone, the saved history can\'t be read. Export anything you need first.';

  @override
  String get pvStored => 'Stored on this phone';

  @override
  String get pvSent => 'Sent off this phone';

  @override
  String get pvDeleteChats => 'Delete chat history';

  @override
  String get pvDeleteAll => 'Delete all phone data';

  @override
  String pbFailed(String error) {
    return 'Operation failed: $error';
  }

  @override
  String get pbShortPassword =>
      'Use at least 12 characters for the backup password.';

  @override
  String get pbCreated =>
      'Backup created. Save the file somewhere off this phone. Keep the password separately; it cannot be recovered.';

  @override
  String get pbDisconnectFirst =>
      'Disconnect the radio before restoring phone data.';

  @override
  String get pbReplaceQ => 'Replace all phone data?';

  @override
  String pbSummary(
    String date,
    String version,
    int radios,
    int messages,
    int items,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      radios,
      locale: localeName,
      other: '$radios radios',
      one: '$radios radio',
    );
    return 'Backup created $date by version $version.\n\nIt has chat history for $_temp0 ($messages messages) and $items saved items in all.\n\nEverything NOTORYX Connect stores on this phone (chats, offline queues, NodeVault, waypoints, field records and settings) is replaced. Radio settings are not changed. The app closes when the restore finishes; open it again to continue.';
  }

  @override
  String get pbReplace => 'Replace phone data';

  @override
  String get pbRestored => 'Restore complete';

  @override
  String get pbRestoredBody =>
      'NOTORYX Connect will close now so nothing still in memory overwrites the restored data. Open it again to continue.';

  @override
  String get pbTitle => 'Phone data backup';

  @override
  String get pbIntro =>
      'Backs up everything NOTORYX Connect stores on this phone: chat history and offline queues for every radio, NodeVault favorites and notes, waypoints, field records and app settings. Use it to move to a new phone. The file is encrypted with your password. Radio settings have their own backup.';

  @override
  String get pbPassword => 'Backup password (at least 12 characters)';

  @override
  String get pbCreate => 'Create backup file';

  @override
  String get pbSaveToPhone => 'Save backup to phone';

  @override
  String get pbShareBackup => 'Share backup file';

  @override
  String get pbSaved =>
      'Backup saved. To move to a new phone, copy the file off this one too. Keep the password separately; it cannot be recovered.';

  @override
  String get rbPasteFirst =>
      'Paste the saved encrypted backup into the box first.';

  @override
  String get pbShowPassword => 'Show password';

  @override
  String get pbHidePassword => 'Hide password';

  @override
  String get pbConfirmPassword => 'Type the password again (new backups only)';

  @override
  String get pbMismatch =>
      'The two passwords don\'t match. Type them again; the backup only opens with the exact password.';

  @override
  String get pbVerifyFailed =>
      'The new backup did not open with this password, so it was not saved. Try again.';

  @override
  String get pbVerified => 'Checked: this file opens with your password.';

  @override
  String get pbWrongPassword =>
      'That password doesn\'t open this backup. Check capitals, spaces and look-alike characters (0 and O, 1 and l), then try again. The backup file is unchanged.';

  @override
  String get pbRestore => 'Restore from file';

  @override
  String get rbFailed =>
      'Operation failed. If a restore had started, settings may be partially changed. Reconnect and check the radio before retrying.';

  @override
  String get rbReady =>
      'Encrypted backup ready. Copy it and save it in a text file. Keep the password separately; it cannot be recovered.';

  @override
  String get rbReplaceQ => 'Replace radio settings?';

  @override
  String rbSummary(
    String source,
    String firmware,
    String date,
    String target,
    int configs,
    int modules,
  ) {
    return 'Backup from radio $source (firmware $firmware), created $date.\n\nTarget: $target. Replaces owner names, all 8 channel slots including their secret keys, $configs configuration sections and $modules modules. Device identity/security keys, session credentials, phone chats and maps are not restored (use Phone data backup for those).\n\nSave a backup of the target first. The radio may reboot or lose mesh connectivity. A radio write cannot guarantee rollback after a power or connection failure.';
  }

  @override
  String get rbReplace => 'Replace settings';

  @override
  String get rbRadioChanged => 'Connected radio changed.';

  @override
  String get rbRestored =>
      'Restore complete. Fresh radio readback matches the backup.';

  @override
  String get rbTitle => 'Encrypted radio backup';

  @override
  String get rbIntro =>
      'Backs up fresh radio configuration and modules reported by the firmware, all channel slots and owner names. Channel keys and any network/module credentials are password encrypted. Device identity keys and session credentials are excluded.';

  @override
  String get rbCreate => 'Create encrypted backup';

  @override
  String get rbText => 'Encrypted backup text';

  @override
  String get rbTextHint => 'Paste a saved encrypted backup to restore';

  @override
  String get rbCopied => 'Encrypted backup copied. Save it in a text file.';

  @override
  String get rbCopy => 'Copy encrypted backup';

  @override
  String get rbReview => 'Review and restore';

  @override
  String get raPower => 'Power';

  @override
  String get raDisplay => 'Display';

  @override
  String get raLoraQ => 'Change LoRa settings remotely?';

  @override
  String get raLoraBody =>
      'If the node ends up on a different region, preset or frequency from the rest of the mesh, it can no longer be reached and someone will have to fix it in person.';

  @override
  String get raSaveAnyway => 'Save anyway';

  @override
  String raSent(String section) {
    return '$section settings sent. The node may restart to apply them.';
  }

  @override
  String get raNameSent => 'Name sent to the node.';

  @override
  String raRestartQ(String name) {
    return 'Restart $name?';
  }

  @override
  String get raRestartBody =>
      'The node goes off the mesh for a short while as it restarts.';

  @override
  String get raRestart => 'Restart';

  @override
  String get raRestartRequested => 'Restart requested.';

  @override
  String get raDiscardQ => 'Discard changes?';

  @override
  String get raDiscardBody => 'Your edits haven\'t been sent to the node.';

  @override
  String get raDiscard => 'Discard';

  @override
  String get raTitle => 'Remote admin';

  @override
  String get raIntro =>
      'Change this node\'s settings over the mesh. Each request uses airtime and can take up to a minute.';

  @override
  String get raUnavailable => 'Remote admin isn\'t available';

  @override
  String get raWaiting => 'Waiting for the node';

  @override
  String get raAccess => 'Access';

  @override
  String get raAccessHint =>
      'Ask the node for its details. If it answers, your radio is allowed to manage it.';

  @override
  String get raCheckAccess => 'Check access';

  @override
  String get raAccessConfirmed => 'Access confirmed';

  @override
  String raFirmware(String version, String role) {
    return 'Firmware $version · $role';
  }

  @override
  String get raUnknown => 'unknown';

  @override
  String get raNoName => 'No name';

  @override
  String raShortName(String name) {
    return 'Short name $name';
  }

  @override
  String get raRename => 'Rename';

  @override
  String get raRestartNode => 'Restart node';

  @override
  String get raSettings => 'Settings';

  @override
  String get raLoraWarning =>
      'A wrong LoRa setting can cut this node off the mesh. Change it only if you can reach the node in person.';

  @override
  String raSend(String section) {
    return 'Send $section settings';
  }

  @override
  String get raUndo => 'Undo';

  @override
  String get raKeyTitle => 'Your radio\'s admin key';

  @override
  String raKeyBody(String name) {
    return 'Before $name will accept changes, its owner adds this key under Radio settings → Security → Admin key, using any Meshtastic app.';
  }

  @override
  String get raNoKey => 'Your radio hasn\'t reported its key yet.';

  @override
  String get raCopyKey => 'Copy admin key';

  @override
  String get raKeyCopied => 'Admin key copied.';

  @override
  String get raRenameTitle => 'Rename node';

  @override
  String get raSendButton => 'Send';

  @override
  String get frSaluteTitle => 'SALUTE report';

  @override
  String get frNineTitle => '9-Line medical evacuation';

  @override
  String get frSaluteS => 'Size';

  @override
  String get frSaluteSHint => 'How many people or vehicles';

  @override
  String get frSaluteA => 'Activity';

  @override
  String get frSaluteAHint => 'What they are doing';

  @override
  String get frSaluteL => 'Location';

  @override
  String get frSaluteLHint => 'Where they are';

  @override
  String get frSaluteU => 'Unit';

  @override
  String get frSaluteUHint => 'Who they are, uniform or markings';

  @override
  String get frSaluteT => 'Time';

  @override
  String get frSaluteTHint => 'When you saw them';

  @override
  String get frSaluteE => 'Equipment';

  @override
  String get frSaluteEHint => 'What they have with them';

  @override
  String get frNine1 => 'Pickup location';

  @override
  String get frNine1Hint => 'Coordinates or landmark';

  @override
  String get frNine2 => 'Radio frequency and callsign';

  @override
  String get frNine2Hint => 'How to reach you';

  @override
  String get frNine3 => 'Patients by urgency';

  @override
  String get frNine3Hint => 'For example 1 urgent, 2 routine';

  @override
  String get frNine4 => 'Special equipment';

  @override
  String get frNine4Hint => 'None, hoist, extraction, ventilator';

  @override
  String get frNine5 => 'Patients by type';

  @override
  String get frNine5Hint => 'Litter or walking';

  @override
  String get frNine6 => 'Security at pickup';

  @override
  String get frNine6Hint => 'No threat, possible, or armed escort';

  @override
  String get frNine7 => 'How the site is marked';

  @override
  String get frNine7Hint => 'Panel, smoke, light, or none';

  @override
  String get frNine8 => 'Patient status';

  @override
  String get frNine8Hint => 'Who the patients are';

  @override
  String get frNine9 => 'Hazards and terrain';

  @override
  String get frNine9Hint => 'Slope, wires, contamination';

  @override
  String get svcConnectToCheckIn => 'Connect to a radio to check in.';

  @override
  String get svcChooseContacts => 'Choose trip contacts first.';

  @override
  String get svcConnectToSos => 'Connect to a radio to send an SOS.';

  @override
  String get svcChooseSosTargets =>
      'Choose trip contacts or an SOS channel first.';

  @override
  String svcFirmwareUnsupported(String version, String minimum, String url) {
    return 'Your radio runs firmware $version. NOTORYX Connect needs $minimum or newer to change radio settings, so settings are read-only. Messages still work. Update at $url.';
  }

  @override
  String svcFirmwareOutdated(String version, String recommended, String url) {
    return 'Your radio runs firmware $version. Updating to $recommended or newer at $url turns on newer features such as sensor readings and security key checks.';
  }

  @override
  String get svcToday => 'Today';

  @override
  String get svcYesterday => 'Yesterday';

  @override
  String get svcLowBatteryOwn => 'Your radio battery is low';

  @override
  String svcLowBattery(String name) {
    return '$name battery is low';
  }

  @override
  String svcLowBatteryOwnBody(int level) {
    return 'Your radio reports $level% battery.';
  }

  @override
  String svcLowBatteryBody(String name, int level) {
    return '$name reports $level% battery.';
  }

  @override
  String svcNewNode(String name) {
    return 'New node: $name';
  }

  @override
  String svcNewNodeBody(String name) {
    return 'Your radio heard $name for the first time.';
  }

  @override
  String get svcMeshQuieter => 'The mesh has gone quieter';

  @override
  String svcMeshQuieterBody(int active, int peak) {
    return 'Heard $active nodes in the last hour, down from $peak. A repeater may be down, or you may have moved out of range.';
  }

  @override
  String svcQuiet(String name) {
    return '$name has gone quiet';
  }

  @override
  String svcQuietBody(String time) {
    return 'Not heard for $time.';
  }

  @override
  String svcHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String svcMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get svcReply => 'Reply';

  @override
  String get svcDirectChannel => 'Direct messages';

  @override
  String get svcDirectChannelSub => 'Messages sent to you on the mesh.';

  @override
  String get svcChannelChannel => 'Channel messages';

  @override
  String get svcChannelChannelSub => 'Messages on your mesh channels.';

  @override
  String get svcFieldChannel => 'Field alerts';

  @override
  String get svcFieldChannelSub =>
      'Low battery, new nodes and favorites that go quiet.';

  @override
  String svcFromChannel(String sender, int channel) {
    return '$sender • channel $channel';
  }

  @override
  String mapHeatSummary(int strong, int fair, int weak, int readings) {
    return 'Coverage map: $strong strong, $fair fair, $weak weak areas, from $readings readings.';
  }

  @override
  String get nrTitle => 'Moving to a new radio';

  @override
  String nrSub(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get nrStep1 =>
      'With the old radio connected, create an encrypted backup here and save the text somewhere safe.';

  @override
  String get nrStep2 =>
      'Write down the old radio\'s region and modem preset (Radio settings → LoRa).';

  @override
  String get nrStep3 =>
      'Update the new radio\'s firmware to the same version or newer.';

  @override
  String get nrStep4 =>
      'Connect the new radio and set its region before anything else, so it may transmit.';

  @override
  String get nrStep5 =>
      'Paste the backup, review it and restore. Use the same password.';

  @override
  String get nrStep6 =>
      'Check Channels: names and keys should match, and send a test message to someone on each channel.';

  @override
  String get nrStep7 =>
      'The new radio has its own node ID and security key. Tell your contacts, and re-add it as an admin on any nodes you manage remotely.';

  @override
  String get nrReset => 'Start over';

  @override
  String get cpLabel => 'Position shared on this channel';

  @override
  String get cpHelp =>
      'How exact your radio\'s position is when sent on this channel. Other channels keep their own setting.';

  @override
  String get cpNotSet => 'Not set: the firmware decides';

  @override
  String get cpNone => 'Don\'t share position';

  @override
  String get cpExact => 'Exact position';

  @override
  String cpWithin(String distance) {
    return 'Within about $distance';
  }

  @override
  String get rdBattery => 'Radio battery';

  @override
  String get rdNotReported => 'Not reported yet.';

  @override
  String get rdExternal => 'On external power.';

  @override
  String rdChargeNow(int level) {
    return '$level%. Charge the radio before you leave.';
  }

  @override
  String rdChargeSoon(int level) {
    return '$level%. Consider charging or bringing a power bank.';
  }

  @override
  String rdLevel(int level) {
    return '$level%.';
  }

  @override
  String get rdFirmware => 'Firmware';

  @override
  String get rdConnectToCheck => 'Connect your radio to check.';

  @override
  String get rdTooOld => 'Too old.';

  @override
  String get rdUpdateRecommended => 'Update recommended.';

  @override
  String get rdVersionUnknown => 'Version not reported.';

  @override
  String get rdSupported => 'Supported.';

  @override
  String get rdChannels => 'Channels';

  @override
  String get rdNoChannels => 'No channels on this radio.';

  @override
  String rdSosChannelGone(int channel) {
    return 'SOS channel $channel no longer exists. Pick another in your trip plan.';
  }

  @override
  String rdChannelsSet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count channels set up.',
      one: '$count channel set up.',
    );
    return '$_temp0';
  }

  @override
  String get rdContacts => 'Trip contacts';

  @override
  String get rdChooseContacts => 'Choose who gets your check-ins and SOS.';

  @override
  String rdNoRoute(String names) {
    return 'No route to $names.';
  }

  @override
  String rdNotHeard(String names) {
    return 'Not heard in the last 2 hours: $names. Run a route test, or check they\'re on.';
  }

  @override
  String rdAllHeard(int count) {
    return 'All $count heard recently.';
  }

  @override
  String get rdPosition => 'Position';

  @override
  String get rdRecentPosition => 'Your radio has a recent position.';

  @override
  String get rdWaitingPhone =>
      'Waiting for a position from this phone. Check location is on.';

  @override
  String get rdNoPosition =>
      'No recent position, so others can\'t see where you are. Turn on the radio\'s GPS or share this phone\'s location.';

  @override
  String get rdBackground => 'Background';

  @override
  String get rdBackgroundRestricted =>
      'Battery optimisation can cut the link with the screen off. Set NOTORYX Connect to \"Unrestricted\".';

  @override
  String get rdBackgroundOk =>
      'The app can stay connected with the screen off.';

  @override
  String get rdCouldntCheck => 'Couldn\'t check.';

  @override
  String get rpTitle => 'Readiness check';

  @override
  String get rpReady => 'Ready to go';

  @override
  String get rpCheck => 'Check these before you leave';

  @override
  String get rpNotReady => 'Not ready yet';

  @override
  String get rpNeedRadio => 'Some checks need your radio';

  @override
  String get rpNotReceived =>
      'Sent or queued does not mean received. Agree a backup plan.';

  @override
  String get rpTestRoute => 'Test a route';

  @override
  String get rpTestHint =>
      'Sends one route request to that contact. Use sparingly on busy meshes.';

  @override
  String get rpRouteFound => 'Route found';

  @override
  String get rpNoRoute => 'No route found';

  @override
  String get rpNotTested => 'Not tested';

  @override
  String get rpTest => 'Test';

  @override
  String get rpStatusReady => 'Ready';

  @override
  String get rpStatusCheck => 'Check';

  @override
  String get rpStatusFix => 'Fix first';

  @override
  String get rpStatusUnknown => 'Unknown';

  @override
  String get cdFixBluetooth => 'Turn on Bluetooth';

  @override
  String get cdFixPermission => 'Allow Bluetooth access';

  @override
  String get cdFixBattery => 'Open battery settings';

  @override
  String get cdFixRetry => 'Try again';

  @override
  String get cdFixScan => 'Scan for radios';

  @override
  String get cdFixFirmware => 'How to update';

  @override
  String get cdTheRadio => 'the radio';

  @override
  String get cdYourRadio => 'your radio';

  @override
  String get cdBluetoothOffDetail =>
      'Bluetooth is off. Turn it on and the app reconnects by itself.';

  @override
  String get cdPermissionDetail =>
      'The app isn\'t allowed to use Bluetooth. Allow \"Nearby devices\" when asked, or in Android Settings → Apps → NOTORYX Connect → Permissions.';

  @override
  String cdPairedDetail(String name) {
    return '$name may be connected to another phone or app. A radio talks to one phone at a time: close the other app or turn off Bluetooth on the other phone, then try again. If it keeps failing, forget the radio in Android Bluetooth settings and pair again.';
  }

  @override
  String cdTimeoutDetail(String name) {
    return '$name didn\'t answer in time. Move closer, check it\'s switched on, or restart it, then try again.';
  }

  @override
  String get cdNetworkDetail =>
      'Couldn\'t reach the radio over the network. Check the phone and radio are on the same Wi-Fi, and that the address and port (usually 4403) are right.';

  @override
  String get cdUsbDetail =>
      'The USB link failed. Unplug and plug the cable back in, and allow USB access when Android asks.';

  @override
  String cdGaveUpDetail(String name) {
    return 'The link dropped and reconnecting didn\'t work. Check $name is on and in range, then try again.';
  }

  @override
  String get cdNotMeshtasticDetail =>
      'The device answered but doesn\'t look like a Meshtastic radio, or its firmware is too old.';

  @override
  String get cdUnknownProblem => 'Unknown problem.';

  @override
  String get cdBluetooth => 'Bluetooth';

  @override
  String get cdOn => 'On.';

  @override
  String get cdBluetoothOff => 'Bluetooth is off.';

  @override
  String get cdCouldntCheck => 'Couldn\'t check.';

  @override
  String get cdAccess => 'Bluetooth access';

  @override
  String get cdAllowed => 'Allowed.';

  @override
  String get cdNotAllowed =>
      'The app isn\'t allowed to find and connect to radios.';

  @override
  String get cdLink => 'Radio link';

  @override
  String cdConnectedTo(String name) {
    return 'Connected to $name.';
  }

  @override
  String cdConnectingTo(String name) {
    return 'Connecting to $name…';
  }

  @override
  String get cdNoneFound =>
      'No radios found. Check the radio is on and within a few metres, that Bluetooth is enabled in its settings, and that it isn\'t connected to another phone.';

  @override
  String get cdNotConnected => 'Not connected.';

  @override
  String get cdBackground => 'Background';

  @override
  String get cdBatteryOptimised =>
      'Battery optimisation can cut the radio link when the screen is off. Set NOTORYX Connect to \"Unrestricted\".';

  @override
  String get cdBackgroundOk => 'The link can stay open with the screen off.';

  @override
  String get cdFirmware => 'Firmware';

  @override
  String get cdFirmwareTooOld => 'Firmware too old.';

  @override
  String get cdSupported => 'Supported.';

  @override
  String get cpFlasherCopied =>
      'Copied flasher.meshtastic.org. Open it on a computer with the radio plugged in.';

  @override
  String cpFixFailed(String error) {
    return 'That didn\'t work: $error';
  }

  @override
  String get cpReportCopied =>
      'Report copied. It holds connection details only: no messages, keys or positions.';

  @override
  String get cpTitle => 'Connection doctor';

  @override
  String get cpChecking => 'Checking…';

  @override
  String get cpNoProblems => 'No problems found';

  @override
  String cpProblems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problems found',
      one: '1 problem found',
    );
    return '$_temp0';
  }

  @override
  String get cpStillFails =>
      'If the radio still won\'t connect, copy the report below and share it.';

  @override
  String get cpFixFirst => 'Fix the first problem, then check again.';

  @override
  String get cpCheckAgain => 'Check again';

  @override
  String get cpCopyReport => 'Copy report';

  @override
  String get cpRecentEvents => 'Recent connection events';

  @override
  String get cpNoEvents =>
      'Nothing yet. Events appear here as the app connects.';

  @override
  String get cpOk => 'OK';

  @override
  String get cpProblem => 'Problem';

  @override
  String get cpUnknown => 'Unknown';

  @override
  String get sntTitle => 'Community moderation';

  @override
  String get sntToolSubtitle =>
      'Report spam to NOTORYX moderators and see flagged nodes';

  @override
  String get sntIntro =>
      'Reports go to NOTORYX moderators, who review each one by hand. Approved bans come back as an advisory list: flagged nodes get a label, and nothing on the mesh is blocked.';

  @override
  String get sntEnable => 'Use community moderation';

  @override
  String get sntEnableSub =>
      'Off by default. While it is off, NOTORYX never contacts the moderation service.';

  @override
  String get sntHide => 'Hide messages from flagged senders';

  @override
  String get sntHideSub =>
      'Channel messages only. You can turn this off at any time.';

  @override
  String sntSynced(String time) {
    return 'Ban list updated $time';
  }

  @override
  String get sntNeverSynced => 'Ban list not downloaded yet';

  @override
  String sntFlaggedCount(int count) {
    return 'Flagged nodes: $count';
  }

  @override
  String sntQueued(int count) {
    return 'Reports waiting to send: $count';
  }

  @override
  String get sntRefresh => 'Update now';

  @override
  String get sntYourNode => 'Your node';

  @override
  String get sntYourNodeClear => 'Your node is not flagged.';

  @override
  String sntYourNodeFlagged(String caseRef) {
    return 'Your node is flagged (case $caseRef). If this is a mistake, you can appeal.';
  }

  @override
  String get sntYourNodeUnknown => 'Connect a radio to check your node.';

  @override
  String get sntAppealPending => 'Your appeal is being reviewed.';

  @override
  String get sntAppeal => 'Appeal';

  @override
  String get sntAppealOther => 'Appeal a case by number';

  @override
  String get sntYourReports => 'Your recent reports';

  @override
  String get sntStateReview => 'Under review by moderators';

  @override
  String get sntStateClosed => 'Closed by moderators';

  @override
  String get sntReport => 'Report to moderators';

  @override
  String sntReportTitle(String name) {
    return 'Report $name';
  }

  @override
  String get sntReasonSpam => 'Spam or advertising';

  @override
  String get sntReasonFlooding => 'Flooding the mesh';

  @override
  String get sntReasonAbuse => 'Harassment or abuse';

  @override
  String get sntReasonImpersonation => 'Impersonation';

  @override
  String get sntReasonOther => 'Other';

  @override
  String get sntNote => 'Details (optional)';

  @override
  String get sntIncludeMessage => 'Include this message';

  @override
  String get sntSends =>
      'Sends the node\'s ID and name, your reason and, if ticked, this message. Not your name, key or location.';

  @override
  String get sntSend => 'Send report';

  @override
  String sntSent(String caseRef) {
    return 'Report sent ($caseRef)';
  }

  @override
  String get sntQueuedOne => 'No connection. The report will be sent later.';

  @override
  String sntRejected(String message) {
    return 'Report not accepted: $message';
  }

  @override
  String get sntOffPrompt => 'Turn on community moderation?';

  @override
  String get sntTurnOn => 'Turn on';

  @override
  String get sntFlagged => 'Flagged';

  @override
  String sntFlaggedHint(String caseRef) {
    return 'Flagged by NOTORYX moderators (case $caseRef). Advisory only.';
  }

  @override
  String get sntCaseRef => 'Case number (SNT-1234)';

  @override
  String get sntStatement => 'Why should the ban be lifted?';

  @override
  String get sntContact => 'Contact (optional, only moderators see it)';

  @override
  String get sntAppealSend => 'Send appeal';

  @override
  String get sntAppealReceived => 'Appeal sent. A moderator will review it.';

  @override
  String get sntAppealUnknown => 'No Meshtastic case has that number.';

  @override
  String get sntAppealNotOpen =>
      'That case has no active ban, or an appeal is already waiting.';

  @override
  String get sntAppealTooMany => 'Too many appeals. Try again in a minute.';

  @override
  String get sntFailed =>
      'Couldn\'t reach the moderation service. Try again later.';

  @override
  String get pvSent7 =>
      'Reports, appeals and ban-list checks to NOTORYX moderators through sentinel-relay.meshmayhem.org, only if you turn on Community moderation';

  @override
  String get psTitle => 'Find a place';

  @override
  String get psHint => 'Node, waypoint or place name';

  @override
  String get psNoLocal => 'No nodes or waypoints match. Try searching online.';

  @override
  String get psOnlineNote =>
      'Searching online sends what you typed to OpenStreetMap\'s Nominatim service, which also sees your IP address. It needs internet access.';

  @override
  String get psSearchOnline => 'Search online';

  @override
  String get psTooSoon => 'Wait a second before searching online again.';

  @override
  String get psOnlineFailed =>
      'Couldn\'t search online. Check the phone has internet access and try again.';

  @override
  String get psNoOnline => 'No places found online.';

  @override
  String get psAttribution => 'Place data © OpenStreetMap contributors';

  @override
  String get psKindNode => 'Node';

  @override
  String get psKindWaypoint => 'Waypoint';

  @override
  String get psKindOnline => 'Place';

  @override
  String get mapFindPlace => 'Find a place';

  @override
  String mapFoundPin(String name) {
    return 'Found: $name';
  }

  @override
  String get pvSent8 =>
      'What you type into Find a place, to OpenStreetMap\'s Nominatim service, only when you press Search online; it sees your IP address';

  @override
  String get takReceiveTitle => 'From ATAK';

  @override
  String get takReceiveIntro =>
      'Shows markers that ATAK on this phone shares, such as team members and map points, on this app\'s map. They stay on this phone and are never sent over the mesh.';

  @override
  String get takReceiveSwitch => 'Show ATAK markers on the map';

  @override
  String get takReceivePort => 'UDP port to listen on';

  @override
  String takReceiveStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Showing $count markers',
      one: 'Showing $count marker',
      zero: 'Listening. No markers yet.',
    );
    return '$_temp0';
  }

  @override
  String takReceiveProblem(String error) {
    return 'Could not listen: $error';
  }

  @override
  String get takReceiveHowTo =>
      'In ATAK, open Settings, then Network Preferences, then Manage Outputs, and add a UDP output to 127.0.0.1 on this port. Markers disappear when ATAK says they are stale.';

  @override
  String get takLanReceiveIntro =>
      'Shows markers that ATAK shares via multicast on your local Wi-Fi network, such as team members and map points.';

  @override
  String get takLanReceiveHowTo =>
      'In ATAK, open Settings, then Network Preferences, then Manage Outputs, and add a UDP Multicast output to group 239.2.3.1 on this port. Port 6969 is the standard ATAK SA multicast port. Markers disappear when ATAK says they are stale.';

  @override
  String get takClear => 'Clear markers';

  @override
  String get takFriendly => 'Friendly';

  @override
  String get takHostile => 'Hostile';

  @override
  String get takNeutral => 'Neutral';

  @override
  String get takUnknown => 'Unknown';

  @override
  String get takPoint => 'Map point';

  @override
  String mapTakPin(String kind, String callsign) {
    return 'ATAK $kind: $callsign';
  }

  @override
  String mapTakUpdated(String time, String stale) {
    return 'From ATAK, updated $time. Shown until $stale.';
  }

  @override
  String get takSamePort =>
      'Use a different port from the one positions are sent to.';

  @override
  String get nodesFavoritesOnly => 'Favorites only';

  @override
  String get nodesNoFavorites => 'No favorites yet';

  @override
  String get nodesNoFavoritesHint =>
      'Open a node and tap its star to trust it. Favorites only then shows just the people you trust.';

  @override
  String get mapShowAllNodes => 'Show all nodes';

  @override
  String get topologyTitle => 'Network diagram';

  @override
  String get topologyEmpty =>
      'Nothing to draw yet. Nodes appear once your radio knows how many hops away they are, or a node sends Neighbor Info.';

  @override
  String get topologyHint =>
      'Your radio is in the middle and each ring is one more hop. Lines are links from Neighbor Info reports (bolder = better signal) and nodes your radio hears directly. Tap a dot to open the node.';

  @override
  String get topologyNoReports =>
      'No Neighbor Info reports yet, so only nodes heard directly have lines. Turn on the Neighbor Info module on your radios to see more links.';

  @override
  String topologyRing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops away',
      one: '1 hop away',
      zero: 'Heard directly',
    );
    return '$_temp0';
  }

  @override
  String topologyLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count links',
      one: '1 link',
    );
    return '$_temp0';
  }

  @override
  String topologySemantics(int count, int rings) {
    return 'Network diagram: $count nodes on $rings rings around your radio.';
  }

  @override
  String get mapRouteWatchTitle => 'Off-route alert';

  @override
  String get mapRouteWatchLimit => 'Alert when someone is farther than';

  @override
  String get mapRouteWatchWho => 'Watch';

  @override
  String get mapRouteWatchHint =>
      'Each watched person who has been on the route alerts once when they go past the limit, and again only after coming back. The alert keeps working after the route\'s waypoints expire. One route at a time.';

  @override
  String get mapRouteWatchStart => 'Watch';

  @override
  String get mapRouteWatchStop => 'Stop';

  @override
  String mapRouteWatching(String name, String distance) {
    return 'Watching $name • alert past $distance';
  }

  @override
  String get njTitle => 'Node journal';

  @override
  String get njToolSub => 'Every node this phone has heard, and how it behaves';

  @override
  String get njSubtitle =>
      'Kept on this phone across every radio. Labels are best guesses from what was heard.';

  @override
  String get njStorageProblem =>
      'The journal couldn\'t be read from storage. New entries are kept until the app closes.';

  @override
  String get njEmptyTitle => 'Nothing heard yet';

  @override
  String get njEmptyDetail =>
      'Nodes appear here the first time a radio hears them.';

  @override
  String get njSearch => 'Search names, IDs and tags';

  @override
  String get njAll => 'All';

  @override
  String njCount(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get njNoMatch => 'No nodes match.';

  @override
  String get njLearning => 'Still learning';

  @override
  String njLastHeard(String time) {
    return 'Last heard $time';
  }

  @override
  String njFirstHeard(String time) {
    return 'First heard $time';
  }

  @override
  String njStats(int heard, int days) {
    return 'Heard $heard times on $days days';
  }

  @override
  String get njSteadyRelay => 'Always-on relay';

  @override
  String get njRoamer => 'Roamer';

  @override
  String get njRegular => 'Regular visitor';

  @override
  String get njRarelyHeard => 'Rarely heard';

  @override
  String get njNewcomer => 'Newcomer';

  @override
  String get njGoneQuiet => 'Gone quiet';

  @override
  String get njInternetLinked => 'Internet-linked';

  @override
  String get njConfLow => 'Low confidence';

  @override
  String get njConfMedium => 'Medium confidence';

  @override
  String get njConfHigh => 'High confidence';

  @override
  String njEvHoursOnAir(int a, int b) {
    return 'On the air in $a of the last $b hours';
  }

  @override
  String njEvPlacesSpread(int count, String distance) {
    return 'Reported $count places up to $distance apart';
  }

  @override
  String njEvStaysPut(String distance) {
    return 'Reported positions stay within $distance';
  }

  @override
  String njEvExternalPower(int count) {
    return '$count updates said it runs on external power';
  }

  @override
  String njEvDaysHeard(int count) {
    return 'Heard on $count different days';
  }

  @override
  String njEvFewHours(int hours, int days) {
    return 'Heard in only $hours hours over $days days';
  }

  @override
  String njEvFirstHeard(int hours) {
    return 'First heard $hours hours ago';
  }

  @override
  String njEvSilentDays(int days) {
    return 'Silent for $days days';
  }

  @override
  String njEvViaInternet(int a, int b) {
    return '$a of $b updates came over the internet';
  }

  @override
  String get njWhy => 'What it tends to do';

  @override
  String get njNoLabels => 'Not enough heard yet to describe this node.';

  @override
  String get njTags => 'Tags';

  @override
  String get njAddTag => 'Add tag';

  @override
  String njAddThisTag(String tag) {
    return 'Add tag $tag';
  }

  @override
  String njRemoveTag(String tag) {
    return 'Remove tag $tag';
  }

  @override
  String get njNotes => 'Notes';

  @override
  String get njNoteHint => 'Anything worth remembering about this node';

  @override
  String get njSaveNote => 'Save note';

  @override
  String get njSaved => 'Saved';

  @override
  String get njSaveFailed =>
      'Couldn\'t save. The change is kept until the app closes.';

  @override
  String get drTitle => 'Day replay';

  @override
  String get drToolSub => 'Play back where your team went on a chosen day';

  @override
  String get drSubtitle =>
      'Trip contacts and this radio, kept on this phone for 14 days.';

  @override
  String get drEmptyTitle => 'No days recorded yet';

  @override
  String get drEmptyDetail =>
      'Add people as trip contacts. Their positions are kept by day from then on.';

  @override
  String get drDay => 'Day';

  @override
  String get drNoPositions => 'No positions on this day.';

  @override
  String get drPlay => 'Play';

  @override
  String get drPause => 'Pause';

  @override
  String drAt(String time) {
    return 'At $time';
  }

  @override
  String get drSpeed => 'Speed';

  @override
  String drSpeedTimes(int times) {
    return '$times×';
  }

  @override
  String get drWho => 'Team at this time';

  @override
  String drNotYet(String time) {
    return 'First position at $time';
  }

  @override
  String drMoving(String time) {
    return 'On the move, last report $time';
  }

  @override
  String drStill(String time) {
    return 'Last report $time';
  }

  @override
  String drCovered(String distance) {
    return 'Covered $distance so far';
  }

  @override
  String drMapSummary(int count, String time) {
    return 'Map of $count team members at $time. Their positions are listed below.';
  }

  @override
  String get clTitle => 'Checklists';

  @override
  String get clToolSub =>
      'Reusable checklists that work offline, with saved records';

  @override
  String get auTitle => 'Automations';

  @override
  String get auToolSub =>
      'Rules that send, alert or change channel when something happens';

  @override
  String get auSubtitle =>
      'Rules run on this phone while a radio is connected. Messages they send start with [auto] so other automations ignore them. Each rule waits its cooldown, and all rules together run at most 30 times an hour.';

  @override
  String get auNotReady =>
      'Rules run only while a radio is connected and ready.';

  @override
  String get auStorageProblem =>
      'Saved automations couldn\'t be read or saved.';

  @override
  String get auWebhooks => 'Allow web requests';

  @override
  String get auWebhooksSub =>
      'Needs internet. Webhook actions send what happened to the address you give. Off until you turn it on.';

  @override
  String get auRules => 'Rules';

  @override
  String get auEmpty => 'No automations yet.';

  @override
  String get auNew => 'New automation';

  @override
  String get auEdit => 'Edit automation';

  @override
  String auToggle(String name) {
    return '$name on';
  }

  @override
  String auWhenAny(String list) {
    return 'When any: $list';
  }

  @override
  String auWhenAll(String list) {
    return 'When all: $list';
  }

  @override
  String auThen(String list) {
    return 'Then: $list';
  }

  @override
  String get auNeedsInternet => 'Needs internet';

  @override
  String get auWebOffNote =>
      'Needs internet. Web requests are off, so this won\'t run until you allow them.';

  @override
  String get auActivity => 'Recent activity';

  @override
  String get auNoActivity => 'Nothing has run yet.';

  @override
  String auRunOk(String rule, String action) {
    return '$rule: $action';
  }

  @override
  String auRunFailed(String rule, String action, String problem) {
    return '$rule: $action (didn\'t run: $problem)';
  }

  @override
  String get auProblemNotConnected => 'radio not connected';

  @override
  String get auProblemWebOff => 'web requests are off';

  @override
  String auProblemHttp(int status) {
    return 'server answered $status';
  }

  @override
  String get auProblemFailed => 'failed';

  @override
  String get auName => 'Name';

  @override
  String get auNeedAll =>
      'Give it a name, at least one trigger and at least one action.';

  @override
  String get auMatch => 'Run when';

  @override
  String get auMatchAny => 'Any trigger (OR)';

  @override
  String get auMatchAll => 'All triggers (AND)';

  @override
  String get auTriggers => 'Triggers';

  @override
  String get auActions => 'Actions';

  @override
  String get auAddTrigger => 'Add trigger';

  @override
  String get auAddAction => 'Add action';

  @override
  String get auRemove => 'Remove';

  @override
  String get auCooldown => 'Wait at least this long between runs';

  @override
  String auMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String get auSave => 'Save';

  @override
  String get auDelete => 'Delete automation';

  @override
  String get auCancel => 'Cancel';

  @override
  String get auAdd => 'Add';

  @override
  String get auKindBattery => 'Battery low';

  @override
  String get auKindTime => 'Time of day';

  @override
  String get auKindZone => 'Geofence zone';

  @override
  String get auKindMessage => 'Message received';

  @override
  String get auKindPresence => 'Node online or offline';

  @override
  String get auKindSend => 'Send message';

  @override
  String get auKindAlert => 'Show alert';

  @override
  String get auKindChannel => 'Change channel (add from link)';

  @override
  String get auKindSound => 'Play alert sound';

  @override
  String get auKindWebhook => 'Webhook (needs internet)';

  @override
  String auTrigBattery(String node, int percent) {
    return '$node battery below $percent%';
  }

  @override
  String auTrigTime(String time) {
    return 'Every day at $time';
  }

  @override
  String auTrigTimeDays(String time, String days) {
    return 'At $time on $days';
  }

  @override
  String auTrigZoneEnter(String who, String zone) {
    return '$who enters $zone';
  }

  @override
  String auTrigZoneLeave(String who, String zone) {
    return '$who leaves $zone';
  }

  @override
  String get auZoneMissing => 'a deleted zone';

  @override
  String get auAnyNode => 'Any node';

  @override
  String get auTrigMessageAny => 'Any message received';

  @override
  String auTrigMessageHas(String text) {
    return 'Message containing “$text”';
  }

  @override
  String auTrigOnline(String node, int minutes) {
    return '$node back after $minutes min quiet';
  }

  @override
  String auTrigOffline(String node, int minutes) {
    return '$node quiet for $minutes min';
  }

  @override
  String auActSend(String target, String text) {
    return 'Send to $target: $text';
  }

  @override
  String auActAlert(String text) {
    return 'Alert: $text';
  }

  @override
  String auActWebhook(String host) {
    return 'Web request to $host';
  }

  @override
  String get auNode => 'Node';

  @override
  String get auBelow => 'Below';

  @override
  String get auTime => 'Time';

  @override
  String get auDays => 'Days (none picked means every day)';

  @override
  String get auZone => 'Zone';

  @override
  String get auNoZones => 'No zones yet. Add a geofence zone on the map first.';

  @override
  String get auEnters => 'Enters';

  @override
  String get auLeaves => 'Leaves';

  @override
  String get auContains => 'Containing (optional)';

  @override
  String get auDirect => 'Direct messages only';

  @override
  String get auChannel => 'Channel';

  @override
  String auChannelN(int index) {
    return 'Channel $index';
  }

  @override
  String get auAnywhere => 'Any channel';

  @override
  String get auGoesQuiet => 'Goes quiet';

  @override
  String get auComesBack => 'Comes back';

  @override
  String get auAfter => 'After';

  @override
  String get auEveryone => 'Everyone on a channel';

  @override
  String get auOneNode => 'One node';

  @override
  String get auMessage => 'Message';

  @override
  String get auAlertText => 'Alert text';

  @override
  String auPlaceholders(String list) {
    return 'You can use $list.';
  }

  @override
  String get auLink => 'Channel share link';

  @override
  String get auLinkHint =>
      'Adds the link\'s channels to the radio and keeps the ones already there.';

  @override
  String get auBadLink => 'That isn\'t a channel share link.';

  @override
  String get auUrl => 'Web address (https://…)';

  @override
  String get auBadUrl => 'Enter a full http or https address.';

  @override
  String get clSubtitle =>
      'Everything stays on this phone. Each finished run is kept with its times and can be exported.';

  @override
  String get clStorageProblem =>
      'Saved checklists couldn\'t be read. Changes are kept until the app closes and nothing stored is overwritten.';

  @override
  String get clInProgress => 'In progress';

  @override
  String get clChecklists => 'Checklists';

  @override
  String get clCompleted => 'Completed';

  @override
  String get clEmptyTitle => 'No checklists yet';

  @override
  String get clEmptyDetail => 'Make your own, or start from two common ones.';

  @override
  String get clAddStarters => 'Add starter checklists';

  @override
  String get clStarterRadio => 'Radio check';

  @override
  String get clStarterRadio0 => 'Battery above half';

  @override
  String get clStarterRadio1 => 'Channel and region match the team';

  @override
  String get clStarterRadio2 => 'Position sharing set as agreed';

  @override
  String get clStarterRadio3 => 'Test message delivered';

  @override
  String get clStarterRadio4 => 'Spare power packed';

  @override
  String get clNew => 'New checklist';

  @override
  String get clEdit => 'Edit checklist';

  @override
  String clEditNamed(String name) {
    return 'Edit $name';
  }

  @override
  String clStartNamed(String name) {
    return 'Start $name';
  }

  @override
  String clSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String clProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get clName => 'Name';

  @override
  String get clStepsLabel => 'Steps';

  @override
  String clStepN(int n) {
    return 'Step $n';
  }

  @override
  String clMoveUp(int n) {
    return 'Move step $n up';
  }

  @override
  String clMoveDown(int n) {
    return 'Move step $n down';
  }

  @override
  String clRemoveStep(int n) {
    return 'Remove step $n';
  }

  @override
  String get clAddStep => 'Add step';

  @override
  String get clNeedTitleAndStep =>
      'Give the checklist a name and at least one step.';

  @override
  String get clSave => 'Save checklist';

  @override
  String get clDelete => 'Delete';

  @override
  String get clCancel => 'Cancel';

  @override
  String get clDeleteTitle => 'Delete this checklist?';

  @override
  String get clDeleteBody => 'Records of earlier runs are kept.';

  @override
  String clStarted(String time) {
    return 'Started $time';
  }

  @override
  String clFinishedAt(String time) {
    return 'Finished $time';
  }

  @override
  String clTickedAt(String time) {
    return 'Done $time';
  }

  @override
  String get clNote => 'Note';

  @override
  String get clNoNote => 'No note.';

  @override
  String get clNoteHint => 'Anything to remember about this run';

  @override
  String get clFinish => 'Finish and save record';

  @override
  String get clFinishEarlyTitle => 'Finish with steps left?';

  @override
  String clFinishEarlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps are not done. They are saved as not done.',
      one: '1 step is not done. It is saved as not done.',
    );
    return '$_temp0';
  }

  @override
  String get clKeepGoing => 'Keep going';

  @override
  String get clExport => 'Export record';

  @override
  String get clExportCsv => 'Spreadsheet (CSV)';

  @override
  String get clExportJson => 'Data file (JSON)';

  @override
  String get clExportFailed => 'Couldn\'t open the share sheet.';

  @override
  String nodesLookalike(String name) {
    return 'Name looks like $name';
  }

  @override
  String chatsLookalikeBody(String name, String trusted) {
    return '$name is a different radio from $trusted, but its name looks almost the same. Anyone can pick any name, so check with $trusted\'s owner before trusting it.';
  }

  @override
  String get tsShare => 'Share trip plan';

  @override
  String get tsReturnPrompt => 'When do you expect to be back? (optional)';

  @override
  String get tsMyRadioUnknown => 'My radio: not connected when this was made';

  @override
  String get tsNotStarted => 'Trip not started yet';

  @override
  String get tsContacts => 'People with me (trip contacts) and their radios:';

  @override
  String get tsNoContacts => 'none set';

  @override
  String get tsIfNoContact =>
      'If you haven\'t heard from me by the time I expect to be back, try to reach me and the people above. If you still can\'t, call the local emergency number and give them this plan.';

  @override
  String get tsFooter =>
      'Made with NOTORYX Connect. Off-grid radios can be out of range for hours; silence alone doesn\'t mean something is wrong.';

  @override
  String tsTitle(String name) {
    return 'Trip plan: $name';
  }

  @override
  String tsMyRadio(String name, String id) {
    return 'My radio: $name ($id)';
  }

  @override
  String tsStarted(String time) {
    return 'Trip started: $time';
  }

  @override
  String tsReturnBy(String when) {
    return 'Expected back: $when';
  }

  @override
  String tsLastCheckIn(String label, String time) {
    return 'Last check-in: $label at $time';
  }

  @override
  String tsLastPosition(String coords) {
    return 'Last known position: $coords';
  }

  @override
  String tsOverdueRule(int minutes) {
    return 'My app warns our group if anyone is silent for $minutes minutes.';
  }

  @override
  String get ldTitle => 'Local mesh discovery';

  @override
  String get ldPlanOnly =>
      'Plan only — scanning is not enabled. No radio settings are changed and no packets are transmitted.';

  @override
  String get ldPresets => 'LoRa presets';

  @override
  String ldListenPer(int minutes) {
    return 'Listen per preset: $minutes minutes';
  }

  @override
  String get ldSelectPreset => 'Select at least one preset.';

  @override
  String ldEstimate(int minutes) {
    return 'Estimated listening time: $minutes minutes';
  }

  @override
  String get ldStartScan => 'Start scan (not yet available)';

  @override
  String get ldAlreadyHeard => 'Already heard on connected radio';

  @override
  String ldObserved(int count) {
    return '$count observed nodes — existing radio data only; no scan has started.';
  }

  @override
  String ldLastHeard(String date, String time) {
    return 'Last heard: $date $time';
  }

  @override
  String get lpHeightRange => 'Antenna heights must be between 0 and 300 m.';

  @override
  String lpTerrainFailed(String error) {
    return 'Could not get terrain heights. Check your internet connection. ($error)';
  }

  @override
  String get lpTitle => 'Link planner';

  @override
  String get lpIntro =>
      'Check whether two nodes can reach each other over the hills between them.';

  @override
  String get lpNeedPositions =>
      'At least two nodes need a known position. Positions come from the mesh once a radio is connected.';

  @override
  String get lpLink => 'Link';

  @override
  String get lpFrom => 'From';

  @override
  String get lpTo => 'To';

  @override
  String get lpFromAntenna => 'From antenna (m above ground)';

  @override
  String get lpToAntenna => 'To antenna (m above ground)';

  @override
  String get lpBand => 'Frequency band';

  @override
  String get lpChecking => 'Checking terrain…';

  @override
  String get lpCheck => 'Check line of sight';

  @override
  String get lpPrivacy =>
      'Terrain heights come from the Open-Meteo elevation service, which receives the points along this line. Needs internet.';

  @override
  String get lpResult => 'Result';

  @override
  String get lpClearTitle => 'Clear line of sight';

  @override
  String get lpMarginalTitle => 'Line of sight, but close to the ground';

  @override
  String get lpBlockedTitle => 'Blocked by terrain';

  @override
  String get lpClearBody =>
      'The path clears the terrain with room to spare. This link should work if both radios are in range.';

  @override
  String get lpMarginalBody =>
      'The ground comes close to the path, which weakens the signal. Raising an antenna a few metres may help.';

  @override
  String lpBlockedBody(String distance) {
    return 'Terrain is in the way about $distance from the start. A relay on high ground or taller antennas may get around it.';
  }

  @override
  String get lpDistance => 'Distance';

  @override
  String get lpPathLoss => 'Path loss';

  @override
  String get lpBlockedBy => 'Blocked by';

  @override
  String get lpLowestClearance => 'Lowest clearance';

  @override
  String get lpProfile => 'Height profile';

  @override
  String lpProfileLabel(int low, int high) {
    return 'Height profile. Ground from $low to $high metres.';
  }

  @override
  String get lpProfileLegend =>
      'Shaded: ground, including the curve of the earth. Line: the direct path between antennas. Dashed: bottom of the Fresnel zone; keep most of the space above it clear.';

  @override
  String get lpEstimateNote =>
      'This is an estimate from 90 m terrain data. Trees and buildings are not included.';

  @override
  String get mhGood => 'Good';

  @override
  String get mhBusy => 'Busy';

  @override
  String get mhOverloaded => 'Overloaded';

  @override
  String get mhNotReported => 'Not reported';

  @override
  String get mhTitle => 'Mesh health';

  @override
  String get mhConnect =>
      'Connect to a radio to see live readings. Figures below may be out of date.';

  @override
  String get mhNeedsRoom => 'The mesh needs some room';

  @override
  String get mhPlentyRoom =>
      'The channel has plenty of room. Messages should get through normally.';

  @override
  String get mhAirtime => 'Airtime';

  @override
  String get mhChannelBusy => 'Channel busy';

  @override
  String get mhChannelBusyHelp =>
      'How much of the time anyone is transmitting, as your radio hears it.';

  @override
  String get mhYourTx => 'Your transmit time';

  @override
  String get mhYourTxHelp =>
      'Share of the last hour your radio spent sending. Many regions allow about 10%.';

  @override
  String get mhTraffic => 'Traffic';

  @override
  String get mhMsgsHour => 'Messages, last hour';

  @override
  String get mhSentReached => 'Your messages that reached the mesh (24 h)';

  @override
  String get mhMessageHops => 'How far messages travel (24 h)';

  @override
  String get mhMessageHopsHelp =>
      'Messages you received, by how many relays they came through.';

  @override
  String get mhViaInternet => 'Internet';

  @override
  String mhOfTotal(int count, int total) {
    return '$count of $total';
  }

  @override
  String mhBarNodes(String label, int count, int total) {
    return '$label: $count of $total nodes';
  }

  @override
  String mhBarMessages(String label, int count, int total) {
    return '$label: $count of $total messages';
  }

  @override
  String get mhMsgsDay => 'Messages, last day';

  @override
  String get mhNodes => 'Nodes';

  @override
  String get mhHeard2h => 'Heard in last 2 h';

  @override
  String get mhQuiet => 'Quiet longer';

  @override
  String get mhHopDistance => 'Distance in hops';

  @override
  String get mhHopUnknown => 'Unknown';

  @override
  String get mhHopDirect => 'Direct';

  @override
  String mhHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops',
      one: '1 hop',
    );
    return '$_temp0';
  }

  @override
  String get mhLastSignal => 'Signal of last packet';

  @override
  String get mhBusiest => 'Busiest transmitters';

  @override
  String get mhYourRadio => 'Your radio';

  @override
  String get mhFootnote =>
      'Figures come from device telemetry that nodes send every so often, so they can lag a few minutes behind.';

  @override
  String mhMarks(String busy, String limit) {
    return 'Marks at $busy% busy and $limit% limit';
  }

  @override
  String get mtTitle => 'Mesh tools';

  @override
  String get mtLocalDiscovery => 'Local mesh discovery';

  @override
  String get mtRangeTest => 'Range test';

  @override
  String get mtStoreForward => 'Store & forward';

  @override
  String get mtRangeHelp =>
      'Set one radio as the Range Test sender (Settings → Change radio settings → Rangetest: enabled, sender interval). Carry this radio away from it; each packet heard appears here with signal and distance. Gaps in the sequence number are lost packets.';

  @override
  String mtPacketsHeard(int count) {
    return '$count packets heard';
  }

  @override
  String get mtClear => 'Clear';

  @override
  String mtLastMinutes(int n) {
    return 'Last $n minutes';
  }

  @override
  String mtLastHours(int n) {
    return 'Last $n hours';
  }

  @override
  String get mtStoreForwardHelp =>
      'A Store & Forward router keeps recent messages and can replay the ones you missed while out of range. Replayed messages appear in Chats.';

  @override
  String get mtCatchUp => 'Catch up automatically';

  @override
  String get mtCatchUpHelp =>
      'After 15 minutes or more offline, ask a router once per connection for what you missed';

  @override
  String get mtReplayFrom => 'Replay messages from';

  @override
  String get mtNoRouters =>
      'No Store & Forward router heard yet. Routers announce themselves with a heartbeat every few minutes, if heartbeats are enabled on them.';

  @override
  String mtHeardAt(String time) {
    return 'Heard $time';
  }

  @override
  String get mtHistoryRequested => 'History requested.';

  @override
  String mtRequestFailed(String error) {
    return 'Request failed: $error';
  }

  @override
  String get mtReplay => 'Replay';

  @override
  String get smsTitle => 'SMS relay';

  @override
  String get smsAllowFirst =>
      'Allow SMS when asked, then turn the relay on again.';

  @override
  String get smsUnsupported => 'This phone cannot send SMS.';

  @override
  String get smsBadContact =>
      'Use a short name (letters, numbers, - or _) and a phone number.';

  @override
  String get smsHelp =>
      'Lets the nodes you choose send a text message through this phone. They send a direct message like \"SMS base: on our way\". Your carrier\'s normal SMS charges apply. This is not an emergency service, and only hand-off to the phone network is confirmed.';

  @override
  String get smsEnable => 'Relay messages by SMS';

  @override
  String get smsContacts => 'Contacts';

  @override
  String smsRemove(String name) {
    return 'Remove $name';
  }

  @override
  String get smsAlias => 'Short name, e.g. base';

  @override
  String get smsNumber => 'Phone number';

  @override
  String get smsAdd => 'Add contact';

  @override
  String get smsAllowedNodes => 'Nodes allowed to send';

  @override
  String get smsNoNodes => 'No nodes heard yet.';

  @override
  String get trcTitle => 'Traceroute';

  @override
  String get trcThisRadio => 'This radio';

  @override
  String get trcDestination => 'Destination node';

  @override
  String get trcRunning => 'Tracing… up to 60 s';

  @override
  String get trcHistTitle => 'Past traces';

  @override
  String get trcHistClear => 'Clear';

  @override
  String get trcHistNoAnswer => 'No answer';

  @override
  String get trcHistChanged => 'route changed';

  @override
  String trcHistAnswered(int answered, int total) {
    return 'Answered $answered of $total times.';
  }

  @override
  String trcHistSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get trcRun => 'Run traceroute';

  @override
  String get trcFindingBreak => 'Finding where the path stops…';

  @override
  String trcPathStops(int hops, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'The last $hops of $total hops did not answer.',
      one: 'The last hop of $total did not answer.',
    );
    return 'No reply from the node, so its last route was traced relay by relay. $_temp0 Above is the part that still works.';
  }

  @override
  String get trcHelp =>
      'Firmware limits how often traceroutes can run. Each one uses airtime on every relay, so avoid repeating them quickly.';

  @override
  String get trcConnectFirst => 'Connect to a radio and wait for READY.';

  @override
  String get trcNoNodes => 'No other nodes heard yet.';

  @override
  String get trcDirect => 'Direct — no relays';

  @override
  String trcRelays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relays',
      one: '1 relay',
    );
    return '$_temp0';
  }

  @override
  String get trcRouteThere => 'Route there';

  @override
  String get trcRouteBack => 'Route back';

  @override
  String get trcNoRouteBack => 'Not reported by this firmware';

  @override
  String get trcNoMap => 'Not enough positions to map';

  @override
  String get trcNoMapHelp =>
      'At least two nodes on the route need a known position.';

  @override
  String get trcSnrUnknown => 'SNR unknown';

  @override
  String trcStep(String from, String to, String signal) {
    return '$from to $to, signal $signal';
  }

  @override
  String get omTitle => 'Offline map';

  @override
  String get omHelp =>
      'Import a raster MBTiles map file (for example one exported from a mapping app you\'re licensed to use). It\'s drawn over the online map and works with no internet. Vector (pbf) files aren\'t supported.';

  @override
  String get omNone => 'No offline map imported.';

  @override
  String get omRemove => 'Remove offline map';

  @override
  String get omImport => 'Import MBTiles file';

  @override
  String get omReplace => 'Replace with another file';

  @override
  String omZooms(int min, int max) {
    return 'Zoom $min to $max';
  }

  @override
  String omAdded(String name, int min, int max) {
    return 'Offline map ready: $name, zoom $min to $max';
  }

  @override
  String omUnreadable(String reason) {
    return 'Couldn\'t use that file: $reason';
  }

  @override
  String get deliveryHeld => 'Held: check before sending';

  @override
  String get chatsHeldExplain =>
      'This wasn\'t sent by itself. It\'s over a day old, or sending was cut off and it may already have gone out.';

  @override
  String get chatsSendHeld => 'Send now';

  @override
  String get chatsDeleteQueued => 'Delete without sending';

  @override
  String get chatsReplayed => 'from history';

  @override
  String get chatsReplayedFull =>
      'Replayed from a store-and-forward router\'s history: sent earlier, not just now.';

  @override
  String chatsReplayedAt(String time) {
    return 'Received $time.';
  }

  @override
  String get deliveryProven => 'Delivered • receipt proven';

  @override
  String get deliveryUnproven => 'Delivered • receipt not proven';

  @override
  String get deliveryNoKey =>
      'Delivered • receipt couldn\'t be checked (no key)';

  @override
  String get deliveryForged => 'a receipt failed its check and was ignored';

  @override
  String get chatsSigned => 'Sender\'s signature checked by your radio';

  @override
  String get chatsPkiEncrypted => 'Encrypted to you only';

  @override
  String get gateExcluded => 'Left out of this radio\'s firmware build';

  @override
  String get gateNoHardware => 'This radio doesn\'t have the hardware for this';

  @override
  String formNewerValue(String value) {
    return 'Set by newer firmware (value $value). Left unchanged.';
  }

  @override
  String omArea(String area) {
    return 'Covers $area (dashed outline on the map). Outside it there are no offline tiles.';
  }

  @override
  String omDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiles in this file are damaged and will show blank.',
      one: '1 tile in this file is damaged and will show blank.',
    );
    return '$_temp0';
  }

  @override
  String get ikTitle => 'Identity key (separate backup)';

  @override
  String get ikIntro =>
      'The private key makes this radio the same node to everyone. Back it up to move your identity to a replacement radio. Keep it secret, and never put it on two radios that are on the air at once. Uses the password above.';

  @override
  String get ikBackup => 'Back up identity key';

  @override
  String get ikRestore => 'Put identity key on this radio';

  @override
  String get ikText => 'Encrypted identity key';

  @override
  String get ikNeedsLock =>
      'Set a screen lock on this phone first. The key is only shown or replaced after the phone confirms it\'s you.';

  @override
  String get ikAuthReason =>
      'Confirm it\'s you to use the radio\'s identity key';

  @override
  String get ikAuthFailed => 'Not confirmed. Nothing was read or changed.';

  @override
  String ikReady(String fingerprint) {
    return 'Identity key backed up (fingerprint $fingerprint). Copy the text and keep it somewhere safe.';
  }

  @override
  String ikRestored(String fingerprint) {
    return 'Identity key put on this radio and confirmed by reading it back (fingerprint $fingerprint). Contacts may need to see a new announcement before direct messages work.';
  }

  @override
  String get ikConfirmQ => 'Replace this radio\'s identity?';

  @override
  String ikConfirmBody(String fingerprint, String from, String to) {
    return 'Key $fingerprint, backed up from $from, will replace the key on $to. The old key on this radio is lost unless you backed it up.';
  }

  @override
  String ikDuplicate(String nodes) {
    return 'Warning: $nodes on the mesh already uses this key. Turn that radio off for good first, or two radios will share one identity.';
  }

  @override
  String get ikNoKey =>
      'This radio has no key pair to back up. Its firmware may be too old or have public keys turned off.';

  @override
  String get ikMismatch =>
      'The private and public keys don\'t belong together, so nothing was changed. The backup may be damaged.';

  @override
  String get ikNotApplied =>
      'The radio didn\'t report the restored key afterwards. Check its security settings before relying on it.';

  @override
  String get ikBadFormat => 'That isn\'t an identity key backup.';

  @override
  String get mlTitle => 'Map as a list';

  @override
  String get mlIntro =>
      'Everything on the map in words, nearest first. Directions are from your radio\'s last position.';

  @override
  String get mlNodes => 'Nodes';

  @override
  String get mlWaypoints => 'Waypoints';

  @override
  String get mlWeakAreas => 'Weak coverage areas';

  @override
  String get mlWeakArea => 'Weak signal area';

  @override
  String get mlNone => 'None';

  @override
  String get mlTeam => 'Trip contacts';

  @override
  String get mlSearch => 'Search nodes and waypoints';

  @override
  String mlNoMatch(String query) {
    return 'Nothing matches \"$query\"';
  }

  @override
  String mlLastReading(String ago) {
    return 'last reading $ago';
  }

  @override
  String get mlNoOwnPosition => 'Distance unknown: your radio has no position';

  @override
  String mlDistanceDir(String distance, String dir) {
    String _temp0 = intl.Intl.selectLogic(dir, {
      'n': 'north',
      'ne': 'north-east',
      'e': 'east',
      'se': 'south-east',
      's': 'south',
      'sw': 'south-west',
      'w': 'west',
      'nw': 'north-west',
      'other': '',
    });
    return '$distance $_temp0';
  }

  @override
  String mlHeard(String ago) {
    return 'heard $ago';
  }

  @override
  String mlPositionAge(String ago) {
    return 'position from $ago';
  }

  @override
  String mlReadings(int count, String snr) {
    return '$count readings, average SNR $snr dB';
  }

  @override
  String get chatsManageChannels => 'Manage channels';

  @override
  String get chatsNewChat => 'New chat';

  @override
  String get chatsPinnedSection => 'Pinned';

  @override
  String get chatsChannelsSection => 'Channels';

  @override
  String get chatsDirectSection => 'Direct messages';

  @override
  String get chatsNoMessagesYet => 'No messages yet';

  @override
  String chatsYouPrefix(String text) {
    return 'You: $text';
  }

  @override
  String chatsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
      one: '1 unread',
    );
    return '$_temp0';
  }

  @override
  String get chatsDirectSub => 'Direct message';

  @override
  String get chatsPrimaryChannel => 'Primary channel';

  @override
  String get chatsNoChannels => 'No channels yet. Connect a radio, or add one.';

  @override
  String get chatsNoDirect => 'No direct messages yet';

  @override
  String get chatsNoDirectHint => 'Start one with a node you can hear.';

  @override
  String get chatsSwitch => 'Switch chat';

  @override
  String get chatsShareChannel => 'Share channel';

  @override
  String get chatsEditChannel => 'Edit channel';

  @override
  String get chatsNodeInfo => 'Node details';

  @override
  String chatsPinnedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pinned messages',
      one: '1 pinned message',
    );
    return '$_temp0';
  }

  @override
  String get chatsThreadEmpty => 'No messages here yet';

  @override
  String get chatsNewBelow => 'New messages';

  @override
  String get chatsNeedRadioChannels =>
      'Connect a radio to add or edit channels.';

  @override
  String get chatsScheduleTypeFirst =>
      'Type a message first, then choose when to send it.';

  @override
  String get chChannelsTitle => 'Channels';

  @override
  String get chNew => 'New channel';

  @override
  String get chJoin => 'Join with QR code or link';

  @override
  String get chShare => 'Share my channels';

  @override
  String chFreeSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free slots',
      one: '1 free slot',
    );
    return '$_temp0';
  }

  @override
  String get chAllUsed => 'All 8 channel slots are in use.';

  @override
  String get nodesShowAllBluetooth => 'Show all Bluetooth devices';

  @override
  String nodesHiddenDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count other devices nearby aren\'t Meshtastic radios, so they\'re hidden.',
      one: '1 other device nearby isn\'t a Meshtastic radio, so it\'s hidden.',
    );
    return '$_temp0';
  }

  @override
  String get nodesShowAllOn =>
      'Listing everything nearby. Only needed if your radio doesn\'t show up otherwise.';

  @override
  String get nodesFindAnother => 'Find another radio';

  @override
  String get nodesYourRadioHeading => 'Your radio';

  @override
  String get nodesManage => 'Manage';

  @override
  String get nodesSearch => 'Search nodes';

  @override
  String get nodesActiveNow => 'Active now';

  @override
  String get nodesOlder => 'Older';

  @override
  String get nodesNeverHeard => 'Not heard yet';

  @override
  String get nodesFavorite => 'Favorite';

  @override
  String nodesNoMatch(String query) {
    return 'No nodes match \"$query\"';
  }

  @override
  String get nodesNoMatchHint => 'Search by name, short name or node ID.';

  @override
  String get nodesNoMeshYet => 'No mesh nodes yet';

  @override
  String get nodesNoMeshYetBody =>
      'Nodes appear here as your radio hears them.';

  @override
  String get chUse => 'Use this channel';

  @override
  String get chUseOn => 'On: your radio sends and listens on this channel.';

  @override
  String get chUseOff => 'Off: this slot is empty.';

  @override
  String get chMainAlwaysOn => 'Your main channel. It is always on.';

  @override
  String get chWhoCanRead => 'Who can read it';

  @override
  String get chPrivate => 'Private';

  @override
  String get chPrivateSub =>
      'Its own random key. Only people you share the channel with can read it.';

  @override
  String get chPublic => 'Public';

  @override
  String get chPublicSub =>
      'The default key. Anyone using the default Meshtastic settings can read it.';

  @override
  String get chNone => 'No encryption';

  @override
  String get chNoneSub => 'Anyone in range can read it.';

  @override
  String get chNewKey => 'Make a new key';

  @override
  String get chAdded => 'Channel added. Share it so others can join.';

  @override
  String get chShareAction => 'Share';

  @override
  String get setNoRadio => 'No radio connected';

  @override
  String setChannelsInUse(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count channels: $names',
      one: '1 channel: $names',
      zero: 'No channels in use',
    );
    return '$_temp0';
  }

  @override
  String get rsMainSettings => 'Main settings';

  @override
  String get rsMore => 'More';

  @override
  String get rsModulesSubtitle =>
      'Optional features such as MQTT, telemetry and store & forward';

  @override
  String get rsAdvanced => 'Advanced';

  @override
  String get rsAdvancedSub =>
      'Every settings section, and a check of what this radio supports';

  @override
  String rsNotInFirmware(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count not in this radio\'s firmware',
      one: '1 not in this radio\'s firmware',
    );
    return '$_temp0';
  }

  @override
  String get noticeKeyTitle => 'Security key warning';

  @override
  String get noticeKeyBody =>
      'Your radio reported a problem with its own security key. Direct messages may not be private, or other nodes may need your new key.';

  @override
  String get noticeIdentityTitle => 'Unsigned name change refused';

  @override
  String get noticeIdentityBody =>
      'A node tried to change a known node\'s name or role without a valid signature. Your radio kept the old details.';

  @override
  String get noticeAirtimeTitle => 'Airtime limit reached';

  @override
  String get noticeAirtimeBody =>
      'Your radio stopped a send to stay within its airtime limit. Try again later.';

  @override
  String get noticeGeneralTitle => 'Message from your radio';

  @override
  String noticeRadioSays(String message) {
    return 'Radio: $message';
  }

  @override
  String get noticeDismiss => 'Dismiss';

  @override
  String get trafficTitle => 'Traffic';

  @override
  String get trafficShow => 'Show live traffic';

  @override
  String get trafficHide => 'Hide live traffic';

  @override
  String get trafficLocate => 'Locate';

  @override
  String get trafficLocateNone => 'Your radio has no position yet.';

  @override
  String get trafficFilter => 'Filter';

  @override
  String get trafficFilterTitle => 'Packet types to show';

  @override
  String get trafficSearch => 'Search';

  @override
  String get trafficFit => 'Fit all';

  @override
  String get trafficOptions => 'Options';

  @override
  String get trafficOptionsTitle => 'Traffic options';

  @override
  String get trafficLabels => 'Hop labels';

  @override
  String get trafficLabelsHelp => 'Name each hop while a route is on screen.';

  @override
  String get trafficClear => 'Clear the route card';

  @override
  String get trafficPathHelp =>
      'Only traceroutes name every relay. Other packets show the sender, the hop count and the last relay when the radio reports it.';

  @override
  String get trafficAdvert => 'Node info';

  @override
  String get trafficDirect => 'Direct message';

  @override
  String get trafficChannel => 'Channel message';

  @override
  String get trafficAck => 'Acknowledgement';

  @override
  String get trafficTrace => 'Traceroute';

  @override
  String get trafficOther => 'Other';

  @override
  String get trafficListening => 'Listening for packets…';

  @override
  String get trafficDirectHop => 'Direct';

  @override
  String get trafficHopsUnknown => 'Hops unknown';

  @override
  String get trafficUnnamedRelay => 'an unnamed relay';

  @override
  String trafficHeardFrom(String name) {
    return 'Heard from $name';
  }

  @override
  String trafficHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops',
      one: '1 hop',
    );
    return '$_temp0';
  }

  @override
  String trafficNotOnMapCount(int count) {
    return '$count not on map';
  }

  @override
  String trafficAge(int seconds) {
    return '${seconds}s';
  }

  @override
  String trafficNotOnMap(String names) {
    return 'Not on map: $names';
  }

  @override
  String trafficUnnamed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relays without a name',
      one: '1 relay without a name',
    );
    return '$_temp0';
  }

  @override
  String get setStaleAfter => 'Mark nodes stale after';

  @override
  String get setStaleAfterHelp =>
      'Nodes not heard for this long show as stale on Nodes and Map. They stay in the list.';

  @override
  String get staleOff => 'Off';

  @override
  String get stale1h => '1 hour';

  @override
  String get stale6h => '6 hours';

  @override
  String get stale24h => '24 hours';

  @override
  String get stale3d => '3 days';

  @override
  String get stale7d => '7 days';

  @override
  String nodesStale(String age) {
    return 'stale · $age';
  }

  @override
  String get mapShowRangeRings => 'Show range rings';

  @override
  String get mapHideRangeRings => 'Hide range rings';

  @override
  String get mapRangeRingsNoPosition =>
      'Range rings need your radio\'s position, and it has none yet.';

  @override
  String get nodesHeardUnknown => 'Last heard: unknown';

  @override
  String mapStackMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count more nodes here',
      one: 'and 1 more node here',
    );
    return '$_temp0';
  }

  @override
  String mapStackTitle(int count) {
    return '$count nodes at this spot';
  }

  @override
  String get setImportNodes => 'Import nodes from Meshtastic';

  @override
  String get setImportNodesSub =>
      'Add nodes from a node database file saved in the Meshtastic app';

  @override
  String get ndbTitle => 'Import nodes';

  @override
  String get ndbIntro =>
      'Adds the nodes from a Meshtastic app node database to the nodes this phone remembers: names, hardware, when they were last heard, positions and favorites.';

  @override
  String get ndbHowTo =>
      'In the Meshtastic app, export the node database. It saves a file named like Meshtastic_nodedb_….json, usually in Downloads.';

  @override
  String get ndbChoose => 'Choose file';

  @override
  String get ndbFileSummary => 'In this file';

  @override
  String ndbFileFrom(String name) {
    return 'Saved from $name';
  }

  @override
  String ndbHeardByRadio(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes heard by radio',
      one: '$count node heard by radio',
    );
    return '$_temp0';
  }

  @override
  String ndbFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorites',
      one: '$count favorite',
    );
    return '$_temp0';
  }

  @override
  String ndbInternet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes heard only over the internet (MQTT)',
      one: '$count node heard only over the internet (MQTT)',
    );
    return '$_temp0';
  }

  @override
  String get ndbIncludeInternet => 'Also add internet (MQTT) nodes';

  @override
  String ndbIncludeInternetSub(int limit) {
    return 'The newest $limit only. These are usually far away and not reachable by your radio.';
  }

  @override
  String ndbAddsTo(String radio) {
    return 'Adds them to the nodes remembered for $radio.';
  }

  @override
  String get ndbNothingSent =>
      'Nothing is sent to the radio. Nodes you already know keep their history, and a security key is only added for nodes with none remembered yet.';

  @override
  String ndbImport(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count nodes',
      one: 'Import $count node',
    );
    return '$_temp0';
  }

  @override
  String ndbDone(int added, int updated, int keys, String radio) {
    return 'Done for $radio: $added new, $updated already known. $keys security keys added.';
  }

  @override
  String get ndbEmpty => 'This file has no nodes to add.';

  @override
  String get ndbNotNodeDb => 'That isn\'t a Meshtastic node database file.';

  @override
  String get ndbNewerVersion =>
      'This file comes from a newer Meshtastic app. Update NOTORYX Connect to read it.';

  @override
  String get ndbTooLarge => 'That file is too large to be a node database.';

  @override
  String get ndbNotSaved =>
      'The nodes could not be saved on this phone. Nothing was changed.';

  @override
  String ndbFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get rsDiscardBody => 'Your changes haven\'t been saved to the radio.';

  @override
  String get rsKeepEditing => 'Keep editing';

  @override
  String get searchTooltip => 'Search';

  @override
  String get searchHint => 'Search nodes, messages, places…';

  @override
  String get searchStart =>
      'Search everything on this phone: nodes, messages, channels, places, settings and tools. Nothing is sent.';

  @override
  String searchNone(String query) {
    return 'Nothing matches “$query”.';
  }

  @override
  String get searchClear => 'Clear search';

  @override
  String get searchNodes => 'Nodes';

  @override
  String get searchMessages => 'Messages';

  @override
  String get searchChannels => 'Channels';

  @override
  String get searchPlaces => 'Places';

  @override
  String get searchFeatures => 'Settings and tools';

  @override
  String get searchRemembered => 'Remembered';

  @override
  String get sarneg_title => 'SARNEG code word';

  @override
  String get sarneg_toolSubtitle =>
      'Send grids and frequencies as code letters';

  @override
  String get sarneg_intro =>
      'Agree a 10-letter word with no repeated letter. Its first letter stands for 0, the next for 1, and so on, so the numbers in a message go out as letters.';

  @override
  String get sarneg_notEncryption =>
      'SARNEG hides numbers (grids, frequencies, times) from a casual listener. It is not encryption: someone who hears a few messages can work out the word. Keep using private channels for anything that matters.';

  @override
  String get sarneg_noWord => 'No code word on this phone yet.';

  @override
  String get sarneg_typeWord => 'Type a word';

  @override
  String get sarneg_scanOrPaste => 'Scan or paste';

  @override
  String get sarneg_change => 'Change';

  @override
  String get sarneg_share => 'Share';

  @override
  String get sarneg_forget => 'Forget';

  @override
  String get sarneg_forgetTitle => 'Forget the code words?';

  @override
  String get sarneg_forgetBody =>
      'Messages already received stay as they are, but this phone can no longer decode them.';

  @override
  String get sarneg_cancel => 'Cancel';

  @override
  String get sarneg_save => 'Save';

  @override
  String get sarneg_done => 'Done';

  @override
  String get sarneg_todayWord => 'Today\'s word';

  @override
  String get sarneg_todayWordDated => 'Today\'s word (dated)';

  @override
  String get sarneg_show => 'Show the word';

  @override
  String get sarneg_hide => 'Hide the word';

  @override
  String get sarneg_datedTitle => 'Words for given days';

  @override
  String get sarneg_datedHint =>
      'On these days the dated word replaces the main one. Old days are removed.';

  @override
  String get sarneg_addDay => 'Add a day';

  @override
  String sarneg_removeDay(String day) {
    return 'Remove $day';
  }

  @override
  String get sarneg_dayPickerHelp => 'Day for this word';

  @override
  String sarneg_wordForDay(String day) {
    return 'Word for $day';
  }

  @override
  String sarneg_maxDated(int count) {
    return 'At most $count dated words';
  }

  @override
  String get sarneg_setTitle => 'Set the code word';

  @override
  String get sarneg_changeTitle => 'Change the code word';

  @override
  String get sarneg_problemLength => 'Use exactly 10 letters';

  @override
  String get sarneg_problemLetters => 'Use only the letters A to Z';

  @override
  String get sarneg_problemRepeats => 'No letter may appear twice';

  @override
  String get sarneg_tryTitle => 'Encode or decode by hand';

  @override
  String get sarneg_numbersToEncode => 'Numbers to encode';

  @override
  String get sarneg_lettersToDecode => 'Letters to decode';

  @override
  String get sarneg_copy => 'Copy';

  @override
  String get sarneg_copied => 'Copied';

  @override
  String get sarneg_shareTitle => 'Share the code word';

  @override
  String get sarneg_shareBody =>
      'Show this to your team in person. Anyone who scans it can read your SARNEG messages.';

  @override
  String get sarneg_copyText => 'Copy as text';

  @override
  String get sarneg_copiedPrivate => 'Copied. Paste it only somewhere private.';

  @override
  String get sarneg_importTitle => 'Get a code word';

  @override
  String get sarneg_scanQr => 'Scan QR code';

  @override
  String get sarneg_pasteLabel => 'Or paste the text';

  @override
  String get sarneg_useWord => 'Use this word';

  @override
  String get sarneg_saved => 'Code word saved';

  @override
  String get sarneg_badShare => 'Not a valid SARNEG code word';

  @override
  String get sarneg_cameraOff => 'Camera unavailable. Paste the text below.';

  @override
  String get sarneg_composeTitle => 'Send numbers in SARNEG';

  @override
  String get sarneg_composeHint =>
      'Digits go out as code letters. Other words are sent as they are.';

  @override
  String get sarneg_numbersToSend => 'Numbers to send';

  @override
  String get sarneg_addPosition => 'Add my position';

  @override
  String get sarneg_goesOutAs => 'Goes out as';

  @override
  String get sarneg_putInMessage => 'Put in message';

  @override
  String get sarneg_needWord =>
      'Set your team\'s code word first. Everyone who should read the numbers needs the same word.';

  @override
  String get sarneg_locationOff => 'Location is off for this app';

  @override
  String get sarneg_noFix => 'No position fix yet. Try again in the open.';

  @override
  String get sarneg_composeTooltip => 'Send numbers in SARNEG';

  @override
  String get sarneg_tapToDecode => 'SARNEG · tap to decode';

  @override
  String get sarneg_noWordSet => 'SARNEG · no code word set';

  @override
  String sarneg_decoded(String text) {
    return 'Decoded: $text';
  }

  @override
  String get sarneg_decodeA11y => 'Decode SARNEG numbers';

  @override
  String get tabMore => 'More';

  @override
  String get bgTitle => 'Background';

  @override
  String get bgKindTheme => 'Theme glow';

  @override
  String get bgKindSolid => 'Color';

  @override
  String get bgKindLinear => 'Gradient';

  @override
  String get bgKindMesh => 'Mesh blend';

  @override
  String get bgKindPhoto => 'Photo';

  @override
  String get bgColor1 => 'First color';

  @override
  String get bgColor2 => 'Second color';

  @override
  String bgColorN(int index) {
    return 'Color $index';
  }

  @override
  String get bgDim => 'Dim';

  @override
  String get bgBlur => 'Blur';

  @override
  String get bgChoosePhoto => 'Choose photo';

  @override
  String get bgReset => 'Back to the theme\'s background';

  @override
  String get bgHint =>
      'Cards sit on frosted glass over this. Turn up Dim if text is hard to read.';

  @override
  String get bgPreviewTitle => 'Preview';

  @override
  String get bgPreviewBody => 'Text on a glass card looks like this.';

  @override
  String get bgPhotoNotBackedUp =>
      'The photo stays on this phone and isn\'t included in backups.';

  @override
  String get bgPhotoFailed => 'Couldn\'t use that photo. Try a different one.';

  @override
  String get nlMenu => 'Photo or color';

  @override
  String nlTitle(String name) {
    return 'Look for $name';
  }

  @override
  String get nlHint => 'Only on this phone. It\'s never sent over the mesh.';

  @override
  String get nlChoosePhoto => 'Choose photo';

  @override
  String get nlRemovePhoto => 'Remove photo';

  @override
  String get nlClear => 'Use the default look';

  @override
  String nlColorN(int index) {
    return 'Color $index';
  }

  @override
  String get nlPhotoFailed => 'Couldn\'t use that photo. Try a different one.';

  @override
  String get snsTitle => 'Sensors';

  @override
  String get snsNone => 'No sensor readings from your radio.';

  @override
  String get chatJumpLatest => 'Jump to the latest message';

  @override
  String get pvSent9 =>
      'Requests for web pages linked in chats, only if you turn on Link previews; the linked site sees your IP address';

  @override
  String get tlgTitle => 'Track log';

  @override
  String get tlgToolSub =>
      'Record where you go, export it as GPX, or get a warning when you stray from it';

  @override
  String get tlgSources =>
      'Points come from your radio\'s GPS while it\'s connected, and from this phone\'s location while the app is open. Tracks stay on this phone.';

  @override
  String get tlgStart => 'Start recording';

  @override
  String get tlgStop => 'Stop recording';

  @override
  String get tlgRecording => 'Recording';

  @override
  String tlgStats(int points, String distance, String time) {
    return '$points points • $distance • $time';
  }

  @override
  String get tlgSaved => 'Saved tracks';

  @override
  String get tlgEmpty =>
      'No tracks yet. Start a recording before you head out.';

  @override
  String get tlgShowMap => 'Show on the map';

  @override
  String get tlgOnMap => 'Added to the map as a layer.';

  @override
  String get tlgMapFailed => 'Couldn\'t add this track to the map.';

  @override
  String get tlgExport => 'Export GPX';

  @override
  String tlgWatchAt(String distance) {
    return 'Warn me if I stray more than $distance';
  }

  @override
  String get tlgUnwatch => 'Stop the stray warning';

  @override
  String tlgWatching(String name, String distance) {
    return 'Watching $name: warns past $distance';
  }

  @override
  String get tlgWaitingFix => 'Waiting for a position.';

  @override
  String tlgOffNow(String distance) {
    return 'You are $distance from it now.';
  }

  @override
  String get tlgDelete => 'Delete';

  @override
  String get tlgDeleteQ => 'Delete this track?';

  @override
  String tlgDefaultName(String date) {
    return 'Track $date';
  }

  @override
  String tlgPhoneLocationOff(String reason) {
    return 'Phone location is off ($reason). The radio\'s GPS can still record.';
  }

  @override
  String get tlgOffTitle => 'Off your route';

  @override
  String tlgOffBody(String distance, String name) {
    return 'You are $distance from $name.';
  }

  @override
  String get gdTitle => 'Field guide';

  @override
  String get gdToolSub =>
      'Mesh basics, batteries in the cold, solar and antennas';

  @override
  String get gdSecMesh => 'Getting on the mesh';

  @override
  String get gdMesh1 =>
      'Your phone talks to your radio over Bluetooth, USB or Wi-Fi; the radio talks to the mesh over LoRa. Messages still work with no phone signal.';

  @override
  String get gdMesh2 =>
      'Every radio that hears a message can pass it on. Each pass is a hop, and the hop limit (3 by default) sets how far a message spreads.';

  @override
  String get gdMesh3 =>
      'Leave your role as Client unless your radio sits somewhere high and is always on. Too many routers make the mesh worse, not better.';

  @override
  String get gdMesh4 =>
      'Keep messages short and avoid flooding busy channels: every message uses shared airtime.';

  @override
  String get gdSecCold => 'Batteries in the cold';

  @override
  String get gdCold1 =>
      'Don’t charge lithium batteries below freezing (0 °C / 32 °F): it damages them permanently.';

  @override
  String get gdCold2 =>
      'Carry the radio inside your jacket. Cold cuts capacity, but it comes back once the battery warms up.';

  @override
  String get gdCold3 =>
      'For fixed sites in cold climates, LiFePO4 copes better than lithium-ion; a heated or insulated box helps either.';

  @override
  String get gdSecSolar => 'Solar for fixed nodes';

  @override
  String get gdSolar1 =>
      'A node uses little power, but size the panel and battery for your darkest winter week, not a summer day.';

  @override
  String get gdSolar2 =>
      'Face the panel toward the equator and tilt it steeply in winter; keep snow and shade off it.';

  @override
  String get gdSecAntenna => 'Antennas and placement';

  @override
  String get gdAnt1 =>
      'Height beats power: a radio a few meters up reaches far more than one on a desk.';

  @override
  String get gdAnt2 =>
      'Keep the antenna vertical and clear of metal, and use one made for your band (for example 915 MHz in the US, 868 MHz in Europe). Never transmit without one.';

  @override
  String get gdSecMore => 'Learn more';

  @override
  String get gdMore => 'Meshtastic documentation: meshtastic.org/docs';

  @override
  String get tgSection => 'Something else wrong?';

  @override
  String get tgNoDelivery => 'Messages aren’t delivered';

  @override
  String get tgHearNobody => 'I don’t hear anyone';

  @override
  String get tgStartHere => 'Start here';

  @override
  String get tgOk => 'OK';

  @override
  String get tgProblem => 'Problem';

  @override
  String get tgUnchecked => 'Can’t check';

  @override
  String get tgAllOk =>
      'Every check passed. If it still doesn’t work, the steps below are worth a look.';

  @override
  String get tgConnected => 'Your radio is connected';

  @override
  String get tgConnectedAdvice =>
      'Connect your radio first: Nodes → Scan for radios.';

  @override
  String get tgHeardRecently =>
      'The people you message were heard in the last day';

  @override
  String get tgHeardRecentlyAdvice =>
      'Someone not heard in a while may be out of range or switched off. A direct message can’t be acknowledged until they’re back.';

  @override
  String get tgNeighbours => 'Your radio hears other nodes';

  @override
  String get tgNeighboursAdvice =>
      'Nothing heard in the last hour means your radio can’t reach the mesh from here. Raise the antenna, go higher, or move closer to other nodes.';

  @override
  String get tgBusy => 'The channel isn’t too busy';

  @override
  String get tgBusyAdvice =>
      'Above 40% channel use, messages collide and get lost. Send less, and check nobody nearby is flooding the mesh.';

  @override
  String get tgSameChannel => 'You share a channel with the people you message';

  @override
  String get tgSameChannelAdvice =>
      'Channel messages only reach radios with the same channel name and key. Share the channel’s QR code to be sure.';

  @override
  String get tgHops => 'Your hop limit reaches them';

  @override
  String get tgHopsAdvice =>
      'Each relay uses one hop. If they’re far away, raise the hop limit in Radio settings → LoRa; more than 3 is rarely needed.';

  @override
  String get tgRegion => 'Your radio has a region set';

  @override
  String get tgRegionAdvice =>
      'A radio with no region set can’t transmit. Choose your country’s region in Radio settings → LoRa.';

  @override
  String get tgPreset => 'Your radio uses the same preset as the local mesh';

  @override
  String get tgPresetAdvice =>
      'Radios on a different modem preset or frequency slot hear no one. Long Fast is the default; ask your local mesh what they use.';

  @override
  String get tgAntenna => 'The antenna is fitted';

  @override
  String get tgAntennaAdvice =>
      'Make sure the antenna is screwed on firmly. Never transmit without one; it can damage the radio.';

  @override
  String get bwTitle => 'Battery watch';

  @override
  String get bwToolSub =>
      'Every node that reports its battery, the most worrying first';

  @override
  String get bwEmpty => 'No node has reported its battery yet.';

  @override
  String get bwPlugged => 'On external power';

  @override
  String get bwSteady => 'Steady';

  @override
  String get bwNoTrend => 'Not enough readings yet for a trend';

  @override
  String bwRising(String rate) {
    return 'Rising about $rate% a day';
  }

  @override
  String bwDropping(String rate) {
    return 'Dropping about $rate% a day';
  }

  @override
  String bwDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'about $days days left',
      one: 'about 1 day left',
    );
    return '$_temp0';
  }

  @override
  String get bwUnderDay => 'less than a day left';

  @override
  String get bwPluggedShort => 'Plugged in';

  @override
  String svcFavBack(String name) {
    return '$name is back';
  }

  @override
  String svcFavBackBody(String time) {
    return 'Heard again after $time of silence.';
  }

  @override
  String get setFavBack => 'Favorite is back';

  @override
  String setFavBackSub(String time) {
    return 'When a favorite is heard again after $time or more of silence';
  }

  @override
  String get setBackAfter => 'Back after at least';

  @override
  String get lnkPrevTitle => 'Link previews';

  @override
  String get lnkPrevSub =>
      'Show the title of web links in chats. This fetches the page from the internet, so the site sees your phone ask for it.';

  @override
  String get teamTitle => 'Team setup';

  @override
  String get teamToolSub =>
      'Channels, radio settings and trip contacts in one QR code';

  @override
  String get teamIntro =>
      'Everything a teammate needs in one scan: your channels and their keys, the radio settings, and your trip contacts, including you.';

  @override
  String get teamChannels => 'Channels';

  @override
  String teamContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trip contacts',
      one: '1 trip contact',
    );
    return '$_temp0';
  }

  @override
  String get teamHowTo =>
      'On the other phone: More → Settings → Channels → Join with QR code or link, then scan this code.';

  @override
  String get teamAddContacts => 'Add them as trip contacts';

  @override
  String teamAddContactsSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adds $count new contacts to your trip.',
      one: 'Adds 1 new contact to your trip.',
      zero: 'They are already your trip contacts.',
    );
    return '$_temp0';
  }

  @override
  String teamAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trip contacts added.',
      one: '1 trip contact added.',
    );
    return '$_temp0';
  }

  @override
  String get teamShareButton => 'Share team setup';

  @override
  String get maTitle => 'Mesh activity';

  @override
  String get maToolSub => 'Field stats, network changes and a live packet log';

  @override
  String get maTabStats => 'Stats';

  @override
  String get maTabChanges => 'Changes';

  @override
  String get maTabPackets => 'Packets';

  @override
  String get maRealOnly =>
      'Recorded from your radio while it’s connected. The demo radio isn’t recorded.';

  @override
  String get maLastHour => 'Last hour';

  @override
  String get maPackets => 'Packets heard';

  @override
  String get maSenders => 'Nodes heard';

  @override
  String get maDirect => 'Heard directly';

  @override
  String get maAvgHops => 'Average hops';

  @override
  String get maSnrRange => 'Signal (SNR)';

  @override
  String get maMqtt => 'Through the internet (MQTT)';

  @override
  String get maByKind => 'By type';

  @override
  String get maBusiest => 'Heard most';

  @override
  String get maNothing =>
      'Nothing heard yet. Connect your radio and leave this open for a while.';

  @override
  String get maNoChanges =>
      'No changes yet. Nodes appearing, going quiet, coming back or being renamed show here.';

  @override
  String maAppeared(String name) {
    return '$name appeared';
  }

  @override
  String maQuiet(String name) {
    return '$name went quiet';
  }

  @override
  String maBack(String name) {
    return '$name is back';
  }

  @override
  String maRenamed(String old, String name) {
    return '$old is now $name';
  }

  @override
  String get maClear => 'Clear changes';

  @override
  String get maEveryone => 'everyone';

  @override
  String maHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops',
      one: '1 hop',
      zero: 'direct',
    );
    return '$_temp0';
  }

  @override
  String get maViaMqtt => 'via MQTT';

  @override
  String maFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String get ahTitle => 'Antenna hunt';

  @override
  String get ahToolSub =>
      'Clicks speed up as the signal from one node gets stronger, for aiming an antenna or finding a spot';

  @override
  String get ahPick => 'Choose a node you hear directly';

  @override
  String get ahNoneDirect =>
      'No node heard directly yet. Antenna hunt needs a node your radio hears with no relay in between.';

  @override
  String get ahStart => 'Start';

  @override
  String get ahStop => 'Stop';

  @override
  String get ahSound => 'Clicks and vibration';

  @override
  String get ahPing => 'Ask it to reply every 30 s';

  @override
  String get ahPingSub =>
      'Sends a traceroute each time. It uses airtime, so leave it off on a busy mesh; without it, any packet the node sends still counts.';

  @override
  String ahWaiting(String name) {
    return 'Waiting for $name to transmit…';
  }

  @override
  String get ahYouHear => 'You hear it';

  @override
  String get ahTheyHear => 'It hears you';

  @override
  String get ahBest => 'Best so far';

  @override
  String ahAgo(int seconds) {
    return 'Last heard $seconds s ago';
  }

  @override
  String get ahLost => 'Not heard for a while: clicks stopped.';

  @override
  String get ahChange => 'Change node';

  @override
  String get srTitle => 'Relay SOS the mesh can’t carry';

  @override
  String get srSub =>
      'When a NOTORYX SOS on a channel reaches you with no hops left, or your radio is set not to rebroadcast, pass it on once from your radio. Uses airtime; off by default.';

  @override
  String srCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Relayed $count SOS so far.',
      one: 'Relayed 1 SOS so far.',
    );
    return '$_temp0';
  }

  @override
  String get srRelayedTitle => 'You passed on an SOS';

  @override
  String srRelayedBody(String name) {
    return 'Your radio relayed the SOS from $name on the same channel.';
  }

  @override
  String get trlTitle => 'Trail routing';

  @override
  String get trlToolSub =>
      'Plan walking routes with no signal, over trails you download beforehand';

  @override
  String get trlIntro =>
      'Download the trails around you while you have signal. Later, plan walking routes along them anywhere in that area, with no signal at all.';

  @override
  String get trlPlanSection => 'Plan a route from where you are';

  @override
  String get trlTo => 'To: a peak, hut, trailhead or saved waypoint';

  @override
  String get trlNoAreas => 'Download an area first, below.';

  @override
  String get trlAreasSection => 'Downloaded areas';

  @override
  String get trlDownloadHint =>
      'Trails and named places come from OpenStreetMap. Downloading sends the area’s bounds to the Overpass service, which sees your IP address.';

  @override
  String trlWithin(String distance) {
    return 'Within $distance';
  }

  @override
  String get trlDownload => 'Download trails around me';

  @override
  String get trlSaved => 'Area saved. It works with no signal now.';

  @override
  String trlAreaName(String date) {
    return 'Trails near me, $date';
  }

  @override
  String get trlNoPosition =>
      'No position yet. Connect a radio with GPS, or allow this phone’s location.';

  @override
  String get trlTooLarge => 'That area is too large to download at once.';

  @override
  String get trlFull => 'Not enough room: delete an area first.';

  @override
  String get trlNoTrails => 'No trails or named places found there.';

  @override
  String get trlFailed =>
      'Couldn’t download. Check the internet connection and try again.';

  @override
  String get trlNoArea =>
      'You and that place aren’t in the same downloaded area.';

  @override
  String get trlStartFar => 'You’re more than 500 m from any downloaded trail.';

  @override
  String get trlEndFar =>
      'That place is more than 500 m from any downloaded trail.';

  @override
  String get trlNotConnected =>
      'No trail connects you to that place in this area.';

  @override
  String get trlDamaged =>
      'This area’s trail data is damaged. Delete it and download it again.';

  @override
  String trlRouteTo(String name) {
    return 'Route to $name';
  }

  @override
  String trlRouteStats(String distance, String time) {
    return '$distance • about $time at an easy pace';
  }

  @override
  String get trlNoClimb =>
      'The time doesn’t include climbing; allow more in hills.';

  @override
  String get trlKindPeak => 'Peak';

  @override
  String get trlKindPass => 'Pass';

  @override
  String get trlKindSpring => 'Spring';

  @override
  String get trlKindHut => 'Hut';

  @override
  String get trlKindCampsite => 'Campsite';

  @override
  String get trlKindViewpoint => 'Viewpoint';

  @override
  String get trlKindShelter => 'Shelter';

  @override
  String get trlKindTrailhead => 'Trailhead';

  @override
  String get trlKindTown => 'Town';

  @override
  String get trlKindLocality => 'Place';

  @override
  String get trlKindWaypoint => 'Saved waypoint';

  @override
  String get pvSent10 =>
      'The bounds of an area to OpenStreetMap’s Overpass service, only when you download trails; it sees your IP address';

  @override
  String get homeFieldTools => 'Field tools';

  @override
  String get sarneg_wordHidden => 'Code word hidden';

  @override
  String get sarneg_randomWord => 'Random word';

  @override
  String get sarneg_wellKnownWord =>
      'This word is printed in public guides, so anyone can try it. A random word is safer.';

  @override
  String get sarneg_clipboardClears =>
      'The clipboard is cleared in 1 minute. Some keyboards keep their own clipboard history; clear it in the keyboard if you need to.';

  @override
  String get sarneg_autoClear => 'Clears after 1 minute without typing.';

  @override
  String get sarneg_optionsTitle => 'Options';

  @override
  String get sarneg_keepZone => 'Keep grid zone in clear';

  @override
  String get sarneg_keepZoneHint =>
      '17S 4823 goes out as 17s KSAC. The zone is rarely secret, and other SARNEG tools read it this way.';

  @override
  String get sarneg_noMarker => 'Send without the [SARNEG] marker';

  @override
  String get sarneg_noMarkerHint =>
      'Listeners can\'t tell that numbers are hidden. Your team must turn on Decode unmarked messages.';

  @override
  String get sarneg_readUnmarked => 'Decode unmarked messages';

  @override
  String get sarneg_readUnmarkedHint =>
      'A message without the marker gets a decode line when all its capital letters belong to the day\'s word.';

  @override
  String get sarneg_wipeAfter => 'Delete all words after a day';

  @override
  String get sarneg_wipeAfterOff =>
      'Off. Dated words are deleted once their day has passed.';

  @override
  String sarneg_wipeAfterSet(String day) {
    return 'Every word is deleted after $day.';
  }

  @override
  String get sarneg_remove => 'Remove';

  @override
  String get sarneg_sardotTitle => 'SARDOT reference point';

  @override
  String get sarneg_sardotHint =>
      'Send a bearing and distance from a secret point instead of a position. Agree the point in person: it is never sent.';

  @override
  String get sarneg_sardotSet => 'Reference point set';

  @override
  String get sarneg_sardotNone => 'No reference point';

  @override
  String get sarneg_useMyPosition => 'Use my position';

  @override
  String get sarneg_typePoint => 'Type a point';

  @override
  String get sarneg_pointLabel => 'Latitude, longitude';

  @override
  String get sarneg_pointInvalid =>
      'Type latitude, longitude, for example 41.33, -73.09';

  @override
  String get sarneg_addSardot => 'Add SARDOT from my position';

  @override
  String get sarneg_showOnMap => 'Show on map';

  @override
  String get sarneg_mapTitle => 'Decoded position';

  @override
  String get sarneg_authTitle => 'Number and letter of the day';

  @override
  String get sarneg_authHint =>
      'Challenge and reply: they say a number, you answer the number that adds up to the number of the day. Kept on this phone only.';

  @override
  String get sarneg_numberOfDay => 'Number of the day (0 to 99)';

  @override
  String get sarneg_letterOfDay => 'Letter of the day';

  @override
  String get sarneg_notSet => 'Not set';

  @override
  String get sarneg_numberInvalid => 'Use a number from 0 to 99';

  @override
  String get sarneg_letterInvalid => 'Use one letter, A to Z';

  @override
  String get sarneg_challenge => 'Number they said';

  @override
  String sarneg_reply(int number) {
    return 'Reply: $number';
  }

  @override
  String get sarneg_noReply =>
      'No valid reply: that number is bigger than the number of the day.';

  @override
  String get sarneg_maybeUnmarked => 'Maybe SARNEG · tap to decode';

  @override
  String get sarneg_guideTitle => 'SARNEG or real encryption?';

  @override
  String get sarneg_guideBody =>
      'SARNEG swaps digits for letters with one shared word. Anyone who hears a few messages can work the word out, so it only keeps numbers from a casual listener. It is not encryption.\n\nFor real secrecy, use a private channel with its own key. The radio encrypts everything on it, and only people with the key can read it.\n\nSARNEG still helps on top of that: on shared or public channels, through relays and bridges, in logs and screenshots, and against someone who has the channel key but not the code word.';

  @override
  String get frHopDirect => 'direct';

  @override
  String get frHopRelayed => 'relayed';

  @override
  String get frHopUnknown => 'hops unknown';

  @override
  String frDriveReading(String node, String hops, String snr, String rssi) {
    return 'Node $node • $hops • SNR $snr • RSSI $rssi';
  }

  @override
  String get drvTitle => 'Drive';

  @override
  String get drvToolSub => 'Map where the mesh reaches as you drive';

  @override
  String get drvOpen => 'Open drive screen';

  @override
  String get drvName => 'Drive name (optional)';

  @override
  String get drvStart => 'Start drive';

  @override
  String get drvStop => 'Stop drive';

  @override
  String get drvPausedTitle => 'Drive paused';

  @override
  String get drvPausedRadio =>
      'The radio disconnected. The drive carries on by itself when it reconnects.';

  @override
  String get drvPausedLocation =>
      'Location stopped. Open the drive screen to carry on.';

  @override
  String drvPausedName(String name) {
    return 'Paused: $name';
  }

  @override
  String get drvPausedBanner =>
      'Nothing is saved until the radio is back. The drive carries on by itself when this radio reconnects, or finish it now.';

  @override
  String get drvResume => 'Resume drive';

  @override
  String get drvFinish => 'Finish drive';

  @override
  String get drvRecording => 'Recording';

  @override
  String get drvScreenOff =>
      'GPS keeps running with the screen off until you stop the drive.';

  @override
  String get drvNotConnected => 'Connect to a radio to start a drive.';

  @override
  String drvShowing(String name) {
    return 'On the map: $name';
  }

  @override
  String get drvMapEmpty => 'No coverage readings on this drive yet.';

  @override
  String drvBands(int strong, int fair, int weak) {
    return 'Squares: $strong strong, $fair fair, $weak weak';
  }

  @override
  String get drvSquareSize => 'Square size';

  @override
  String get drvShowRelayed => 'Show relayed readings';

  @override
  String get drvShowRelayedSub =>
      'A relayed packet only proves the signal reached the node that passed it on.';

  @override
  String get drvFollow => 'Follow me';

  @override
  String drvStats(String distance, String duration, int readings) {
    return '$distance • $duration • $readings readings';
  }

  @override
  String drvNodes(int nodes, int direct, int fresh) {
    return 'Nodes heard: $nodes • direct: $direct • new: $fresh';
  }

  @override
  String drvSquares(int squares, String snr) {
    return '300 m squares with direct coverage: $squares • best SNR: $snr';
  }

  @override
  String get drvAlert => 'New node alert';

  @override
  String get drvAlertOff => 'Off';

  @override
  String get drvAlertTrip => 'First time on this drive';

  @override
  String get drvAlertEver => 'First time on any drive';

  @override
  String drvNewNode(String node) {
    return 'Heard on this drive for the first time: $node';
  }

  @override
  String drvNewNodeEver(String node) {
    return 'Never heard on a drive before: $node';
  }

  @override
  String get drvSettingsUnknown => 'Radio settings not recorded';

  @override
  String drvSlot(int slot) {
    return 'slot $slot';
  }

  @override
  String get drvSettingsAll => 'All settings';

  @override
  String get drvSettingsFilter => 'Show drives recorded on';

  @override
  String get drvDrivingView => 'Driving view';

  @override
  String get drvDrivingNone => 'No drive is running.';

  @override
  String get drvDrivingAwake => 'The screen stays on while this view is open.';

  @override
  String get drvStatTime => 'Time';

  @override
  String get drvStatDistance => 'Distance';

  @override
  String get drvStatReadings => 'Readings';

  @override
  String get drvStatNodes => 'Nodes heard';

  @override
  String get drvStatNew => 'New nodes';

  @override
  String get drvStatBestSnr => 'Best SNR';

  @override
  String get drvOpacity => 'Square opacity';

  @override
  String get drvRecenter => 'Center';

  @override
  String get drvSpotTitle => 'Test signal here';

  @override
  String get drvSpotSub =>
      'Sends one small packet that can\'t be relayed to a node you pick and waits up to 30 s for its answer. A direct answer proves both radios reach each other from where you are. Works with or without a drive.';

  @override
  String get drvSpotNotConnected => 'Connect to a radio to test the signal.';

  @override
  String get drvSpotNone => 'No node heard directly in the last 2 hours.';

  @override
  String drvSpotTwoWay(String node) {
    return '$node answered directly: two-way here.';
  }

  @override
  String drvSpotRelayed(String node) {
    return '$node answered through another node.';
  }

  @override
  String drvSpotNoAnswer(String node) {
    return 'No answer from $node.';
  }

  @override
  String get drvAutoStart => 'Start a drive when the radio connects';

  @override
  String get drvAutoStartSub =>
      'Off by default. Needs location access. A drive already open carries on instead.';

  @override
  String get drvSaved => 'Saved drives';

  @override
  String get drvEmpty => 'No saved drives yet.';

  @override
  String get drvShowOnMap => 'Show on map';

  @override
  String get drvRename => 'Rename';

  @override
  String get drvSave => 'Save';

  @override
  String get drvDelete => 'Delete';

  @override
  String drvDeleteQ(String name) {
    return 'Delete $name?';
  }

  @override
  String get drvDeleteBody =>
      'Its readings and trail are removed from this phone. This can\'t be undone.';

  @override
  String get drvDeleted => 'Drive deleted.';

  @override
  String get drvGuide => 'How drives work';

  @override
  String get drvGuideDirectTitle => 'Direct and relayed';

  @override
  String get drvGuideDirect =>
      'A direct packet came straight from the node that sent it, so it proves your radio and that node reach each other from here. A relayed packet was passed on by another node and only proves you reach that relayer. The map counts direct readings, plus older readings saved before hop counts were kept. Packets that came over the internet are never counted.';

  @override
  String get drvGuideListenTitle => 'Listening only';

  @override
  String get drvGuideListen =>
      'A drive only listens: your radio sends nothing extra, so it adds no traffic to the mesh. Nodes show up when they send something on their own.';

  @override
  String get drvGuideAntennaTitle => 'Antenna';

  @override
  String get drvGuideAntenna =>
      'Put the radio as high as you can with the antenna upright, ideally outside the car or against a window. A radio on the floor or in a pocket hears much less, and the map will show it.';

  @override
  String get drvGuidePrivacyTitle => 'Privacy';

  @override
  String get drvGuidePrivacy =>
      'Drives stay on this phone. Positions are always your phone\'s, never another node\'s. Nothing is uploaded; sharing a drive file is up to you.';

  @override
  String get drvExport => 'Export this drive';

  @override
  String get drvTrim => 'Leave out the first and last 500 m';

  @override
  String get drvTrimSub =>
      'Keeps the file from showing where you started and stopped, like home or work.';

  @override
  String get drvDriveFile => 'Drive file';

  @override
  String get drvExportEmpty =>
      'Nothing left to export. Turn off the 500 m trim for a short drive.';

  @override
  String get drvImport => 'Import';

  @override
  String drvImportedName(String name) {
    return '$name (imported)';
  }

  @override
  String drvImported(int count) {
    return 'Drive imported with $count readings.';
  }

  @override
  String drvImportBad(String reason) {
    return 'That file can\'t be imported: $reason';
  }

  @override
  String get drvImportUnreadable => 'The file could not be read.';

  @override
  String get drvCheck => 'Two-way check (sends)';

  @override
  String get drvCheckSub =>
      'Off by default. Every 30 s and 25 m at most, sends one small packet that can\'t be relayed to a node you pick and waits for its answer. A direct answer proves both radios reach each other here. Skips places with a direct reading in the last 7 days and pauses when the channel is busy. Never broadcasts.';

  @override
  String get drvCheckNoCandidates =>
      'No node heard directly on this drive yet.';

  @override
  String get drvCheckTarget => 'Node to check (heard directly)';

  @override
  String get drvCheckPickTarget => 'Pick a node to start checking.';

  @override
  String get drvCheckWaiting => 'Waiting for an answer…';

  @override
  String drvCheckBusy(int percent) {
    return 'Paused: the channel is over $percent% busy.';
  }

  @override
  String get drvCheckReady => 'Checks are sent as you move.';

  @override
  String drvCheckResults(int twoWay, int relayed, int none) {
    return 'Answered directly: $twoWay • answered via another node: $relayed • no answer: $none';
  }

  @override
  String get deliveryWhyNoKey =>
      'Your radio doesn\'t have their key yet. Open their node, request node info, then send again.';

  @override
  String get deliveryWhyTheyLackYourKey =>
      'Their radio doesn\'t have your key yet. Ask them to request your node info, then send again.';

  @override
  String get deliveryWhyKeyMismatch =>
      'Their radio couldn\'t decrypt it, so one of you may have a new key. Request node info on both radios.';

  @override
  String get deliveryWhyNoRoute =>
      'Your radio has no way to reach them right now. Try again from higher ground or when they\'re active.';

  @override
  String get deliveryWhyNoReply =>
      'No reply after several tries. They may be out of range or switched off. Try again later.';

  @override
  String get deliveryWhyTooLong =>
      'Too long for one radio packet. Shorten it and send again.';

  @override
  String get deliveryWhyAirtimeLimit =>
      'Your radio reached its legal airtime limit. Wait a few minutes, then send again.';

  @override
  String get deliveryWhyNoChannel =>
      'One of the radios doesn\'t have this channel. Check you share the same channel.';

  @override
  String get deliveryWhyRateLimited =>
      'Sent too quickly. Wait a moment, then send again.';

  @override
  String get deliveryWhyRejected => 'Their radio refused the message.';

  @override
  String get deliveryWhyRadioError =>
      'Your radio couldn\'t transmit it. Check the radio, then send again.';

  @override
  String deliveryWhyUnknown(int code) {
    return 'The radio reported error $code.';
  }

  @override
  String get ndPointTo => 'Point me to it';

  @override
  String get ndCheckTerrain => 'Check terrain';

  @override
  String get ndNoPositionTools =>
      'No position shared yet, so Point me to it and Check terrain are off.';

  @override
  String get ndPositionApprox => 'Position shared';

  @override
  String ndPositionApproxValue(String distance) {
    return 'Approximate, within about $distance';
  }

  @override
  String lpApproximate(String name, String distance) {
    return '$name shares only an approximate position (within about $distance), so this check is a rough guide.';
  }

  @override
  String get ncTitle => 'Point me to it';

  @override
  String get ncPoints => 'N,NE,E,SE,S,SW,W,NW';

  @override
  String get ncOnTarget => 'Straight ahead';

  @override
  String ncTurnLeft(int degrees) {
    return 'Turn left $degrees°';
  }

  @override
  String ncTurnRight(int degrees) {
    return 'Turn right $degrees°';
  }

  @override
  String ncBearing(int degrees, String point) {
    return 'Bearing $degrees° $point';
  }

  @override
  String ncNoTarget(String name) {
    return '$name hasn\'t shared a position yet.';
  }

  @override
  String get ncNoPosition =>
      'No position to point from. Use the phone\'s location, or wait for this radio to get a GPS fix.';

  @override
  String get ncNoCompass =>
      'This device has no compass, so north is at the top. Turn until you face the bearing shown.';

  @override
  String get ncCalibrate =>
      'The compass needs calibrating: move the phone in a figure of eight.';

  @override
  String get ncFromPhone => 'Measured from this phone\'s location.';

  @override
  String get ncFromRadio => 'Measured from this radio\'s position.';

  @override
  String get ncUsePhone => 'Use phone location';

  @override
  String get ncPrivacy =>
      'The phone\'s location and compass are used only on this phone while this page is open. Nothing is sent.';

  @override
  String ncApproximate(String name, String distance) {
    return '$name shares only an approximate position (within about $distance). Use the arrow as a general direction.';
  }

  @override
  String ncRadioApproximate(String distance) {
    return 'Your radio\'s position is only approximate (within about $distance), so the arrow may be off. Tap Use phone location for a better one.';
  }

  @override
  String get inboundTracesTitle => 'Traceroutes to this radio';

  @override
  String get inboundTracesEmpty =>
      'None yet. When another node traces a route to you, it shows here with the relays it came through.';

  @override
  String inboundTracesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count traceroutes',
      one: '1 traceroute',
    );
    return '$_temp0';
  }

  @override
  String get inboundTracesDirect => 'direct';

  @override
  String get regionSetupTitle => 'Set up this radio';

  @override
  String get regionSetupIntro =>
      'This radio has no region yet, so it can\'t transmit. Choose the region for where you are; it sets the legal frequencies and power. The radio restarts after saving.';

  @override
  String get regionSetupSuggested =>
      'Suggested for your phone\'s country. Check it\'s right for where you are.';

  @override
  String get regionSetupCheckLaw =>
      'Use the region where the radio is used; the wrong one can be illegal.';

  @override
  String get regionSetupSave => 'Save and restart radio';

  @override
  String regionSetupFailed(String error) {
    return 'Couldn\'t save: $error';
  }

  @override
  String get regionSetupDone => 'Region saved';

  @override
  String get regionSetupRestart =>
      'The radio is restarting and will reconnect on its own.';

  @override
  String get regionSetupFindMeshes => 'Find meshes near you';

  @override
  String get regionSetupBannerTitle => 'No region set';

  @override
  String get regionSetupBannerBody =>
      'This radio can\'t transmit until it has a region.';

  @override
  String get regionSetupBannerAction => 'Set up';

  @override
  String get homePosOffTitle => 'Position broadcast is off';

  @override
  String get homePosOffBody =>
      'Firmware 2.8 turns off position broadcasts by default. Enable them in Position settings if you want other nodes to see your location.';

  @override
  String get homePosOffAction => 'Settings';

  @override
  String get linkScanCode => 'Scan code';

  @override
  String get linkNotConnect => 'That code isn\'t a radio connect link.';

  @override
  String get linkSerialUnsupported =>
      'That link is for a USB cable. Plug the radio in and use USB instead.';

  @override
  String get linkConnectTitle => 'Connect to this radio?';

  @override
  String get linkDisconnectTitle => 'Disconnect the radio?';

  @override
  String get linkDisconnectBody =>
      'A link asked to disconnect the current radio.';

  @override
  String linkTargetBluetooth(String address) {
    return 'Bluetooth radio $address';
  }

  @override
  String linkTargetNetwork(String address) {
    return 'Network radio $address';
  }

  @override
  String linkPinBody(String pin) {
    return 'Its pairing PIN is $pin. It will be copied so you can paste it when the phone asks.';
  }

  @override
  String get linkPinCopied => 'PIN copied. Paste it into the pairing prompt.';

  @override
  String get linkConnect => 'Connect';

  @override
  String get linkDisconnect => 'Disconnect';

  @override
  String get localNameTitle => 'Name on this phone';

  @override
  String get localNameNone => 'Not set. Uses the node\'s own name.';

  @override
  String localNameOwn(String name) {
    return 'Its own name: $name';
  }

  @override
  String localNameHint(String name) {
    return 'Shown instead of \"$name\" everywhere in this app. Only on this phone; nothing is sent to the node.';
  }

  @override
  String get localNameClear => 'Use its own name';

  @override
  String get cpExactNeedsKey => 'private channels only';

  @override
  String get drvCovTitle => 'Share with the coverage map';

  @override
  String get drvCovSwitch => 'Coverage sharing';

  @override
  String get drvCovSwitchOff => 'Off. Nothing from your drives is sent.';

  @override
  String get drvCovSwitchOn =>
      'On. A drive is sent only when you press Upload.';

  @override
  String get drvCovConsentTitle => 'Turn on coverage sharing?';

  @override
  String get drvCovConsentSends =>
      'Sent when you upload a drive: areas about 1 km across where your radio heard a node directly, the quarter hour it happened, the signal strength, and that node\'s number.';

  @override
  String get drvCovConsentNever =>
      'Never sent: your route, exact positions, messages, or your radio\'s identity.';

  @override
  String drvCovConsentEnds(int count) {
    return 'The first and last $count areas of every drive are left out, so where you start and stop stays off the map.';
  }

  @override
  String get drvCovConsentPublic =>
      'The map is public. You can erase everything you uploaded at any time.';

  @override
  String get drvCovTurnOn => 'Turn on';

  @override
  String get drvCovNotNow => 'Not now';

  @override
  String drvCovReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count areas ready to send.',
      one: '1 area ready to send.',
    );
    return '$_temp0';
  }

  @override
  String get drvCovNothing =>
      'Nothing to send from this drive. It may be too short, too old, or nothing was heard directly.';

  @override
  String drvCovLeftOut(int ends, int relayed) {
    return 'Left out: $ends readings at the start and end, $relayed passed on by other nodes.';
  }

  @override
  String get drvCovUnavailable =>
      'Coverage areas can\'t be worked out on this device.';

  @override
  String get drvCovName => 'Mapper name (optional)';

  @override
  String get drvCovNameHelp =>
      'Shown to map members beside your uploads. Leave empty to stay unnamed.';

  @override
  String get drvCovUpload => 'Upload this drive';

  @override
  String drvCovUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uploaded. The map stored $count readings.',
      one: 'Uploaded. The map stored 1 reading.',
    );
    return '$_temp0';
  }

  @override
  String drvCovSent(String date) {
    return 'Last uploaded $date';
  }

  @override
  String get drvCovOffline =>
      'Couldn\'t reach the map. Check your internet connection and try again.';

  @override
  String get drvCovRefused =>
      'The map didn\'t accept the upload. Try again later.';

  @override
  String get drvCovCopyLink => 'Copy map address';

  @override
  String get drvCovLinkCopied => 'Map address copied';

  @override
  String get drvCovErase => 'Erase my uploads';

  @override
  String get drvCovEraseQ => 'Erase everything you uploaded?';

  @override
  String get drvCovEraseBody =>
      'This removes every reading this phone sent to the coverage map. It can\'t be undone.';

  @override
  String drvCovErased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erased $count readings from the map.',
      one: 'Erased 1 reading from the map.',
      zero: 'Nothing of yours was on the map.',
    );
    return '$_temp0';
  }

  @override
  String get drvCovEraseFailed =>
      'Couldn\'t erase. Check your internet connection and try again.';

  @override
  String get drvCovSwitchOnAuto => 'On. Every drive is sent when it ends.';

  @override
  String get drvCovAuto => 'Always upload when a drive ends';

  @override
  String get drvCovAutoSub =>
      'No question after each drive. The start and end are still left out.';

  @override
  String drvCovUploadAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Upload $count unsent drives',
      one: 'Upload 1 unsent drive',
    );
    return '$_temp0';
  }

  @override
  String drvCovAllUploaded(int drives, int count) {
    return 'Done. Drives uploaded: $drives. Readings stored: $count.';
  }

  @override
  String get drvCovAskTitle => 'Upload this drive to the coverage map?';

  @override
  String get drvCovAskBody => 'The start and end of the drive are left out.';

  @override
  String get drvCovAskUpload => 'Upload';

  @override
  String get pdCoverage => 'Coverage sharing';

  @override
  String get pdCoverageSub =>
      'When you upload a drive, areas about 1 km across where the mesh was heard go to the NOTORYX coverage map. Your route and exact positions are never sent. Switch it on the Drive screen.';
}
