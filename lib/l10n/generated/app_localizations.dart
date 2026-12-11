import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
  ];

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get tabNodes;

  /// No description provided for @tabChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get tabChats;

  /// No description provided for @tabMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tabMap;

  /// No description provided for @tabTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tabTools;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @connOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get connOffline;

  /// No description provided for @connScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get connScanning;

  /// No description provided for @connConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get connConnecting;

  /// No description provided for @connSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing'**
  String get connSyncing;

  /// No description provided for @connConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connConnected;

  /// No description provided for @connError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get connError;

  /// No description provided for @radioStatus.
  ///
  /// In en, this message translates to:
  /// **'Radio: {status}'**
  String radioStatus(String status);

  /// No description provided for @radioStatusTip.
  ///
  /// In en, this message translates to:
  /// **'Radio: {status}. Tap to manage.'**
  String radioStatusTip(String status);

  /// No description provided for @radioStatusHint.
  ///
  /// In en, this message translates to:
  /// **'manage the radio'**
  String get radioStatusHint;

  /// No description provided for @toolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolsTitle;

  /// No description provided for @toolsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Utilities for planning, testing and running a deployment.'**
  String get toolsSubtitle;

  /// No description provided for @toolsDoctor.
  ///
  /// In en, this message translates to:
  /// **'Connection doctor'**
  String get toolsDoctor;

  /// No description provided for @toolsDoctorSub.
  ///
  /// In en, this message translates to:
  /// **'Find out why a radio won\'t connect or keeps dropping'**
  String get toolsDoctorSub;

  /// No description provided for @tlTitle.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get tlTitle;

  /// No description provided for @tlToolSub.
  ///
  /// In en, this message translates to:
  /// **'Messages, new nodes, signal changes and waypoints in one feed'**
  String get tlToolSub;

  /// No description provided for @tlSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Kept on this phone for each radio. A signal change is a direct link moving by 6 dB or more.'**
  String get tlSubtitle;

  /// No description provided for @tlSearch.
  ///
  /// In en, this message translates to:
  /// **'Search the timeline'**
  String get tlSearch;

  /// No description provided for @tlClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get tlClearSearch;

  /// No description provided for @tlKindMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get tlKindMessages;

  /// No description provided for @tlKindNodes.
  ///
  /// In en, this message translates to:
  /// **'New nodes'**
  String get tlKindNodes;

  /// No description provided for @tlKindSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal changes'**
  String get tlKindSignal;

  /// No description provided for @tlKindWaypoints.
  ///
  /// In en, this message translates to:
  /// **'Waypoints'**
  String get tlKindWaypoints;

  /// No description provided for @tlShowing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} entry} other{{count} entries}}'**
  String tlShowing(int count);

  /// No description provided for @tlEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Connect a radio and the timeline fills in as the mesh is heard.'**
  String get tlEmpty;

  /// No description provided for @tlNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters.'**
  String get tlNoMatch;

  /// No description provided for @tlYouSent.
  ///
  /// In en, this message translates to:
  /// **'You sent a message'**
  String get tlYouSent;

  /// No description provided for @tlMessageFrom.
  ///
  /// In en, this message translates to:
  /// **'Message from {name}'**
  String tlMessageFrom(String name);

  /// No description provided for @tlNodeJoined.
  ///
  /// In en, this message translates to:
  /// **'New node: {name}'**
  String tlNodeJoined(String name);

  /// No description provided for @tlSignalUp.
  ///
  /// In en, this message translates to:
  /// **'Signal up: {name}, {from} → {to} dB'**
  String tlSignalUp(String name, String from, String to);

  /// No description provided for @tlSignalDown.
  ///
  /// In en, this message translates to:
  /// **'Signal down: {name}, {from} → {to} dB'**
  String tlSignalDown(String name, String from, String to);

  /// No description provided for @tlWaypoint.
  ///
  /// In en, this message translates to:
  /// **'Waypoint: {name}'**
  String tlWaypoint(String name);

  /// No description provided for @toolsBeforeYouGo.
  ///
  /// In en, this message translates to:
  /// **'Before you go'**
  String get toolsBeforeYouGo;

  /// No description provided for @toolsChecklist.
  ///
  /// In en, this message translates to:
  /// **'Deployment checklist'**
  String get toolsChecklist;

  /// No description provided for @toolsBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery runtime'**
  String get toolsBattery;

  /// No description provided for @toolsBatterySub.
  ///
  /// In en, this message translates to:
  /// **'Estimate hours from capacity and average draw'**
  String get toolsBatterySub;

  /// No description provided for @toolsCalculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get toolsCalculate;

  /// No description provided for @toolsMeshTools.
  ///
  /// In en, this message translates to:
  /// **'Mesh tools'**
  String get toolsMeshTools;

  /// No description provided for @toolsHealth.
  ///
  /// In en, this message translates to:
  /// **'Mesh health & airtime'**
  String get toolsHealth;

  /// No description provided for @toolsHealthSub.
  ///
  /// In en, this message translates to:
  /// **'How busy the channel is and how much your radio transmits'**
  String get toolsHealthSub;

  /// No description provided for @toolsLink.
  ///
  /// In en, this message translates to:
  /// **'Link planner'**
  String get toolsLink;

  /// No description provided for @toolsLinkSub.
  ///
  /// In en, this message translates to:
  /// **'Check line of sight between two nodes over the terrain'**
  String get toolsLinkSub;

  /// No description provided for @toolsRange.
  ///
  /// In en, this message translates to:
  /// **'Range test'**
  String get toolsRange;

  /// No description provided for @toolsRangeSub.
  ///
  /// In en, this message translates to:
  /// **'Log packets from a range test sender with signal and distance'**
  String get toolsRangeSub;

  /// No description provided for @toolsTraceroute.
  ///
  /// In en, this message translates to:
  /// **'Traceroute'**
  String get toolsTraceroute;

  /// No description provided for @toolsStore.
  ///
  /// In en, this message translates to:
  /// **'Store & forward'**
  String get toolsStore;

  /// No description provided for @toolsStoreSub.
  ///
  /// In en, this message translates to:
  /// **'Replay messages you missed from a router'**
  String get toolsStoreSub;

  /// No description provided for @toolsBeacons.
  ///
  /// In en, this message translates to:
  /// **'Mesh beacons'**
  String get toolsBeacons;

  /// No description provided for @toolsRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get toolsRecords;

  /// No description provided for @toolsIncident.
  ///
  /// In en, this message translates to:
  /// **'Incident log, templates & coverage'**
  String get toolsIncident;

  /// No description provided for @toolsIncidentSub.
  ///
  /// In en, this message translates to:
  /// **'Saved field records and exports'**
  String get toolsIncidentSub;

  /// No description provided for @toolsSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get toolsSignal;

  /// No description provided for @toolsTelemetry.
  ///
  /// In en, this message translates to:
  /// **'Live telemetry'**
  String get toolsTelemetry;

  /// No description provided for @toolsNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing received yet. Metrics appear when nodes send them.'**
  String get toolsNothingYet;

  /// No description provided for @toolsGuide.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth signal guide'**
  String get toolsGuide;

  /// No description provided for @toolsGuideSub.
  ///
  /// In en, this message translates to:
  /// **'What the signal numbers (RSSI) mean'**
  String get toolsGuideSub;

  /// No description provided for @toolsScan.
  ///
  /// In en, this message translates to:
  /// **'Scan for radios'**
  String get toolsScan;

  /// No description provided for @toolsCheck0.
  ///
  /// In en, this message translates to:
  /// **'Radio charged'**
  String get toolsCheck0;

  /// No description provided for @toolsCheck1.
  ///
  /// In en, this message translates to:
  /// **'Antenna attached'**
  String get toolsCheck1;

  /// No description provided for @toolsCheck2.
  ///
  /// In en, this message translates to:
  /// **'Region configured'**
  String get toolsCheck2;

  /// No description provided for @toolsCheck3.
  ///
  /// In en, this message translates to:
  /// **'Primary channel verified'**
  String get toolsCheck3;

  /// No description provided for @toolsCheck4.
  ///
  /// In en, this message translates to:
  /// **'GPS / position policy checked'**
  String get toolsCheck4;

  /// No description provided for @toolsReady.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} ready'**
  String toolsReady(int done, int total);

  /// No description provided for @toolsBatteryField.
  ///
  /// In en, this message translates to:
  /// **'Battery (mAh)'**
  String get toolsBatteryField;

  /// No description provided for @toolsDrawField.
  ///
  /// In en, this message translates to:
  /// **'Average draw (mA)'**
  String get toolsDrawField;

  /// No description provided for @toolsAboutHours.
  ///
  /// In en, this message translates to:
  /// **'About {hours} hours'**
  String toolsAboutHours(String hours);

  /// No description provided for @toolsTraceReady.
  ///
  /// In en, this message translates to:
  /// **'Show the relay path to a node and back'**
  String get toolsTraceReady;

  /// No description provided for @toolsTraceOff.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to trace routes'**
  String get toolsTraceOff;

  /// No description provided for @tcOpen.
  ///
  /// In en, this message translates to:
  /// **'Trace card'**
  String get tcOpen;

  /// No description provided for @tcTitle.
  ///
  /// In en, this message translates to:
  /// **'Trace card'**
  String get tcTitle;

  /// No description provided for @tcFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String tcFrom(String name);

  /// No description provided for @tcTo.
  ///
  /// In en, this message translates to:
  /// **'To {name}'**
  String tcTo(String name);

  /// No description provided for @tcSentAt.
  ///
  /// In en, this message translates to:
  /// **'Sent {time}'**
  String tcSentAt(String time);

  /// No description provided for @tcRoundTrip.
  ///
  /// In en, this message translates to:
  /// **'Round trip {seconds} s'**
  String tcRoundTrip(String seconds);

  /// No description provided for @tcRelays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Direct, no relays} one{{count} relay} other{{count} relays}}'**
  String tcRelays(int count);

  /// No description provided for @tcDistance.
  ///
  /// In en, this message translates to:
  /// **'About {distance} as drawn'**
  String tcDistance(String distance);

  /// No description provided for @tcWeakest.
  ///
  /// In en, this message translates to:
  /// **'Weakest link {snr}'**
  String tcWeakest(String snr);

  /// No description provided for @tcThere.
  ///
  /// In en, this message translates to:
  /// **'Route there'**
  String get tcThere;

  /// No description provided for @tcBack.
  ///
  /// In en, this message translates to:
  /// **'Route back'**
  String get tcBack;

  /// No description provided for @tcBackUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not reported by this firmware'**
  String get tcBackUnknown;

  /// No description provided for @tcStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get tcStart;

  /// No description provided for @tcSnrUnknown.
  ///
  /// In en, this message translates to:
  /// **'SNR unknown'**
  String get tcSnrUnknown;

  /// No description provided for @tcNoMap.
  ///
  /// In en, this message translates to:
  /// **'Not enough positions to draw the route. At least two nodes on it need a known position.'**
  String get tcNoMap;

  /// No description provided for @tcMapLabel.
  ///
  /// In en, this message translates to:
  /// **'Sketch of the round trip from {sender} through {stops}'**
  String tcMapLabel(String sender, String stops);

  /// No description provided for @tcUnplaced.
  ///
  /// In en, this message translates to:
  /// **'No position for {names}, so the line goes straight past.'**
  String tcUnplaced(String names);

  /// No description provided for @tcShareImage.
  ///
  /// In en, this message translates to:
  /// **'Share image'**
  String get tcShareImage;

  /// No description provided for @tcShareText.
  ///
  /// In en, this message translates to:
  /// **'Share text'**
  String get tcShareText;

  /// No description provided for @tcShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the share sheet.'**
  String get tcShareFailed;

  /// No description provided for @toolsBeaconsSub.
  ///
  /// In en, this message translates to:
  /// **'Hear mesh invitations nearby and send your own'**
  String get toolsBeaconsSub;

  /// No description provided for @toolsBeaconsHeard.
  ///
  /// In en, this message translates to:
  /// **'{count} heard • send your own'**
  String toolsBeaconsHeard(int count);

  /// No description provided for @toolsReporting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} node reporting device metrics} other{{count} nodes reporting device metrics}}'**
  String toolsReporting(int count);

  /// No description provided for @toolsTelemetryOff.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to receive telemetry'**
  String get toolsTelemetryOff;

  /// No description provided for @toolsBatteryPct.
  ///
  /// In en, this message translates to:
  /// **'Battery {pct}%'**
  String toolsBatteryPct(int pct);

  /// No description provided for @toolsChannelBusy.
  ///
  /// In en, this message translates to:
  /// **'Channel busy {pct}%'**
  String toolsChannelBusy(String pct);

  /// No description provided for @toolsTransmitting.
  ///
  /// In en, this message translates to:
  /// **'Transmitting {pct}%'**
  String toolsTransmitting(String pct);

  /// No description provided for @toolsSigExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent, very close'**
  String get toolsSigExcellent;

  /// No description provided for @toolsSigStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get toolsSigStrong;

  /// No description provided for @toolsSigUsable.
  ///
  /// In en, this message translates to:
  /// **'Usable'**
  String get toolsSigUsable;

  /// No description provided for @toolsSigWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get toolsSigWeak;

  /// No description provided for @toolsSigVeryWeak.
  ///
  /// In en, this message translates to:
  /// **'Very weak, may drop'**
  String get toolsSigVeryWeak;

  /// No description provided for @toolsScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get toolsScanning;

  /// No description provided for @toolsFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} Bluetooth device found} other{{count} Bluetooth devices found}}'**
  String toolsFound(int count);

  /// No description provided for @deliveryReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get deliveryReceived;

  /// No description provided for @deliveryQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get deliveryQueued;

  /// No description provided for @deliverySent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get deliverySent;

  /// No description provided for @deliveryHeardByMesh.
  ///
  /// In en, this message translates to:
  /// **'Heard by mesh'**
  String get deliveryHeardByMesh;

  /// No description provided for @deliveryWhyNoRelay.
  ///
  /// In en, this message translates to:
  /// **'No other radio repeated it. Nobody may be in range: move higher or closer to a repeater, then send again.'**
  String get deliveryWhyNoRelay;

  /// No description provided for @deliveryAskingForKey.
  ///
  /// In en, this message translates to:
  /// **'Asked them for their key. Sending again in a moment.'**
  String get deliveryAskingForKey;

  /// No description provided for @deliveryWhyDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed: the radio disconnected before a receipt came back. It may still have arrived.'**
  String get deliveryWhyDisconnected;

  /// No description provided for @whyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why didn\'t it arrive?'**
  String get whyTitle;

  /// No description provided for @whyTryThis.
  ///
  /// In en, this message translates to:
  /// **'Try this'**
  String get whyTryThis;

  /// No description provided for @whyNeverHeard.
  ///
  /// In en, this message translates to:
  /// **'Your radio has never heard them.'**
  String get whyNeverHeard;

  /// No description provided for @whyDirect.
  ///
  /// In en, this message translates to:
  /// **'Heard directly, no relays.'**
  String get whyDirect;

  /// No description provided for @whyKeyKnown.
  ///
  /// In en, this message translates to:
  /// **'Your radio has their key.'**
  String get whyKeyKnown;

  /// No description provided for @whyKeyUnknown.
  ///
  /// In en, this message translates to:
  /// **'Your radio doesn\'t have their key yet.'**
  String get whyKeyUnknown;

  /// No description provided for @whyTipKey.
  ///
  /// In en, this message translates to:
  /// **'Wait until their radio shows up in Nodes again so your radio learns their key, then send again.'**
  String get whyTipKey;

  /// No description provided for @whyTipTheirKey.
  ///
  /// In en, this message translates to:
  /// **'Their radio doesn\'t know yours yet. Send them a channel message so your radio is heard, then try again.'**
  String get whyTipTheirKey;

  /// No description provided for @whyTipAway.
  ///
  /// In en, this message translates to:
  /// **'They haven\'t been heard lately. Their radio may be off or out of range; try again later.'**
  String get whyTipAway;

  /// No description provided for @whyTipFar.
  ///
  /// In en, this message translates to:
  /// **'They are several relays away. Move higher or closer to a repeater.'**
  String get whyTipFar;

  /// No description provided for @whyTipWeak.
  ///
  /// In en, this message translates to:
  /// **'Their signal is weak. Move higher, go outside, or point the antenna straight up.'**
  String get whyTipWeak;

  /// No description provided for @whyTipWait.
  ///
  /// In en, this message translates to:
  /// **'Your radio hit its sending limit. Wait a few minutes, then send again.'**
  String get whyTipWait;

  /// No description provided for @whyTipDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Reconnect the radio. If a receipt turns up, the message changes to Delivered by itself.'**
  String get whyTipDisconnected;

  /// No description provided for @whyTipRetry.
  ///
  /// In en, this message translates to:
  /// **'Send it again. Mesh messages sometimes collide with other traffic.'**
  String get whyTipRetry;

  /// No description provided for @whyLastHeard.
  ///
  /// In en, this message translates to:
  /// **'Last heard {ago}.'**
  String whyLastHeard(String ago);

  /// No description provided for @whyHops.
  ///
  /// In en, this message translates to:
  /// **'{hops} relays away.'**
  String whyHops(int hops);

  /// No description provided for @whySnr.
  ///
  /// In en, this message translates to:
  /// **'Signal to noise {snr} dB.'**
  String whySnr(String snr);

  /// No description provided for @deliveryDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get deliveryDelivered;

  /// No description provided for @deliveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Not delivered'**
  String get deliveryFailed;

  /// No description provided for @hopsDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get hopsDirect;

  /// No description provided for @hopsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hop} other{{count} hops}}'**
  String hopsCount(int count);

  /// No description provided for @chatsNoMention.
  ///
  /// In en, this message translates to:
  /// **'No nodes heard yet to mention.'**
  String get chatsNoMention;

  /// No description provided for @chatsMentionNode.
  ///
  /// In en, this message translates to:
  /// **'Mention a node'**
  String get chatsMentionNode;

  /// No description provided for @chatsViaMqttFull.
  ///
  /// In en, this message translates to:
  /// **'Arrived over MQTT (the internet), not over the air'**
  String get chatsViaMqttFull;

  /// No description provided for @chatsPathUnknown.
  ///
  /// In en, this message translates to:
  /// **'Path not reported by the sender\'s firmware'**
  String get chatsPathUnknown;

  /// No description provided for @chatsHeardDirect.
  ///
  /// In en, this message translates to:
  /// **'Heard directly, no relays'**
  String get chatsHeardDirect;

  /// No description provided for @chatsLastThrough.
  ///
  /// In en, this message translates to:
  /// **', last through {name}'**
  String chatsLastThrough(String name);

  /// No description provided for @chatsLastThroughEnding.
  ///
  /// In en, this message translates to:
  /// **', last through a node ending in {hex}'**
  String chatsLastThroughEnding(String hex);

  /// No description provided for @chatsCameThrough.
  ///
  /// In en, this message translates to:
  /// **'{hops, plural, one{Came through {hops} relay{via}} other{Came through {hops} relays{via}}}'**
  String chatsCameThrough(int hops, String via);

  /// No description provided for @chatsReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get chatsReply;

  /// No description provided for @chatsReplyTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String chatsReplyTo(String name);

  /// No description provided for @chatsCancelReply.
  ///
  /// In en, this message translates to:
  /// **'Cancel reply'**
  String get chatsCancelReply;

  /// No description provided for @chatsReact.
  ///
  /// In en, this message translates to:
  /// **'React'**
  String get chatsReact;

  /// No description provided for @chatsReactEmoji.
  ///
  /// In en, this message translates to:
  /// **'React {emoji}'**
  String chatsReactEmoji(String emoji);

  /// No description provided for @chatsNoSignal.
  ///
  /// In en, this message translates to:
  /// **'No signal reading'**
  String get chatsNoSignal;

  /// No description provided for @chatsUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get chatsUnpin;

  /// No description provided for @chatsPin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get chatsPin;

  /// No description provided for @chatsCopyText.
  ///
  /// In en, this message translates to:
  /// **'Copy text'**
  String get chatsCopyText;

  /// No description provided for @chatsCopied.
  ///
  /// In en, this message translates to:
  /// **'Message copied'**
  String get chatsCopied;

  /// No description provided for @chatsReactionFailed.
  ///
  /// In en, this message translates to:
  /// **'Reaction not sent: {error}'**
  String chatsReactionFailed(String error);

  /// No description provided for @chatsSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Message not sent: {error}'**
  String chatsSendFailed(String error);

  /// No description provided for @chatsYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatsYou;

  /// No description provided for @chatsYouLower.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get chatsYouLower;

  /// No description provided for @chatsChannelN.
  ///
  /// In en, this message translates to:
  /// **'Channel {n}'**
  String chatsChannelN(int n);

  /// No description provided for @chatsReactHint.
  ///
  /// In en, this message translates to:
  /// **'react to this message'**
  String get chatsReactHint;

  /// No description provided for @chatsViaMqtt.
  ///
  /// In en, this message translates to:
  /// **'via MQTT'**
  String get chatsViaMqtt;

  /// No description provided for @chatsPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get chatsPinned;

  /// No description provided for @chatsMentionsYou.
  ///
  /// In en, this message translates to:
  /// **'Mentions you'**
  String get chatsMentionsYou;

  /// No description provided for @chatsReactions.
  ///
  /// In en, this message translates to:
  /// **'Reactions: {list}'**
  String chatsReactions(String list);

  /// No description provided for @chatsReactionFrom.
  ///
  /// In en, this message translates to:
  /// **'{emoji} from {name}'**
  String chatsReactionFrom(String emoji, String name);

  /// No description provided for @chatsConnectedSub.
  ///
  /// In en, this message translates to:
  /// **'Connected. Messages send right away.'**
  String get chatsConnectedSub;

  /// No description provided for @chatsOfflineSub.
  ///
  /// In en, this message translates to:
  /// **'Offline. Messages wait in a queue and send when your radio connects.'**
  String get chatsOfflineSub;

  /// No description provided for @chatsStorageProblem.
  ///
  /// In en, this message translates to:
  /// **'Message storage problem'**
  String get chatsStorageProblem;

  /// No description provided for @chatsFilterShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing messages that match your word filters'**
  String get chatsFilterShowing;

  /// No description provided for @chatsFilterHidden.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} message hidden by your word filters} other{{count} messages hidden by your word filters}}'**
  String chatsFilterHidden(int count);

  /// No description provided for @chatsHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get chatsHide;

  /// No description provided for @chatsShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get chatsShow;

  /// No description provided for @chatsStatLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get chatsStatLink;

  /// No description provided for @chatsOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get chatsOnline;

  /// No description provided for @chatsStatMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chatsStatMessages;

  /// No description provided for @chatsStatQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get chatsStatQueued;

  /// No description provided for @chatsNewMessage.
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get chatsNewMessage;

  /// No description provided for @chatsKeyChanged.
  ///
  /// In en, this message translates to:
  /// **'Security key changed'**
  String get chatsKeyChanged;

  /// No description provided for @chatsKeyChangedBody.
  ///
  /// In en, this message translates to:
  /// **'{name} now shows a different key. Check with its owner before sending anything private. Open the node to review or trust the new key.'**
  String chatsKeyChangedBody(String name);

  /// No description provided for @chatsTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get chatsTo;

  /// No description provided for @chatsEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone on the channel'**
  String get chatsEveryone;

  /// No description provided for @chatsDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct • {name}'**
  String chatsDirect(String name);

  /// No description provided for @chatsChannelLabel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get chatsChannelLabel;

  /// No description provided for @chatsChannelBroadcast.
  ///
  /// In en, this message translates to:
  /// **'Channel 0 • Broadcast'**
  String get chatsChannelBroadcast;

  /// No description provided for @chatsChannelOffline.
  ///
  /// In en, this message translates to:
  /// **'Channel {n} • Offline'**
  String chatsChannelOffline(int n);

  /// No description provided for @chatsChannelNamed.
  ///
  /// In en, this message translates to:
  /// **'Channel {n} • {name}'**
  String chatsChannelNamed(int n, String name);

  /// No description provided for @chatsDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get chatsDefault;

  /// No description provided for @chatsMessageChannel.
  ///
  /// In en, this message translates to:
  /// **'Message Channel {n}'**
  String chatsMessageChannel(int n);

  /// No description provided for @chatsMessageNode.
  ///
  /// In en, this message translates to:
  /// **'Message {name}'**
  String chatsMessageNode(String name);

  /// No description provided for @chatsSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatsSend;

  /// Counter under the message box: bytes used, the limit, and the estimated transmit time.
  ///
  /// In en, this message translates to:
  /// **'{used}/{max} · ≈{seconds} s on air'**
  String chatsAirtime(int used, int max, String seconds);

  /// No description provided for @chatsQuickReplies.
  ///
  /// In en, this message translates to:
  /// **'Quick replies'**
  String get chatsQuickReplies;

  /// No description provided for @chatsMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chatsMessages;

  /// No description provided for @chatsHoldHint.
  ///
  /// In en, this message translates to:
  /// **'Hold a message for more'**
  String get chatsHoldHint;

  /// No description provided for @chatsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search message history'**
  String get chatsSearch;

  /// No description provided for @chatsClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get chatsClearSearch;

  /// No description provided for @chatsNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get chatsNoMatches;

  /// No description provided for @chatsNoMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'No messages match your search.'**
  String get chatsNoMatchesBody;

  /// No description provided for @chatsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No mesh messages yet'**
  String get chatsEmpty;

  /// No description provided for @chatsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Channel and direct messages appear here once your radio hears them.'**
  String get chatsEmptyBody;

  /// No description provided for @chatsNewAbove.
  ///
  /// In en, this message translates to:
  /// **'New messages above'**
  String get chatsNewAbove;

  /// No description provided for @chatsAutoReplies.
  ///
  /// In en, this message translates to:
  /// **'Automatic replies'**
  String get chatsAutoReplies;

  /// No description provided for @chatsBot.
  ///
  /// In en, this message translates to:
  /// **'Bot mode'**
  String get chatsBot;

  /// No description provided for @chatsBotOn.
  ///
  /// In en, this message translates to:
  /// **'On. Replies to direct messages and answers !help and !status, within quiet hours and airtime limits.'**
  String get chatsBotOn;

  /// No description provided for @chatsBotOff.
  ///
  /// In en, this message translates to:
  /// **'Off. No automatic replies are sent.'**
  String get chatsBotOff;

  /// No description provided for @chatsBotReply.
  ///
  /// In en, this message translates to:
  /// **'Bot reply message'**
  String get chatsBotReply;

  /// No description provided for @chatsBotReplyField.
  ///
  /// In en, this message translates to:
  /// **'Message to send while Bot mode is on'**
  String get chatsBotReplyField;

  /// No description provided for @chatsBotReplyHint.
  ///
  /// In en, this message translates to:
  /// **'You can use {hops} for how many hops the message took, {hopsEmoji} for the same as an emoji, and {snr} for its signal in dB.'**
  String chatsBotReplyHint(String hops, String hopsEmoji, String snr);

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get commonConnect;

  /// No description provided for @commonDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get commonDisconnect;

  /// No description provided for @agoNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get agoNow;

  /// No description provided for @agoMin.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String agoMin(int n);

  /// No description provided for @agoHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String agoHours(int n);

  /// No description provided for @agoDays.
  ///
  /// In en, this message translates to:
  /// **'{n} d ago'**
  String agoDays(int n);

  /// No description provided for @rssiStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong Bluetooth signal'**
  String get rssiStrong;

  /// No description provided for @rssiUsable.
  ///
  /// In en, this message translates to:
  /// **'Usable Bluetooth signal'**
  String get rssiUsable;

  /// No description provided for @rssiWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak Bluetooth signal'**
  String get rssiWeak;

  /// No description provided for @rssiVeryWeak.
  ///
  /// In en, this message translates to:
  /// **'Very weak Bluetooth signal'**
  String get rssiVeryWeak;

  /// No description provided for @heardAny.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get heardAny;

  /// No description provided for @heardHour.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get heardHour;

  /// No description provided for @heardDay.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get heardDay;

  /// No description provided for @heardWeek.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get heardWeek;

  /// No description provided for @nodesConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not connect: {error}'**
  String nodesConnectFailed(String error);

  /// No description provided for @nodesUsbFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not connect over USB: {error}'**
  String nodesUsbFailed(String error);

  /// No description provided for @nodesNotesFor.
  ///
  /// In en, this message translates to:
  /// **'Notes for {name}'**
  String nodesNotesFor(String name);

  /// No description provided for @nodesNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Location, antenna, observations…'**
  String get nodesNotesHint;

  /// No description provided for @nodesConnectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to {name}.'**
  String nodesConnectedTo(String name);

  /// No description provided for @nodesYourRadio.
  ///
  /// In en, this message translates to:
  /// **'your radio'**
  String get nodesYourRadio;

  /// No description provided for @nodesFindRadio.
  ///
  /// In en, this message translates to:
  /// **'Find your radio nearby and connect over Bluetooth.'**
  String get nodesFindRadio;

  /// No description provided for @nodesRadiosFound.
  ///
  /// In en, this message translates to:
  /// **'Radios found'**
  String get nodesRadiosFound;

  /// No description provided for @nodesMeshNodes.
  ///
  /// In en, this message translates to:
  /// **'Mesh nodes'**
  String get nodesMeshNodes;

  /// No description provided for @nodesStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get nodesStatus;

  /// No description provided for @nodesConnProblem.
  ///
  /// In en, this message translates to:
  /// **'Connection problem'**
  String get nodesConnProblem;

  /// No description provided for @nodesDiagnose.
  ///
  /// In en, this message translates to:
  /// **'Diagnose'**
  String get nodesDiagnose;

  /// No description provided for @nodesNearby.
  ///
  /// In en, this message translates to:
  /// **'Radios nearby'**
  String get nodesNearby;

  /// No description provided for @nodesLooking.
  ///
  /// In en, this message translates to:
  /// **'Looking for radios…'**
  String get nodesLooking;

  /// No description provided for @nodesStopScan.
  ///
  /// In en, this message translates to:
  /// **'Stop scan'**
  String get nodesStopScan;

  /// No description provided for @nodesRadio.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get nodesRadio;

  /// No description provided for @nodesOverUsb.
  ///
  /// In en, this message translates to:
  /// **'Over USB'**
  String get nodesOverUsb;

  /// No description provided for @nodesOverWifi.
  ///
  /// In en, this message translates to:
  /// **'Over Wi-Fi'**
  String get nodesOverWifi;

  /// No description provided for @nodesOverBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Over Bluetooth'**
  String get nodesOverBluetooth;

  /// No description provided for @nodesConnectWifi.
  ///
  /// In en, this message translates to:
  /// **'Connect over Wi-Fi'**
  String get nodesConnectWifi;

  /// No description provided for @nodesConnectUsb.
  ///
  /// In en, this message translates to:
  /// **'Connect over USB'**
  String get nodesConnectUsb;

  /// No description provided for @nodesNoRadios.
  ///
  /// In en, this message translates to:
  /// **'No radios found yet'**
  String get nodesNoRadios;

  /// No description provided for @nodesNoRadiosBody.
  ///
  /// In en, this message translates to:
  /// **'Turn your radio on, keep it close, then tap Scan for radios.'**
  String get nodesNoRadiosBody;

  /// No description provided for @nodesTryDemo.
  ///
  /// In en, this message translates to:
  /// **'No radio? Try the demo'**
  String get nodesTryDemo;

  /// No description provided for @nodesMeshtasticRadio.
  ///
  /// In en, this message translates to:
  /// **'Meshtastic radio'**
  String get nodesMeshtasticRadio;

  /// No description provided for @nodesBluetoothDevice.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth device'**
  String get nodesBluetoothDevice;

  /// No description provided for @nodesCount.
  ///
  /// In en, this message translates to:
  /// **'Mesh nodes ({count})'**
  String nodesCount(int count);

  /// No description provided for @nodesCountOf.
  ///
  /// In en, this message translates to:
  /// **'Mesh nodes ({shown} of {total})'**
  String nodesCountOf(int shown, int total);

  /// No description provided for @nodesNoneHeard.
  ///
  /// In en, this message translates to:
  /// **'No nodes heard in the last {window}'**
  String nodesNoneHeard(String window);

  /// No description provided for @nodesPickLonger.
  ///
  /// In en, this message translates to:
  /// **'Pick a longer time to see older nodes.'**
  String get nodesPickLonger;

  /// No description provided for @nodesShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all nodes'**
  String get nodesShowAll;

  /// No description provided for @nodesHealth.
  ///
  /// In en, this message translates to:
  /// **'Mesh health'**
  String get nodesHealth;

  /// No description provided for @nodesDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get nodesDetails;

  /// No description provided for @nodesKnown.
  ///
  /// In en, this message translates to:
  /// **'Known nodes'**
  String get nodesKnown;

  /// No description provided for @nodesWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting to send'**
  String get nodesWaiting;

  /// No description provided for @nodesSignalQuality.
  ///
  /// In en, this message translates to:
  /// **'Signal quality'**
  String get nodesSignalQuality;

  /// No description provided for @nodesSignalSummary.
  ///
  /// In en, this message translates to:
  /// **'{count} messages heard • latest signal-to-noise {snr}'**
  String nodesSignalSummary(int count, String snr);

  /// No description provided for @nodesNotMeasured.
  ///
  /// In en, this message translates to:
  /// **'not yet measured'**
  String get nodesNotMeasured;

  /// No description provided for @nodesSignalHistory.
  ///
  /// In en, this message translates to:
  /// **'Signal history of the last {count} messages'**
  String nodesSignalHistory(int count);

  /// No description provided for @nodesSignalStarts.
  ///
  /// In en, this message translates to:
  /// **'Signal history starts when another node sends a message.'**
  String get nodesSignalStarts;

  /// No description provided for @nodesMeasuredFrom.
  ///
  /// In en, this message translates to:
  /// **'Measured from received text messages only.'**
  String get nodesMeasuredFrom;

  /// No description provided for @nodesEncounters.
  ///
  /// In en, this message translates to:
  /// **'Saved encounters'**
  String get nodesEncounters;

  /// No description provided for @nodesSeen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Seen {count} time • last {when}} other{Seen {count} times • last {when}}}'**
  String nodesSeen(int count, String when);

  /// No description provided for @nodesTapNotes.
  ///
  /// In en, this message translates to:
  /// **'Tap to add notes'**
  String get nodesTapNotes;

  /// No description provided for @nodesRemoveFav.
  ///
  /// In en, this message translates to:
  /// **'Remove favorite'**
  String get nodesRemoveFav;

  /// No description provided for @nodesAddFav.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get nodesAddFav;

  /// No description provided for @nodesMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get nodesMore;

  /// No description provided for @nodesFieldTools.
  ///
  /// In en, this message translates to:
  /// **'Field tools'**
  String get nodesFieldTools;

  /// No description provided for @nodesFieldToolsSub.
  ///
  /// In en, this message translates to:
  /// **'Signal reference, checklists, backups and more'**
  String get nodesFieldToolsSub;

  /// No description provided for @nodesReadyBanner.
  ///
  /// In en, this message translates to:
  /// **'Your radio is connected. Nodes update live as they are heard.'**
  String get nodesReadyBanner;

  /// No description provided for @nodesHelpBanner.
  ///
  /// In en, this message translates to:
  /// **'Tap Scan for radios, then Connect. The app checks it is a Meshtastic radio and downloads its node list before it is ready to use.'**
  String get nodesHelpBanner;

  /// No description provided for @nodesHeardWithin.
  ///
  /// In en, this message translates to:
  /// **'Show nodes heard within'**
  String get nodesHeardWithin;

  /// No description provided for @nodesWifiHelp.
  ///
  /// In en, this message translates to:
  /// **'For radios with Wi-Fi or Ethernet turned on. Your phone must be on the same network.'**
  String get nodesWifiHelp;

  /// No description provided for @nodesAddress.
  ///
  /// In en, this message translates to:
  /// **'Radio address'**
  String get nodesAddress;

  /// No description provided for @nodesAddressHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 192.168.1.42 or meshtastic.local'**
  String get nodesAddressHint;

  /// No description provided for @nodesPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get nodesPort;

  /// No description provided for @nodesLinkTcp.
  ///
  /// In en, this message translates to:
  /// **'TCP'**
  String get nodesLinkTcp;

  /// No description provided for @nodesLinkWebSocket.
  ///
  /// In en, this message translates to:
  /// **'WebSocket'**
  String get nodesLinkWebSocket;

  /// No description provided for @nodesWebSocketHelp.
  ///
  /// In en, this message translates to:
  /// **'Firmware 2.8.3 or newer on ESP32 radios and Linux nodes. Usually port 80.'**
  String get nodesWebSocketHelp;

  /// No description provided for @nodesPortHelp.
  ///
  /// In en, this message translates to:
  /// **'Meshtastic uses 4403'**
  String get nodesPortHelp;

  /// No description provided for @nodesUsbHelp.
  ///
  /// In en, this message translates to:
  /// **'Plug the radio into the phone with a USB data cable (an OTG adapter may be needed). Android asks for permission the first time.'**
  String get nodesUsbHelp;

  /// No description provided for @nodesUsbListFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not list USB devices: {error}'**
  String nodesUsbListFailed(String error);

  /// No description provided for @nodesNoUsb.
  ///
  /// In en, this message translates to:
  /// **'No USB devices found'**
  String get nodesNoUsb;

  /// No description provided for @nodesNoUsbBody.
  ///
  /// In en, this message translates to:
  /// **'Check the cable carries data, not just power, then refresh.'**
  String get nodesNoUsbBody;

  /// No description provided for @nodesLikelyRadio.
  ///
  /// In en, this message translates to:
  /// **'Likely a radio • {chip}'**
  String nodesLikelyRadio(String chip);

  /// No description provided for @nodesOtherUsb.
  ///
  /// In en, this message translates to:
  /// **'Other USB device'**
  String get nodesOtherUsb;

  /// No description provided for @nodesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get nodesRefresh;

  /// No description provided for @setRadioSec.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get setRadioSec;

  /// No description provided for @setRadioConfig.
  ///
  /// In en, this message translates to:
  /// **'Radio configuration'**
  String get setRadioConfig;

  /// No description provided for @setIdentity.
  ///
  /// In en, this message translates to:
  /// **'Node identity'**
  String get setIdentity;

  /// No description provided for @setChange.
  ///
  /// In en, this message translates to:
  /// **'Change radio settings'**
  String get setChange;

  /// No description provided for @setChangeSub.
  ///
  /// In en, this message translates to:
  /// **'Owner, LoRa, channels, device role and position'**
  String get setChangeSub;

  /// No description provided for @setDeviceLora.
  ///
  /// In en, this message translates to:
  /// **'Device & LoRa'**
  String get setDeviceLora;

  /// No description provided for @setChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get setChannels;

  /// No description provided for @setModules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get setModules;

  /// No description provided for @setShareLoc.
  ///
  /// In en, this message translates to:
  /// **'Share phone location with mesh'**
  String get setShareLoc;

  /// No description provided for @setPrecision.
  ///
  /// In en, this message translates to:
  /// **'Location precision'**
  String get setPrecision;

  /// No description provided for @setPrecisionSub.
  ///
  /// In en, this message translates to:
  /// **'Rounded on this phone before it is sent'**
  String get setPrecisionSub;

  /// No description provided for @setLowPower.
  ///
  /// In en, this message translates to:
  /// **'Low-power field mode'**
  String get setLowPower;

  /// No description provided for @setApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get setApp;

  /// No description provided for @setWidget.
  ///
  /// In en, this message translates to:
  /// **'Show messages on the home-screen widget'**
  String get setWidget;

  /// No description provided for @setYourData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get setYourData;

  /// No description provided for @setRadioBackup.
  ///
  /// In en, this message translates to:
  /// **'Encrypted radio backup'**
  String get setRadioBackup;

  /// No description provided for @setRadioBackupSub.
  ///
  /// In en, this message translates to:
  /// **'Save or restore settings and channel keys, protected by a password'**
  String get setRadioBackupSub;

  /// No description provided for @setPhoneBackup.
  ///
  /// In en, this message translates to:
  /// **'Phone data backup'**
  String get setPhoneBackup;

  /// No description provided for @setPhoneBackupSub.
  ///
  /// In en, this message translates to:
  /// **'Chats, nodes, waypoints, records and settings, for moving to a new phone'**
  String get setPhoneBackupSub;

  /// No description provided for @setPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get setPrivacy;

  /// No description provided for @setPrivacySub.
  ///
  /// In en, this message translates to:
  /// **'What is stored and sent; delete chat history or all phone data'**
  String get setPrivacySub;

  /// No description provided for @setDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo mode'**
  String get setDemo;

  /// No description provided for @setAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get setAbout;

  /// No description provided for @setLicenses.
  ///
  /// In en, this message translates to:
  /// **'Third-party licenses'**
  String get setLicenses;

  /// No description provided for @supportReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support report'**
  String get supportReportTitle;

  /// No description provided for @supportReportSettingsSub.
  ///
  /// In en, this message translates to:
  /// **'A text report to send when asking for help'**
  String get supportReportSettingsSub;

  /// No description provided for @supportReportIntro.
  ///
  /// In en, this message translates to:
  /// **'This report helps someone work out what went wrong. It lists the app and radio versions, your on/off settings, recent app errors and the connection log. The app never sends it: you choose where it goes.'**
  String get supportReportIntro;

  /// No description provided for @supportReportLeftOut.
  ///
  /// In en, this message translates to:
  /// **'Left out: keys, messages, positions, node names and IDs, e-mail addresses and your radio\'s name.'**
  String get supportReportLeftOut;

  /// No description provided for @supportReportCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get supportReportCopy;

  /// No description provided for @supportReportCopied.
  ///
  /// In en, this message translates to:
  /// **'Support report copied.'**
  String get supportReportCopied;

  /// No description provided for @supportReportShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get supportReportShare;

  /// No description provided for @supportReportPreview.
  ///
  /// In en, this message translates to:
  /// **'What will be shared'**
  String get supportReportPreview;

  /// No description provided for @setReadAloud.
  ///
  /// In en, this message translates to:
  /// **'Read messages aloud'**
  String get setReadAloud;

  /// No description provided for @setReadSub.
  ///
  /// In en, this message translates to:
  /// **'Uses the phone\'s text-to-speech, including with the screen off'**
  String get setReadSub;

  /// No description provided for @setMqttTitle.
  ///
  /// In en, this message translates to:
  /// **'Carry MQTT through this phone'**
  String get setMqttTitle;

  /// No description provided for @setBackground.
  ///
  /// In en, this message translates to:
  /// **'Background connection'**
  String get setBackground;

  /// No description provided for @setOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get setOpenSettings;

  /// No description provided for @setOfflineTiles.
  ///
  /// In en, this message translates to:
  /// **'Offline map tiles'**
  String get setOfflineTiles;

  /// No description provided for @setClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get setClear;

  /// No description provided for @setAlerts.
  ///
  /// In en, this message translates to:
  /// **'Field alerts'**
  String get setAlerts;

  /// No description provided for @setAlertsSub.
  ///
  /// In en, this message translates to:
  /// **'Phone notifications only; nothing is sent over the mesh'**
  String get setAlertsSub;

  /// No description provided for @setLowBattery.
  ///
  /// In en, this message translates to:
  /// **'Low battery'**
  String get setLowBattery;

  /// No description provided for @setThreshold.
  ///
  /// In en, this message translates to:
  /// **'Battery threshold'**
  String get setThreshold;

  /// No description provided for @setNewNode.
  ///
  /// In en, this message translates to:
  /// **'New node'**
  String get setNewNode;

  /// No description provided for @setNewNodeSub.
  ///
  /// In en, this message translates to:
  /// **'Your radio hears a node for the first time'**
  String get setNewNodeSub;

  /// No description provided for @setFavQuiet.
  ///
  /// In en, this message translates to:
  /// **'Favorite goes quiet'**
  String get setFavQuiet;

  /// No description provided for @setMeshQuiet.
  ///
  /// In en, this message translates to:
  /// **'Mesh goes quiet'**
  String get setMeshQuiet;

  /// No description provided for @setMeshQuietSub.
  ///
  /// In en, this message translates to:
  /// **'Half or more of the nodes you were hearing stop being heard'**
  String get setMeshQuietSub;

  /// No description provided for @setQuietAfter.
  ///
  /// In en, this message translates to:
  /// **'Quiet after'**
  String get setQuietAfter;

  /// No description provided for @setRadioData.
  ///
  /// In en, this message translates to:
  /// **'Radio data'**
  String get setRadioData;

  /// No description provided for @setRadioDataSub.
  ///
  /// In en, this message translates to:
  /// **'Lost or replaced a radio? Move its messages, nodes and history to the new one'**
  String get setRadioDataSub;

  /// No description provided for @setMoveToConnected.
  ///
  /// In en, this message translates to:
  /// **'Move to connected'**
  String get setMoveToConnected;

  /// No description provided for @setDataUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Radio data could not be read.'**
  String get setDataUnreadable;

  /// No description provided for @setNoData.
  ///
  /// In en, this message translates to:
  /// **'No radio data on this phone yet.'**
  String get setNoData;

  /// No description provided for @setFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get setFilters;

  /// No description provided for @setFilterHelp.
  ///
  /// In en, this message translates to:
  /// **'Incoming messages with these words are hidden, not deleted.'**
  String get setFilterHelp;

  /// No description provided for @setShowFiltered.
  ///
  /// In en, this message translates to:
  /// **'Show filtered messages'**
  String get setShowFiltered;

  /// No description provided for @setIgnored.
  ///
  /// In en, this message translates to:
  /// **'Ignored'**
  String get setIgnored;

  /// No description provided for @setUnignore.
  ///
  /// In en, this message translates to:
  /// **'Unignore'**
  String get setUnignore;

  /// No description provided for @setMuted.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get setMuted;

  /// No description provided for @setUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get setUnmute;

  /// No description provided for @setOffLoc.
  ///
  /// In en, this message translates to:
  /// **'Off. Your phone location is never sent.'**
  String get setOffLoc;

  /// No description provided for @setOnNoRadio.
  ///
  /// In en, this message translates to:
  /// **'On. Starts when a radio is connected.'**
  String get setOnNoRadio;

  /// No description provided for @setOnNoFix.
  ///
  /// In en, this message translates to:
  /// **'On. Waiting for a GPS fix.'**
  String get setOnNoFix;

  /// No description provided for @setOnSent.
  ///
  /// In en, this message translates to:
  /// **'On. Last sent {time}.'**
  String setOnSent(String time);

  /// No description provided for @setSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your radio, how the app behaves, and your data.'**
  String get setSubtitle;

  /// No description provided for @setCanChange.
  ///
  /// In en, this message translates to:
  /// **'Connected • settings can be changed'**
  String get setCanChange;

  /// No description provided for @setReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read-only: firmware {version} is older than {minimum}. Update at {url}.'**
  String setReadOnly(String version, String minimum, String url);

  /// No description provided for @setConnectToView.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to view and change its settings'**
  String get setConnectToView;

  /// No description provided for @setWaitingNode.
  ///
  /// In en, this message translates to:
  /// **'Waiting for this radio\'s node information'**
  String get setWaitingNode;

  /// No description provided for @setNoLong.
  ///
  /// In en, this message translates to:
  /// **'No long name'**
  String get setNoLong;

  /// No description provided for @setNoShort.
  ///
  /// In en, this message translates to:
  /// **'No short name'**
  String get setNoShort;

  /// No description provided for @setNoId.
  ///
  /// In en, this message translates to:
  /// **'ID not reported'**
  String get setNoId;

  /// No description provided for @setConfigWait.
  ///
  /// In en, this message translates to:
  /// **'Not received yet ({count} configuration messages)'**
  String setConfigWait(int count);

  /// No description provided for @setChannelWait.
  ///
  /// In en, this message translates to:
  /// **'Not received yet ({count} channel messages)'**
  String setChannelWait(int count);

  /// No description provided for @setModulesSub.
  ///
  /// In en, this message translates to:
  /// **'{count} module messages received. Change them in radio settings.'**
  String setModulesSub(int count);

  /// No description provided for @setShareLocSub.
  ///
  /// In en, this message translates to:
  /// **'{status}\nUsed when the radio has no GPS of its own. Updates every 5 min, or sooner when you move.'**
  String setShareLocSub(String status);

  /// No description provided for @setPrecise.
  ///
  /// In en, this message translates to:
  /// **'Precise'**
  String get setPrecise;

  /// No description provided for @setAbout2.
  ///
  /// In en, this message translates to:
  /// **'About {distance}'**
  String setAbout2(String distance);

  /// No description provided for @setLowPowerSub.
  ///
  /// In en, this message translates to:
  /// **'Shared location uses balanced GPS and updates every 15 min, or after 200 m of movement. The radio link and coverage recording are unchanged.'**
  String get setLowPowerSub;

  /// No description provided for @setWidgetSub.
  ///
  /// In en, this message translates to:
  /// **'Off: the widget shows only how many messages are unread. On: it also shows the sender and text, which anyone holding the phone can see.'**
  String get setWidgetSub;

  /// No description provided for @setWidgetTrack.
  ///
  /// In en, this message translates to:
  /// **'Track a node'**
  String get setWidgetTrack;

  /// No description provided for @setWidgetTrackSub.
  ///
  /// In en, this message translates to:
  /// **'Show one node\'s status at a glance on the widget.'**
  String get setWidgetTrackSub;

  /// No description provided for @setWidgetTrackNone.
  ///
  /// In en, this message translates to:
  /// **'No node selected'**
  String get setWidgetTrackNone;

  /// No description provided for @setWidgetTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'Track a node on the widget'**
  String get setWidgetTrackTitle;

  /// No description provided for @setWidgetTrackClear.
  ///
  /// In en, this message translates to:
  /// **'No tracking'**
  String get setWidgetTrackClear;

  /// No description provided for @setDemoSub.
  ///
  /// In en, this message translates to:
  /// **'Explore the app with a pretend radio and mesh. Nothing is sent, and your own messages and settings are left alone.'**
  String get setDemoSub;

  /// No description provided for @setDevBuild.
  ///
  /// In en, this message translates to:
  /// **'Development build • Independent mesh companion'**
  String get setDevBuild;

  /// No description provided for @setConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get setConnection;

  /// No description provided for @setConnectionSub.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth LE • Safety mode on: no unverified device is treated as a mesh node'**
  String get setConnectionSub;

  /// No description provided for @setTrademark.
  ///
  /// In en, this message translates to:
  /// **'Trademark & compatibility'**
  String get setTrademark;

  /// No description provided for @setDevWarning.
  ///
  /// In en, this message translates to:
  /// **'Do not rely on this development build as your only way to call for help.'**
  String get setDevWarning;

  /// No description provided for @setChannelsKept.
  ///
  /// In en, this message translates to:
  /// **'Channel messages kept'**
  String get setChannelsKept;

  /// No description provided for @setChannelsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{Channel messages deleted after {days} day} other{Channel messages deleted after {days} days}}'**
  String setChannelsDeleted(int days);

  /// No description provided for @setNewestPer.
  ///
  /// In en, this message translates to:
  /// **'newest {count} per conversation'**
  String setNewestPer(String count);

  /// No description provided for @setReadOn.
  ///
  /// In en, this message translates to:
  /// **'read aloud on'**
  String get setReadOn;

  /// No description provided for @setDeleteOld.
  ///
  /// In en, this message translates to:
  /// **'Delete old channel messages'**
  String get setDeleteOld;

  /// No description provided for @setDirectKept.
  ///
  /// In en, this message translates to:
  /// **'Direct messages are always kept'**
  String get setDirectKept;

  /// No description provided for @setNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get setNever;

  /// No description provided for @setAfterDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{After {days} day} other{After {days} days}}'**
  String setAfterDays(int days);

  /// No description provided for @setHistory.
  ///
  /// In en, this message translates to:
  /// **'Message history'**
  String get setHistory;

  /// No description provided for @setHistoryHelp.
  ///
  /// In en, this message translates to:
  /// **'Per channel or direct conversation. A lower limit deletes older messages.'**
  String get setHistoryHelp;

  /// No description provided for @setKeepNewest.
  ///
  /// In en, this message translates to:
  /// **'Keep newest {count}'**
  String setKeepNewest(String count);

  /// No description provided for @setMqttOff.
  ///
  /// In en, this message translates to:
  /// **'Off. Uses your phone\'s data when on.'**
  String get setMqttOff;

  /// No description provided for @setMqttWait.
  ///
  /// In en, this message translates to:
  /// **'On. Waits for your radio.'**
  String get setMqttWait;

  /// No description provided for @setMqttNoConfig.
  ///
  /// In en, this message translates to:
  /// **'Your radio isn\'t set to use this. Turn on MQTT and \"Proxy to client\" in its settings.'**
  String get setMqttNoConfig;

  /// No description provided for @setMqttConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected to {host}. {up} sent, {down} received, about {kb} KB of data.'**
  String setMqttConnected(String host, int up, int down, String kb);

  /// No description provided for @setMqttConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {host}…'**
  String setMqttConnecting(String host);

  /// No description provided for @setMqttFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect.'**
  String get setMqttFailed;

  /// No description provided for @setMqttStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get setMqttStarting;

  /// No description provided for @setBgOptimized.
  ///
  /// In en, this message translates to:
  /// **'Battery optimization can pause NOTORYX Connect when it is not on screen and drop the radio link. Set its battery use to Unrestricted to stay connected.'**
  String get setBgOptimized;

  /// No description provided for @setBgAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed to run in the background. A notification shows while a radio is connected.'**
  String get setBgAllowed;

  /// No description provided for @setSizeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Size unknown'**
  String get setSizeUnknown;

  /// No description provided for @setMbSaved.
  ///
  /// In en, this message translates to:
  /// **'{mb} MB saved'**
  String setMbSaved(String mb);

  /// No description provided for @setTilesHelp.
  ///
  /// In en, this message translates to:
  /// **'Map areas you view online stay available offline for a year (up to 500 MB).'**
  String get setTilesHelp;

  /// No description provided for @setAlertSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Alert settings apply now, but could not be saved.'**
  String get setAlertSaveFailed;

  /// No description provided for @setLowBatterySub.
  ///
  /// In en, this message translates to:
  /// **'Your radio or a favorite reports {pct}% or less'**
  String setLowBatterySub(int pct);

  /// No description provided for @setFavQuietSub.
  ///
  /// In en, this message translates to:
  /// **'A favorite is not heard for {time} while connected'**
  String setFavQuietSub(String time);

  /// No description provided for @setTheConnected.
  ///
  /// In en, this message translates to:
  /// **'the connected radio'**
  String get setTheConnected;

  /// No description provided for @setMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {label}?'**
  String setMoveTitle(String label);

  /// No description provided for @setMoveBody.
  ///
  /// In en, this message translates to:
  /// **'Its messages, offline queue, NodeVault history, trails and telemetry history move to {to}. Whatever {to} already has is kept, so nothing is overwritten. {id} then no longer has an entry of its own.\n\nTo be safe, make a phone data backup first.'**
  String setMoveBody(String to, String id);

  /// No description provided for @setMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get setMove;

  /// No description provided for @setMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved {label} to {to}.'**
  String setMoved(String label, String to);

  /// No description provided for @setDataCounts.
  ///
  /// In en, this message translates to:
  /// **'{messages} messages • {nodes} nodes • {trails} trails'**
  String setDataCounts(int messages, int nodes, int trails);

  /// No description provided for @setConnectNew.
  ///
  /// In en, this message translates to:
  /// **'Connect to the new radio to move an old radio\'s data to it.'**
  String get setConnectNew;

  /// No description provided for @setFilterCounts.
  ///
  /// In en, this message translates to:
  /// **'{ignored} ignored • {muted} muted • {words} filtered words'**
  String setFilterCounts(int ignored, int muted, int words);

  /// No description provided for @setFilteredWords.
  ///
  /// In en, this message translates to:
  /// **'Filtered words'**
  String get setFilteredWords;

  /// No description provided for @setWordField.
  ///
  /// In en, this message translates to:
  /// **'Word or phrase'**
  String get setWordField;

  /// No description provided for @setAddWord.
  ///
  /// In en, this message translates to:
  /// **'Add filtered word'**
  String get setAddWord;

  /// No description provided for @setRemoveWord.
  ///
  /// In en, this message translates to:
  /// **'Remove {word}'**
  String setRemoveWord(String word);

  /// No description provided for @setIgnoredMuted.
  ///
  /// In en, this message translates to:
  /// **'Ignored and muted nodes'**
  String get setIgnoredMuted;

  /// No description provided for @setNoneIgnored.
  ///
  /// In en, this message translates to:
  /// **'None. Open a node to ignore or mute it.'**
  String get setNoneIgnored;

  /// No description provided for @chatsForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get chatsForward;

  /// No description provided for @chatsForwardTo.
  ///
  /// In en, this message translates to:
  /// **'Forward to'**
  String get chatsForwardTo;

  /// No description provided for @chatsForwardReview.
  ///
  /// In en, this message translates to:
  /// **'Check the message, then tap Send.'**
  String get chatsForwardReview;

  /// No description provided for @chatsChannelNumbered.
  ///
  /// In en, this message translates to:
  /// **'Channel {index}: {name}'**
  String chatsChannelNumbered(int index, String name);

  /// No description provided for @chatsSchedule.
  ///
  /// In en, this message translates to:
  /// **'Send later'**
  String get chatsSchedule;

  /// No description provided for @chatsSchedule15.
  ///
  /// In en, this message translates to:
  /// **'In 15 minutes'**
  String get chatsSchedule15;

  /// No description provided for @chatsSchedule60.
  ///
  /// In en, this message translates to:
  /// **'In 1 hour'**
  String get chatsSchedule60;

  /// No description provided for @chatsSchedule240.
  ///
  /// In en, this message translates to:
  /// **'In 4 hours'**
  String get chatsSchedule240;

  /// No description provided for @chatsScheduleTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow at 8:00'**
  String get chatsScheduleTomorrow;

  /// No description provided for @chatsSchedulePick.
  ///
  /// In en, this message translates to:
  /// **'Pick a date and time'**
  String get chatsSchedulePick;

  /// No description provided for @chatsScheduleNote.
  ///
  /// In en, this message translates to:
  /// **'Goes out only while the app is running and the radio is connected.'**
  String get chatsScheduleNote;

  /// No description provided for @chatsScheduleFull.
  ///
  /// In en, this message translates to:
  /// **'You can schedule up to {max} messages.'**
  String chatsScheduleFull(int max);

  /// No description provided for @chatsScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get chatsScheduled;

  /// No description provided for @chatsScheduledFor.
  ///
  /// In en, this message translates to:
  /// **'{day} at {time}'**
  String chatsScheduledFor(String day, String time);

  /// No description provided for @chatsScheduleMissed.
  ///
  /// In en, this message translates to:
  /// **'Not sent: the radio was not connected in time'**
  String get chatsScheduleMissed;

  /// No description provided for @chatsScheduleCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel scheduled message'**
  String get chatsScheduleCancel;

  /// No description provided for @mapNoPositions.
  ///
  /// In en, this message translates to:
  /// **'No node has reported a position yet'**
  String get mapNoPositions;

  /// No description provided for @mapConnectForPositions.
  ///
  /// In en, this message translates to:
  /// **'Connect a radio to show node positions'**
  String get mapConnectForPositions;

  /// No description provided for @mapPlaced.
  ///
  /// In en, this message translates to:
  /// **'{placed} of {total} nodes placed'**
  String mapPlaced(int placed, int total);

  /// No description provided for @mapWaypointCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} waypoint} other{{count} waypoints}}'**
  String mapWaypointCount(int count);

  /// No description provided for @mapLongPressHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press the map to drop a waypoint'**
  String get mapLongPressHint;

  /// No description provided for @mapHeardWithin.
  ///
  /// In en, this message translates to:
  /// **'Show nodes heard within'**
  String get mapHeardWithin;

  /// No description provided for @mapHeardAny.
  ///
  /// In en, this message translates to:
  /// **'Heard any time'**
  String get mapHeardAny;

  /// No description provided for @mapHeardHour.
  ///
  /// In en, this message translates to:
  /// **'Heard in last hour'**
  String get mapHeardHour;

  /// No description provided for @mapHeardDay.
  ///
  /// In en, this message translates to:
  /// **'Heard in last 24 hours'**
  String get mapHeardDay;

  /// No description provided for @mapHeardWeek.
  ///
  /// In en, this message translates to:
  /// **'Heard in last 7 days'**
  String get mapHeardWeek;

  /// No description provided for @mapShowStreet.
  ///
  /// In en, this message translates to:
  /// **'Show street map'**
  String get mapShowStreet;

  /// No description provided for @mapShowTopo.
  ///
  /// In en, this message translates to:
  /// **'Show topographic map'**
  String get mapShowTopo;

  /// No description provided for @mapLinkPlanner.
  ///
  /// In en, this message translates to:
  /// **'Link planner'**
  String get mapLinkPlanner;

  /// No description provided for @mapRallyRoutes.
  ///
  /// In en, this message translates to:
  /// **'Rally points & routes'**
  String get mapRallyRoutes;

  /// No description provided for @mapTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get mapTeam;

  /// No description provided for @mapZones.
  ///
  /// In en, this message translates to:
  /// **'Zones'**
  String get mapZones;

  /// No description provided for @mapLayers.
  ///
  /// In en, this message translates to:
  /// **'Map layers'**
  String get mapLayers;

  /// No description provided for @mapLayersHelp.
  ///
  /// In en, this message translates to:
  /// **'Routes, tracks and places from GPX, KML or GeoJSON files. They stay on this phone and are never sent over the mesh.'**
  String get mapLayersHelp;

  /// No description provided for @mapLayersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No map files imported yet.'**
  String get mapLayersEmpty;

  /// No description provided for @mapLayerImport.
  ///
  /// In en, this message translates to:
  /// **'Import GPX, KML or GeoJSON'**
  String get mapLayerImport;

  /// No description provided for @mapLayerUnreadable.
  ///
  /// In en, this message translates to:
  /// **'That file has no points or lines the app can read.'**
  String get mapLayerUnreadable;

  /// No description provided for @mapLayerCounts.
  ///
  /// In en, this message translates to:
  /// **'{points} places, {lines} lines'**
  String mapLayerCounts(int points, int lines);

  /// No description provided for @mapLayerRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String mapLayerRemove(String name);

  /// No description provided for @mapLayerAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {name}: {points} places, {lines} lines'**
  String mapLayerAdded(String name, int points, int lines);

  /// No description provided for @mapLayerTooMany.
  ///
  /// In en, this message translates to:
  /// **'You can keep up to {max} map layers. Remove one first.'**
  String mapLayerTooMany(int max);

  /// No description provided for @mapLayerFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String mapLayerFrom(String name);

  /// No description provided for @mapExportGpx.
  ///
  /// In en, this message translates to:
  /// **'Export GPX'**
  String get mapExportGpx;

  /// No description provided for @mapHideTrails.
  ///
  /// In en, this message translates to:
  /// **'Hide trails'**
  String get mapHideTrails;

  /// No description provided for @mapShowTrails.
  ///
  /// In en, this message translates to:
  /// **'Show trails'**
  String get mapShowTrails;

  /// No description provided for @mapHideLinks.
  ///
  /// In en, this message translates to:
  /// **'Hide radio links'**
  String get mapHideLinks;

  /// No description provided for @mapShowLinks.
  ///
  /// In en, this message translates to:
  /// **'Show radio links'**
  String get mapShowLinks;

  /// No description provided for @mapShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all nodes'**
  String get mapShowAll;

  /// No description provided for @mapPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to add stops, in order. Up to {max}.'**
  String mapPlanHint(int max);

  /// No description provided for @mapPlanProgress.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max} stops • {distance}'**
  String mapPlanProgress(int count, int max, String distance);

  /// No description provided for @mapUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get mapUndo;

  /// No description provided for @mapShareRoute.
  ///
  /// In en, this message translates to:
  /// **'Share route'**
  String get mapShareRoute;

  /// No description provided for @mapRallyIntro.
  ///
  /// In en, this message translates to:
  /// **'Rally points are where everyone should meet. Drop one with a long-press and choose \"Rally point\". Routes are shared as numbered waypoints, so other Meshtastic apps see the stops too.'**
  String get mapRallyIntro;

  /// No description provided for @mapRallyPoints.
  ///
  /// In en, this message translates to:
  /// **'Rally points'**
  String get mapRallyPoints;

  /// No description provided for @mapNoneYet.
  ///
  /// In en, this message translates to:
  /// **'None yet.'**
  String get mapNoneYet;

  /// No description provided for @mapDistanceOfYou.
  ///
  /// In en, this message translates to:
  /// **'{distance} {direction} of you'**
  String mapDistanceOfYou(String distance, String direction);

  /// No description provided for @mapNoOwnPosition.
  ///
  /// In en, this message translates to:
  /// **'Your radio has no position yet'**
  String get mapNoOwnPosition;

  /// No description provided for @mapShowOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get mapShowOnMap;

  /// No description provided for @mapRoutes.
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get mapRoutes;

  /// No description provided for @mapStops.
  ///
  /// In en, this message translates to:
  /// **'{count} stops'**
  String mapStops(int count);

  /// No description provided for @mapStopsHeard.
  ///
  /// In en, this message translates to:
  /// **'{heard} of {count} stops heard'**
  String mapStopsHeard(int heard, int count);

  /// No description provided for @mapFromYou.
  ///
  /// In en, this message translates to:
  /// **'from you'**
  String get mapFromYou;

  /// No description provided for @mapFromNode.
  ///
  /// In en, this message translates to:
  /// **'from {name}'**
  String mapFromNode(String name);

  /// No description provided for @mapPlanRoute.
  ///
  /// In en, this message translates to:
  /// **'Plan a route'**
  String get mapPlanRoute;

  /// No description provided for @mapConnectForRoutes.
  ///
  /// In en, this message translates to:
  /// **'Connect a radio to share routes'**
  String get mapConnectForRoutes;

  /// No description provided for @mapRouteShared.
  ///
  /// In en, this message translates to:
  /// **'Route shared: {count} stops on channel 0.'**
  String mapRouteShared(int count);

  /// No description provided for @mapRouteStopped.
  ///
  /// In en, this message translates to:
  /// **'Route stopped after {sent} of {count} stops: {error}'**
  String mapRouteStopped(int sent, int count, String error);

  /// No description provided for @mapGpxExported.
  ///
  /// In en, this message translates to:
  /// **'Exported {waypoints} waypoints and {trails} trails as GPX.'**
  String mapGpxExported(int waypoints, int trails);

  /// No description provided for @mapGpxFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export GPX: {error}'**
  String mapGpxFailed(String error);

  /// No description provided for @mapWatchTrip.
  ///
  /// In en, this message translates to:
  /// **'Trip contacts'**
  String get mapWatchTrip;

  /// No description provided for @mapWatchFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get mapWatchFavorites;

  /// No description provided for @mapWatchAll.
  ///
  /// In en, this message translates to:
  /// **'All nodes'**
  String get mapWatchAll;

  /// No description provided for @mapAlertArrive.
  ///
  /// In en, this message translates to:
  /// **'arrive'**
  String get mapAlertArrive;

  /// No description provided for @mapAlertLeave.
  ///
  /// In en, this message translates to:
  /// **'leave'**
  String get mapAlertLeave;

  /// No description provided for @mapAlertBoth.
  ///
  /// In en, this message translates to:
  /// **'arrive or leave'**
  String get mapAlertBoth;

  /// No description provided for @mapZonesIntro.
  ///
  /// In en, this message translates to:
  /// **'Get a phone alert when someone arrives at or leaves a place, like camp or the trailhead. Alerts need the radio connected; nothing is sent over the mesh.'**
  String get mapZonesIntro;

  /// No description provided for @mapNoZones.
  ///
  /// In en, this message translates to:
  /// **'No zones yet.'**
  String get mapNoZones;

  /// No description provided for @mapZoneSummary.
  ///
  /// In en, this message translates to:
  /// **'{radius} radius • {watch} • alert when they {alert}'**
  String mapZoneSummary(String radius, String watch, String alert);

  /// No description provided for @mapDeleteZone.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}'**
  String mapDeleteZone(String name);

  /// No description provided for @mapAddZone.
  ///
  /// In en, this message translates to:
  /// **'Add zone at map center'**
  String get mapAddZone;

  /// No description provided for @mapTeamIntro.
  ///
  /// In en, this message translates to:
  /// **'Your trip contacts. Tap one to find them on the map.'**
  String get mapTeamIntro;

  /// No description provided for @mapNoTeam.
  ///
  /// In en, this message translates to:
  /// **'No trip contacts yet'**
  String get mapNoTeam;

  /// No description provided for @mapNoTeamHint.
  ///
  /// In en, this message translates to:
  /// **'Add up to 6 people on HOME → Trip. They show here and stand out on the map.'**
  String get mapNoTeamHint;

  /// No description provided for @mapFreshOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get mapFreshOk;

  /// No description provided for @mapFreshQuiet.
  ///
  /// In en, this message translates to:
  /// **'QUIET'**
  String get mapFreshQuiet;

  /// No description provided for @mapFreshLost.
  ///
  /// In en, this message translates to:
  /// **'LOST'**
  String get mapFreshLost;

  /// No description provided for @mapConnectForWaypoints.
  ///
  /// In en, this message translates to:
  /// **'Connect a radio to share waypoints.'**
  String get mapConnectForWaypoints;

  /// No description provided for @mapWaypointShared.
  ///
  /// In en, this message translates to:
  /// **'Waypoint \"{name}\" shared on channel 0.'**
  String mapWaypointShared(String name);

  /// No description provided for @mapWaypointFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not share waypoint: {error}'**
  String mapWaypointFailed(String error);

  /// No description provided for @mapNeverExpires.
  ///
  /// In en, this message translates to:
  /// **'Never expires'**
  String get mapNeverExpires;

  /// No description provided for @mapExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires {time}'**
  String mapExpires(String time);

  /// No description provided for @mapSharedBy.
  ///
  /// In en, this message translates to:
  /// **'Shared by {name}'**
  String mapSharedBy(String name);

  /// No description provided for @mapLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked to its creator'**
  String get mapLocked;

  /// No description provided for @mapDeleteEveryone.
  ///
  /// In en, this message translates to:
  /// **'Delete for everyone'**
  String get mapDeleteEveryone;

  /// No description provided for @mapDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted \"{name}\".'**
  String mapDeleted(String name);

  /// No description provided for @mapDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete: {error}'**
  String mapDeleteFailed(String error);

  /// No description provided for @mapAddZoneHere.
  ///
  /// In en, this message translates to:
  /// **'Add zone here'**
  String get mapAddZoneHere;

  /// No description provided for @mapUnknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get mapUnknown;

  /// No description provided for @mapFromThisRadio.
  ///
  /// In en, this message translates to:
  /// **'{distance} from this radio'**
  String mapFromThisRadio(String distance);

  /// No description provided for @mapPositionHeard.
  ///
  /// In en, this message translates to:
  /// **'Position: {position} • Heard: {heard}'**
  String mapPositionHeard(String position, String heard);

  /// No description provided for @mapDirect.
  ///
  /// In en, this message translates to:
  /// **'direct'**
  String get mapDirect;

  /// No description provided for @mapBatteryExternal.
  ///
  /// In en, this message translates to:
  /// **'Battery: external power'**
  String get mapBatteryExternal;

  /// No description provided for @mapBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery: {level}%'**
  String mapBattery(int level);

  /// No description provided for @mapOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get mapOpenDetails;

  /// No description provided for @mapThisRadioSuffix.
  ///
  /// In en, this message translates to:
  /// **', this radio'**
  String get mapThisRadioSuffix;

  /// No description provided for @mapTripContactSuffix.
  ///
  /// In en, this message translates to:
  /// **', trip contact, {summary}'**
  String mapTripContactSuffix(String summary);

  /// No description provided for @mapRallyPoint.
  ///
  /// In en, this message translates to:
  /// **'Rally point'**
  String get mapRallyPoint;

  /// No description provided for @mapWaypoint.
  ///
  /// In en, this message translates to:
  /// **'Waypoint'**
  String get mapWaypoint;

  /// No description provided for @mapExpireHour.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get mapExpireHour;

  /// No description provided for @mapExpireDay.
  ///
  /// In en, this message translates to:
  /// **'1 day'**
  String get mapExpireDay;

  /// No description provided for @mapExpireWeek.
  ///
  /// In en, this message translates to:
  /// **'1 week'**
  String get mapExpireWeek;

  /// No description provided for @mapExpireNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get mapExpireNever;

  /// No description provided for @mapNewWaypoint.
  ///
  /// In en, this message translates to:
  /// **'New waypoint'**
  String get mapNewWaypoint;

  /// No description provided for @mapName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get mapName;

  /// No description provided for @mapDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get mapDescription;

  /// No description provided for @mapRallySub.
  ///
  /// In en, this message translates to:
  /// **'Where everyone should meet'**
  String get mapRallySub;

  /// No description provided for @mapExpiresAfter.
  ///
  /// In en, this message translates to:
  /// **'Expires after'**
  String get mapExpiresAfter;

  /// No description provided for @mapOnlyMe.
  ///
  /// In en, this message translates to:
  /// **'Only I can edit or delete'**
  String get mapOnlyMe;

  /// No description provided for @mapSharedChannel0.
  ///
  /// In en, this message translates to:
  /// **'Shared with everyone on channel 0.'**
  String get mapSharedChannel0;

  /// No description provided for @mapShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get mapShare;

  /// No description provided for @mapNewZone.
  ///
  /// In en, this message translates to:
  /// **'New zone'**
  String get mapNewZone;

  /// No description provided for @mapCenteredOn.
  ///
  /// In en, this message translates to:
  /// **'Centered on {lat}, {lon}'**
  String mapCenteredOn(String lat, String lon);

  /// No description provided for @mapZoneName.
  ///
  /// In en, this message translates to:
  /// **'Name, e.g. Camp'**
  String get mapZoneName;

  /// No description provided for @mapRadius.
  ///
  /// In en, this message translates to:
  /// **'Radius'**
  String get mapRadius;

  /// No description provided for @mapWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get mapWatch;

  /// No description provided for @mapAlertWhen.
  ///
  /// In en, this message translates to:
  /// **'Alert when they'**
  String get mapAlertWhen;

  /// No description provided for @mapAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get mapAdd;

  /// No description provided for @mapRouteName.
  ///
  /// In en, this message translates to:
  /// **'Route name'**
  String get mapRouteName;

  /// No description provided for @mapRouteSends.
  ///
  /// In en, this message translates to:
  /// **'Sends {count} waypoints on channel 0, about 3 seconds apart. They expire after a day.'**
  String mapRouteSends(int count);

  /// No description provided for @mapShowHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Show coverage heatmap'**
  String get mapShowHeatmap;

  /// No description provided for @mapHideHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Hide coverage heatmap'**
  String get mapHideHeatmap;

  /// No description provided for @mapHeatmapEmpty.
  ///
  /// In en, this message translates to:
  /// **'No coverage readings yet. Turn on Record coverage in Field records.'**
  String get mapHeatmapEmpty;

  /// No description provided for @mapHeatmapSummary.
  ///
  /// In en, this message translates to:
  /// **'Coverage: {readings} readings. Numbers are average SNR in dB.'**
  String mapHeatmapSummary(int readings);

  /// No description provided for @mapHeatStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get mapHeatStrong;

  /// No description provided for @mapHeatFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get mapHeatFair;

  /// No description provided for @mapHeatWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get mapHeatWeak;

  /// No description provided for @mapShowRemembered.
  ///
  /// In en, this message translates to:
  /// **'Show remembered nodes'**
  String get mapShowRemembered;

  /// No description provided for @mapHideRemembered.
  ///
  /// In en, this message translates to:
  /// **'Hide remembered nodes'**
  String get mapHideRemembered;

  /// No description provided for @mapRememberedNone.
  ///
  /// In en, this message translates to:
  /// **'No remembered nodes with a saved position.'**
  String get mapRememberedNone;

  /// No description provided for @mapRememberedPin.
  ///
  /// In en, this message translates to:
  /// **'{name}, remembered, last seen {when}'**
  String mapRememberedPin(String name, String when);

  /// No description provided for @mapRememberedNote.
  ///
  /// In en, this message translates to:
  /// **'Your radio no longer lists this node. This is where it last reported.'**
  String get mapRememberedNote;

  /// No description provided for @mapLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen {when}'**
  String mapLastSeen(String when);

  /// No description provided for @lockTitle.
  ///
  /// In en, this message translates to:
  /// **'NOTORYX Connect is locked'**
  String get lockTitle;

  /// No description provided for @lockBody.
  ///
  /// In en, this message translates to:
  /// **'Your radio stays connected while the app is locked.'**
  String get lockBody;

  /// No description provided for @lockUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get lockUnlock;

  /// No description provided for @lockReason.
  ///
  /// In en, this message translates to:
  /// **'Unlock NOTORYX Connect'**
  String get lockReason;

  /// No description provided for @takTitle.
  ///
  /// In en, this message translates to:
  /// **'ATAK feed'**
  String get takTitle;

  /// No description provided for @toolsTakSub.
  ///
  /// In en, this message translates to:
  /// **'Swap positions with ATAK on this phone'**
  String get toolsTakSub;

  /// No description provided for @takIntro.
  ///
  /// In en, this message translates to:
  /// **'Sends the position of each mesh node to ATAK on this phone, once every 30 seconds. Nothing leaves the phone, and nothing goes out over the mesh.'**
  String get takIntro;

  /// No description provided for @takSwitch.
  ///
  /// In en, this message translates to:
  /// **'Send mesh positions to ATAK'**
  String get takSwitch;

  /// No description provided for @takConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Share mesh positions with ATAK?'**
  String get takConsentTitle;

  /// No description provided for @takConsentBody.
  ///
  /// In en, this message translates to:
  /// **'The name and last position of every mesh node you can see are sent to UDP port {port} on this phone every 30 seconds, until you turn this off. ATAK picks them up, but any other app on this phone listening on that port can read them too. Nothing is sent over the mesh or off the phone.'**
  String takConsentBody(int port);

  /// No description provided for @takConsentAccept.
  ///
  /// In en, this message translates to:
  /// **'Share with ATAK'**
  String get takConsentAccept;

  /// No description provided for @takPort.
  ///
  /// In en, this message translates to:
  /// **'UDP port'**
  String get takPort;

  /// No description provided for @takBadPort.
  ///
  /// In en, this message translates to:
  /// **'Use a number from 1024 to 65535.'**
  String get takBadPort;

  /// No description provided for @takStatus.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Sending {count} node} other{Sending {count} nodes}}'**
  String takStatus(int count);

  /// No description provided for @takProblem.
  ///
  /// In en, this message translates to:
  /// **'Could not send: {error}'**
  String takProblem(String error);

  /// No description provided for @takHowTo.
  ///
  /// In en, this message translates to:
  /// **'In ATAK, open Settings, then Network Preferences, then Manage Inputs, and add a UDP input on this port. Nodes with no position in the last hour are left out.'**
  String get takHowTo;

  /// No description provided for @takModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Send mode'**
  String get takModeLabel;

  /// No description provided for @takModePhone.
  ///
  /// In en, this message translates to:
  /// **'This phone'**
  String get takModePhone;

  /// No description provided for @takModeNetwork.
  ///
  /// In en, this message translates to:
  /// **'Local network'**
  String get takModeNetwork;

  /// No description provided for @takLanConsentBody.
  ///
  /// In en, this message translates to:
  /// **'The name and last position of every mesh node you can see are sent every 30 seconds to UDP multicast group 239.2.3.1 port {port} on your local Wi-Fi network. Any device on the same network running ATAK will receive them. Turn this off to stop sharing.'**
  String takLanConsentBody(int port);

  /// No description provided for @takLanHowTo.
  ///
  /// In en, this message translates to:
  /// **'In ATAK, open Settings, then Network Preferences, then Manage Inputs, and add a UDP Multicast input on group 239.2.3.1 and this port. Port 6969 is the standard ATAK SA multicast port. Nodes with no position in the last hour are left out.'**
  String get takLanHowTo;

  /// No description provided for @ndFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed: {error}'**
  String ndFailed(String error);

  /// No description provided for @ndSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Send failed: {error}'**
  String ndSendFailed(String error);

  /// No description provided for @ndFieldNote.
  ///
  /// In en, this message translates to:
  /// **'Field note'**
  String get ndFieldNote;

  /// No description provided for @ndRemoveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove favorite'**
  String get ndRemoveFavorite;

  /// No description provided for @ndAddFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add favorite'**
  String get ndAddFavorite;

  /// No description provided for @ndShortName.
  ///
  /// In en, this message translates to:
  /// **'Short name'**
  String get ndShortName;

  /// No description provided for @ndHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get ndHardware;

  /// No description provided for @ndThisRadio.
  ///
  /// In en, this message translates to:
  /// **'This radio'**
  String get ndThisRadio;

  /// No description provided for @ndYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get ndYes;

  /// No description provided for @ndLastHeard.
  ///
  /// In en, this message translates to:
  /// **'Last heard'**
  String get ndLastHeard;

  /// No description provided for @ndSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get ndSignal;

  /// No description provided for @ndHopsAway.
  ///
  /// In en, this message translates to:
  /// **'Hops away'**
  String get ndHopsAway;

  /// No description provided for @ndDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get ndDirect;

  /// No description provided for @ndBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get ndBattery;

  /// No description provided for @ndExternalPower.
  ///
  /// In en, this message translates to:
  /// **'External power'**
  String get ndExternalPower;

  /// No description provided for @ndVoltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get ndVoltage;

  /// No description provided for @ndChannelUse.
  ///
  /// In en, this message translates to:
  /// **'Channel use'**
  String get ndChannelUse;

  /// No description provided for @ndPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get ndPosition;

  /// No description provided for @ndAltitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get ndAltitude;

  /// No description provided for @ndPositionAge.
  ///
  /// In en, this message translates to:
  /// **'Position age'**
  String get ndPositionAge;

  /// No description provided for @ndDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get ndDistance;

  /// No description provided for @ndEncounters.
  ///
  /// In en, this message translates to:
  /// **'Encounters'**
  String get ndEncounters;

  /// No description provided for @ndTraceroute.
  ///
  /// In en, this message translates to:
  /// **'Traceroute'**
  String get ndTraceroute;

  /// No description provided for @ndRequestPosition.
  ///
  /// In en, this message translates to:
  /// **'Request position'**
  String get ndRequestPosition;

  /// No description provided for @ndPositionRequested.
  ///
  /// In en, this message translates to:
  /// **'Position requested. It updates when the node replies.'**
  String get ndPositionRequested;

  /// No description provided for @ndRequestTelemetry.
  ///
  /// In en, this message translates to:
  /// **'Request telemetry'**
  String get ndRequestTelemetry;

  /// No description provided for @ndTelemetryRequested.
  ///
  /// In en, this message translates to:
  /// **'Telemetry requested. It updates when the node replies.'**
  String get ndTelemetryRequested;

  /// No description provided for @ndRemoteAdmin.
  ///
  /// In en, this message translates to:
  /// **'Remote admin'**
  String get ndRemoteAdmin;

  /// No description provided for @ndRequestSensors.
  ///
  /// In en, this message translates to:
  /// **'Request sensors'**
  String get ndRequestSensors;

  /// No description provided for @ndSensorsRequested.
  ///
  /// In en, this message translates to:
  /// **'Sensor readings requested. Nodes without sensors don\'t answer.'**
  String get ndSensorsRequested;

  /// No description provided for @ndMute.
  ///
  /// In en, this message translates to:
  /// **'Mute notifications'**
  String get ndMute;

  /// No description provided for @ndMuteSub.
  ///
  /// In en, this message translates to:
  /// **'Messages still show; no alerts or read-aloud'**
  String get ndMuteSub;

  /// No description provided for @ndIgnore.
  ///
  /// In en, this message translates to:
  /// **'Ignore this node'**
  String get ndIgnore;

  /// No description provided for @ndIgnoreSub.
  ///
  /// In en, this message translates to:
  /// **'Hidden from nodes, map and chats; never notifies or gets bot replies. Undo here or in Settings.'**
  String get ndIgnoreSub;

  /// No description provided for @ndAddNote.
  ///
  /// In en, this message translates to:
  /// **'Tap to add a note'**
  String get ndAddNote;

  /// No description provided for @ndDirectMessages.
  ///
  /// In en, this message translates to:
  /// **'Direct messages'**
  String get ndDirectMessages;

  /// No description provided for @ndNoDirect.
  ///
  /// In en, this message translates to:
  /// **'No direct messages with this node yet.'**
  String get ndNoDirect;

  /// No description provided for @ndDirectMessage.
  ///
  /// In en, this message translates to:
  /// **'Direct message'**
  String get ndDirectMessage;

  /// No description provided for @ndSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get ndSend;

  /// No description provided for @ndRadioLinks.
  ///
  /// In en, this message translates to:
  /// **'Direct radio links'**
  String get ndRadioLinks;

  /// No description provided for @ndNoNeighbors.
  ///
  /// In en, this message translates to:
  /// **'No neighbor reports yet. Nodes share these when the Neighbor Info module is enabled (Settings → Change radio settings → Neighborinfo).'**
  String get ndNoNeighbors;

  /// No description provided for @ndHears.
  ///
  /// In en, this message translates to:
  /// **'Hears directly ({count}):'**
  String ndHears(int count);

  /// No description provided for @ndNoneReported.
  ///
  /// In en, this message translates to:
  /// **'  No neighbors reported'**
  String get ndNoneReported;

  /// No description provided for @ndHeardBy.
  ///
  /// In en, this message translates to:
  /// **'Heard directly by ({count}):'**
  String ndHeardBy(int count);

  /// No description provided for @ndTrustQ.
  ///
  /// In en, this message translates to:
  /// **'Trust the new key?'**
  String get ndTrustQ;

  /// No description provided for @ndTrustBody.
  ///
  /// In en, this message translates to:
  /// **'Only do this if you have checked with {name}\'s owner that they reset or replaced their radio. If not, someone else may be pretending to be this node.'**
  String ndTrustBody(String name);

  /// No description provided for @ndTrust.
  ///
  /// In en, this message translates to:
  /// **'Trust new key'**
  String get ndTrust;

  /// No description provided for @ndKeyChanged.
  ///
  /// In en, this message translates to:
  /// **'Security key changed'**
  String get ndKeyChanged;

  /// No description provided for @ndKeyChangedBody.
  ///
  /// In en, this message translates to:
  /// **'This node now shows a different key ({newCode}) from the one first seen ({oldCode}). Its radio may have been reset or replaced, or someone may be impersonating it. Check with its owner before sending private messages.'**
  String ndKeyChangedBody(String newCode, String oldCode);

  /// No description provided for @ndSecurityKey.
  ///
  /// In en, this message translates to:
  /// **'Security key'**
  String get ndSecurityKey;

  /// No description provided for @ndKeyNotShared.
  ///
  /// In en, this message translates to:
  /// **'Not shared yet. Nodes on firmware 2.5 or newer share a key for private direct messages.'**
  String get ndKeyNotShared;

  /// No description provided for @ndSafetyCode.
  ///
  /// In en, this message translates to:
  /// **'Safety code {code}\nCompare this with the owner\'s radio to be sure it\'s them.'**
  String ndSafetyCode(String code);

  /// No description provided for @homeNodeIdMigrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Node ID changed after firmware upgrade'**
  String get homeNodeIdMigrationTitle;

  /// No description provided for @homeNodeIdMigrationBody.
  ///
  /// In en, this message translates to:
  /// **'Firmware 2.8 assigns node IDs from your radio\'s encryption key instead of randomly. Your contacts may need to rediscover you on the mesh.'**
  String get homeNodeIdMigrationBody;

  /// No description provided for @homeNodeIdMigrationAction.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get homeNodeIdMigrationAction;

  /// No description provided for @homeFirmwareTitle.
  ///
  /// In en, this message translates to:
  /// **'Radio firmware update suggested'**
  String get homeFirmwareTitle;

  /// No description provided for @homeCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get homeCheckIn;

  /// No description provided for @homeEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get homeEmergency;

  /// No description provided for @homeSosHint.
  ///
  /// In en, this message translates to:
  /// **'Hold for 2 seconds. It goes to your trip contacts, and repeats every 5 minutes until someone replies.'**
  String get homeSosHint;

  /// No description provided for @homeSosHintChannel.
  ///
  /// In en, this message translates to:
  /// **'Hold for 2 seconds. It goes to your trip contacts and channel {channel}, and repeats every 5 minutes until someone replies.'**
  String homeSosHintChannel(int channel);

  /// No description provided for @homeNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Sent or queued does not mean received. Confirm with a reply or a call.'**
  String get homeNotReceived;

  /// No description provided for @homeConnected.
  ///
  /// In en, this message translates to:
  /// **'Radio connected'**
  String get homeConnected;

  /// No description provided for @homeNotConnected.
  ///
  /// In en, this message translates to:
  /// **'No radio connected'**
  String get homeNotConnected;

  /// No description provided for @homeYourRadio.
  ///
  /// In en, this message translates to:
  /// **'Your radio'**
  String get homeYourRadio;

  /// No description provided for @homeConnectHint.
  ///
  /// In en, this message translates to:
  /// **'Connect to check in, send an SOS and see the mesh.'**
  String get homeConnectHint;

  /// No description provided for @homeNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get homeNodes;

  /// No description provided for @homeBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get homeBattery;

  /// No description provided for @homeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get homeUnknown;

  /// No description provided for @homePluggedIn.
  ///
  /// In en, this message translates to:
  /// **'Plugged in'**
  String get homePluggedIn;

  /// No description provided for @homeConnectRadio.
  ///
  /// In en, this message translates to:
  /// **'Connect radio'**
  String get homeConnectRadio;

  /// No description provided for @homeTryDemo.
  ///
  /// In en, this message translates to:
  /// **'Try the demo'**
  String get homeTryDemo;

  /// No description provided for @homeTripRunning.
  ///
  /// In en, this message translates to:
  /// **'Trip running'**
  String get homeTripRunning;

  /// No description provided for @homeTripNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Trip not started'**
  String get homeTripNotStarted;

  /// No description provided for @homeContacts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} contact} other{{count} contacts}}'**
  String homeContacts(int count);

  /// No description provided for @homeTripNamed.
  ///
  /// In en, this message translates to:
  /// **'Trip: {name}'**
  String homeTripNamed(String name);

  /// No description provided for @homePlanTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan your trip'**
  String get homePlanTrip;

  /// No description provided for @homeOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue: {names}'**
  String homeOverdue(String names);

  /// No description provided for @homeCheckInLabel.
  ///
  /// In en, this message translates to:
  /// **'Check in: {label}'**
  String homeCheckInLabel(String label);

  /// No description provided for @homeDelivered.
  ///
  /// In en, this message translates to:
  /// **'{label} at {time}: delivered to {delivered} of {total}'**
  String homeDelivered(String label, String time, int delivered, int total);

  /// No description provided for @homeNotDelivered.
  ///
  /// In en, this message translates to:
  /// **'not delivered to {names}'**
  String homeNotDelivered(String names);

  /// No description provided for @homeWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting'**
  String homeWaiting(int count);

  /// No description provided for @homeDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get homeDetails;

  /// No description provided for @homeResend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get homeResend;

  /// No description provided for @homeSendSosQ.
  ///
  /// In en, this message translates to:
  /// **'Send SOS?'**
  String get homeSendSosQ;

  /// No description provided for @homeSosRepeats.
  ///
  /// In en, this message translates to:
  /// **'Your SOS repeats every 5 minutes until someone replies or you stop it.'**
  String get homeSosRepeats;

  /// No description provided for @homeSendSos.
  ///
  /// In en, this message translates to:
  /// **'Send SOS'**
  String get homeSendSos;

  /// No description provided for @homeHoldSos.
  ///
  /// In en, this message translates to:
  /// **'Hold for SOS'**
  String get homeHoldSos;

  /// No description provided for @homeSosReplied.
  ///
  /// In en, this message translates to:
  /// **'{name} replied. Repeats stopped.'**
  String homeSosReplied(String name);

  /// No description provided for @homeSosNext.
  ///
  /// In en, this message translates to:
  /// **'Sent {sends} of {max}. Next at {time}.'**
  String homeSosNext(int sends, int max, String time);

  /// No description provided for @homeSosBusy.
  ///
  /// In en, this message translates to:
  /// **' The channel is busy, so repeats are spaced out to get through.'**
  String get homeSosBusy;

  /// No description provided for @homeSosDone.
  ///
  /// In en, this message translates to:
  /// **'Sent {max} times. Repeats finished; the SOS stays shown until you stop it.'**
  String homeSosDone(int max);

  /// No description provided for @homeSosActive.
  ///
  /// In en, this message translates to:
  /// **'SOS active'**
  String get homeSosActive;

  /// No description provided for @homeImSafe.
  ///
  /// In en, this message translates to:
  /// **'I\'m safe'**
  String get homeImSafe;

  /// No description provided for @homeStopNoMessage.
  ///
  /// In en, this message translates to:
  /// **'Stop without message'**
  String get homeStopNoMessage;

  /// No description provided for @frTitle.
  ///
  /// In en, this message translates to:
  /// **'Field records'**
  String get frTitle;

  /// No description provided for @frTplAssistance.
  ///
  /// In en, this message translates to:
  /// **'Assistance'**
  String get frTplAssistance;

  /// No description provided for @frTplCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get frTplCheckIn;

  /// No description provided for @frTplAllClear.
  ///
  /// In en, this message translates to:
  /// **'All clear'**
  String get frTplAllClear;

  /// No description provided for @frTooLong.
  ///
  /// In en, this message translates to:
  /// **'Enter a message of 1–220 UTF-8 bytes.'**
  String get frTooLong;

  /// No description provided for @frBroadcastQ.
  ///
  /// In en, this message translates to:
  /// **'Broadcast to channel {channel}?'**
  String frBroadcastQ(int channel);

  /// No description provided for @frNoProof.
  ///
  /// In en, this message translates to:
  /// **'Sending does not prove reception. Confirm with a reply or voice contact.'**
  String get frNoProof;

  /// No description provided for @frSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get frSendMessage;

  /// No description provided for @frChanged.
  ///
  /// In en, this message translates to:
  /// **'Radio or channel changed. Reconnect and review the message.'**
  String get frChanged;

  /// No description provided for @frSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted to the radio. Check Chats for transmission status and replies.'**
  String get frSubmitted;

  /// No description provided for @frIncidentLog.
  ///
  /// In en, this message translates to:
  /// **'Incident log'**
  String get frIncidentLog;

  /// No description provided for @frIncidentLogSub.
  ///
  /// In en, this message translates to:
  /// **'Private notes saved on this phone'**
  String get frIncidentLogSub;

  /// No description provided for @frIncidentField.
  ///
  /// In en, this message translates to:
  /// **'Incident or observation'**
  String get frIncidentField;

  /// No description provided for @frIncidentSaved.
  ///
  /// In en, this message translates to:
  /// **'Incident saved.'**
  String get frIncidentSaved;

  /// No description provided for @frSaveIncident.
  ///
  /// In en, this message translates to:
  /// **'Save incident'**
  String get frSaveIncident;

  /// No description provided for @frIncidentCopied.
  ///
  /// In en, this message translates to:
  /// **'Incident CSV copied. Paste into a file or spreadsheet.'**
  String get frIncidentCopied;

  /// No description provided for @frCopyIncident.
  ///
  /// In en, this message translates to:
  /// **'Copy incident CSV'**
  String get frCopyIncident;

  /// No description provided for @frRadioOf.
  ///
  /// In en, this message translates to:
  /// **'{time} • Radio {radio}'**
  String frRadioOf(String time, String radio);

  /// No description provided for @frUnassigned.
  ///
  /// In en, this message translates to:
  /// **'unassigned'**
  String get frUnassigned;

  /// No description provided for @frRemoveIncident.
  ///
  /// In en, this message translates to:
  /// **'Remove incident'**
  String get frRemoveIncident;

  /// No description provided for @frRemoveIncidentQ.
  ///
  /// In en, this message translates to:
  /// **'Remove this incident?'**
  String get frRemoveIncidentQ;

  /// No description provided for @frKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get frKeep;

  /// No description provided for @frRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get frRemove;

  /// No description provided for @frIncidentRemoved.
  ///
  /// In en, this message translates to:
  /// **'Incident removed.'**
  String get frIncidentRemoved;

  /// No description provided for @frTemplates.
  ///
  /// In en, this message translates to:
  /// **'Emergency & check-in templates'**
  String get frTemplates;

  /// No description provided for @frTemplatesSub.
  ///
  /// In en, this message translates to:
  /// **'Edit details, choose a channel, then review before sending'**
  String get frTemplatesSub;

  /// No description provided for @frMessageField.
  ///
  /// In en, this message translates to:
  /// **'Message — replace the blank details'**
  String get frMessageField;

  /// No description provided for @frBroadcastChannel.
  ///
  /// In en, this message translates to:
  /// **'Broadcast channel'**
  String get frBroadcastChannel;

  /// No description provided for @frChannelItem.
  ///
  /// In en, this message translates to:
  /// **'Channel {index} • {name}'**
  String frChannelItem(int index, String name);

  /// No description provided for @frReview.
  ///
  /// In en, this message translates to:
  /// **'Review message'**
  String get frReview;

  /// No description provided for @frNotEmergency.
  ///
  /// In en, this message translates to:
  /// **'A template is ordinary mesh text. It does not contact emergency services.'**
  String get frNotEmergency;

  /// No description provided for @frCoverage.
  ///
  /// In en, this message translates to:
  /// **'Coverage history'**
  String get frCoverage;

  /// No description provided for @frCoverageSub.
  ///
  /// In en, this message translates to:
  /// **'Receiver location with received RF signal • local recording only'**
  String get frCoverageSub;

  /// No description provided for @frRecord.
  ///
  /// In en, this message translates to:
  /// **'Record coverage'**
  String get frRecord;

  /// No description provided for @frRecordSub.
  ///
  /// In en, this message translates to:
  /// **'Requests phone GPS. Keeps recording with the screen off while a notification shows. Stops on disconnect. Does not send your location.'**
  String get frRecordSub;

  /// No description provided for @frRecordOn.
  ///
  /// In en, this message translates to:
  /// **'Coverage recorder enabled; waiting for a fresh accurate GPS fix and RF packets.'**
  String get frRecordOn;

  /// No description provided for @frRecordOff.
  ///
  /// In en, this message translates to:
  /// **'Coverage recorder stopped.'**
  String get frRecordOff;

  /// No description provided for @frReadings.
  ///
  /// In en, this message translates to:
  /// **'{count} readings • up to 100,000 kept; the oldest drives are removed first'**
  String frReadings(int count);

  /// No description provided for @frCoverageCopied.
  ///
  /// In en, this message translates to:
  /// **'Coverage CSV copied. Paste into a file or spreadsheet.'**
  String get frCoverageCopied;

  /// No description provided for @frCopyCoverage.
  ///
  /// In en, this message translates to:
  /// **'Copy coverage CSV'**
  String get frCopyCoverage;

  /// No description provided for @frBot.
  ///
  /// In en, this message translates to:
  /// **'Bot safeguards & quiet hours'**
  String get frBot;

  /// No description provided for @frBotSub.
  ///
  /// In en, this message translates to:
  /// **'6 replies/hour • 30-second spacing • 5-minute per-node cooldown'**
  String get frBotSub;

  /// No description provided for @frBotEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable Bot Mode in Chats for this session.'**
  String get frBotEnable;

  /// No description provided for @frBotRules.
  ///
  /// In en, this message translates to:
  /// **'Only fresh messages on the selected channel qualify. Replays and bot replies (NOTORYX: or Bastion:) are ignored. Quiet hours use this phone’s local time.'**
  String get frBotRules;

  /// No description provided for @frQuiet.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get frQuiet;

  /// No description provided for @frQuietStart.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours start'**
  String get frQuietStart;

  /// No description provided for @frQuietEnd.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours end'**
  String get frQuietEnd;

  /// No description provided for @frBotChannel.
  ///
  /// In en, this message translates to:
  /// **'Bot channel slot'**
  String get frBotChannel;

  /// No description provided for @frChannelN.
  ///
  /// In en, this message translates to:
  /// **'Channel {index}'**
  String frChannelN(int index);

  /// No description provided for @frBytes.
  ///
  /// In en, this message translates to:
  /// **'{bytes} of {max} bytes. Blank lines are left out.'**
  String frBytes(int bytes, int max);

  /// No description provided for @frBytesOver.
  ///
  /// In en, this message translates to:
  /// **'{bytes} of {max} bytes. Too long to send: shorten a field.'**
  String frBytesOver(int bytes, int max);

  /// No description provided for @frUseReport.
  ///
  /// In en, this message translates to:
  /// **'Use report'**
  String get frUseReport;

  /// No description provided for @rsTitle.
  ///
  /// In en, this message translates to:
  /// **'Radio settings'**
  String get rsTitle;

  /// No description provided for @rsNotReady.
  ///
  /// In en, this message translates to:
  /// **'Radio not ready'**
  String get rsNotReady;

  /// No description provided for @rsNotReadySub.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio and wait for READY to change settings.'**
  String get rsNotReadySub;

  /// No description provided for @rsAvailability.
  ///
  /// In en, this message translates to:
  /// **'Settings availability'**
  String get rsAvailability;

  /// No description provided for @rsAvailabilitySub.
  ///
  /// In en, this message translates to:
  /// **'Check reads before editing. Missing startup settings do not prove a module is unsupported. Results reset on reconnect.'**
  String get rsAvailabilitySub;

  /// No description provided for @rsStopChecking.
  ///
  /// In en, this message translates to:
  /// **'Stop checking'**
  String get rsStopChecking;

  /// No description provided for @rsOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get rsOwner;

  /// No description provided for @rsOwnerSub.
  ///
  /// In en, this message translates to:
  /// **'Long and short node names'**
  String get rsOwnerSub;

  /// No description provided for @rsLoraSub.
  ///
  /// In en, this message translates to:
  /// **'Region, modem preset, hop limit, transmit'**
  String get rsLoraSub;

  /// No description provided for @rsChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get rsChannels;

  /// No description provided for @rsChannelsSub.
  ///
  /// In en, this message translates to:
  /// **'Names, roles and encryption keys'**
  String get rsChannelsSub;

  /// No description provided for @rsDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get rsDevice;

  /// No description provided for @rsDeviceSub.
  ///
  /// In en, this message translates to:
  /// **'Device role and rebroadcast mode'**
  String get rsDeviceSub;

  /// No description provided for @rsPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get rsPosition;

  /// No description provided for @rsPositionSub.
  ///
  /// In en, this message translates to:
  /// **'Broadcast interval, GPS mode, smart position'**
  String get rsPositionSub;

  /// No description provided for @rsAllSettings.
  ///
  /// In en, this message translates to:
  /// **'All radio settings'**
  String get rsAllSettings;

  /// No description provided for @rsModules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get rsModules;

  /// No description provided for @rsRadioChanged.
  ///
  /// In en, this message translates to:
  /// **'Connected radio changed while loading. Retry the read.'**
  String get rsRadioChanged;

  /// No description provided for @rsSaveQ.
  ///
  /// In en, this message translates to:
  /// **'Save {section}?'**
  String rsSaveQ(String section);

  /// No description provided for @rsSaveWarning.
  ///
  /// In en, this message translates to:
  /// **'This writes the change to the connected radio. The radio may reboot and reconnect.'**
  String get rsSaveWarning;

  /// No description provided for @rsIdentityChanged.
  ///
  /// In en, this message translates to:
  /// **'Radio identity changed or is unavailable. Reload before saving.'**
  String get rsIdentityChanged;

  /// No description provided for @rsSaved.
  ///
  /// In en, this message translates to:
  /// **'{section} saved and verified from radio.'**
  String rsSaved(String section);

  /// No description provided for @rsNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Save not verified: {error}\nThe radio may have applied the change. Reload to inspect its current value; nothing will be resent automatically.'**
  String rsNotVerified(String error);

  /// No description provided for @rsSaveButton.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get rsSaveButton;

  /// No description provided for @rsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{section} settings are unavailable through this radio’s firmware API.'**
  String rsUnavailable(String section);

  /// No description provided for @rsReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read from the radio: {error}'**
  String rsReadFailed(String error);

  /// No description provided for @rsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get rsRetry;

  /// No description provided for @rsWaitingReconnect.
  ///
  /// In en, this message translates to:
  /// **'Waiting for reconnect and a fresh settings read…'**
  String get rsWaitingReconnect;

  /// No description provided for @rsReload.
  ///
  /// In en, this message translates to:
  /// **'Reload from radio'**
  String get rsReload;

  /// No description provided for @rsLongName.
  ///
  /// In en, this message translates to:
  /// **'Long name'**
  String get rsLongName;

  /// No description provided for @rsShortName.
  ///
  /// In en, this message translates to:
  /// **'Short name'**
  String get rsShortName;

  /// No description provided for @rsChooseRegion.
  ///
  /// In en, this message translates to:
  /// **'Choose a region before saving; the radio will not transmit without one.'**
  String get rsChooseRegion;

  /// No description provided for @rsCustomInvalid.
  ///
  /// In en, this message translates to:
  /// **'Custom settings require a positive bandwidth, spreading factor 5–12 and coding rate denominator 5–8. Check your radio’s supported values.'**
  String get rsCustomInvalid;

  /// No description provided for @rsRegionWarning.
  ///
  /// In en, this message translates to:
  /// **'Changing region or modem preset disconnects this radio from nodes that keep the old settings.'**
  String get rsRegionWarning;

  /// No description provided for @rsRegion.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get rsRegion;

  /// No description provided for @rsUsePreset.
  ///
  /// In en, this message translates to:
  /// **'Use modem preset'**
  String get rsUsePreset;

  /// No description provided for @rsModemPreset.
  ///
  /// In en, this message translates to:
  /// **'Modem preset'**
  String get rsModemPreset;

  /// No description provided for @rsBandwidth.
  ///
  /// In en, this message translates to:
  /// **'Bandwidth (kHz)'**
  String get rsBandwidth;

  /// No description provided for @rsSpreadFactor.
  ///
  /// In en, this message translates to:
  /// **'Spreading factor'**
  String get rsSpreadFactor;

  /// No description provided for @rsCodingRate.
  ///
  /// In en, this message translates to:
  /// **'Coding rate denominator (5–8)'**
  String get rsCodingRate;

  /// No description provided for @rsRxBoost.
  ///
  /// In en, this message translates to:
  /// **'RX boosted gain'**
  String get rsRxBoost;

  /// No description provided for @rsRxBoostSub.
  ///
  /// In en, this message translates to:
  /// **'Internal SX126x receiver gain; separate from external LNA'**
  String get rsRxBoostSub;

  /// No description provided for @rsLna.
  ///
  /// In en, this message translates to:
  /// **'External LNA'**
  String get rsLna;

  /// No description provided for @rsLnaReported.
  ///
  /// In en, this message translates to:
  /// **'External receive amplifier reported by this radio'**
  String get rsLnaReported;

  /// No description provided for @rsLnaNone.
  ///
  /// In en, this message translates to:
  /// **'This radio has not reported a controllable external LNA'**
  String get rsLnaNone;

  /// No description provided for @rsHopLimit.
  ///
  /// In en, this message translates to:
  /// **'Hop limit: {hops}'**
  String rsHopLimit(int hops);

  /// No description provided for @rsTransmit.
  ///
  /// In en, this message translates to:
  /// **'Transmit enabled'**
  String get rsTransmit;

  /// No description provided for @rsTransmitSub.
  ///
  /// In en, this message translates to:
  /// **'Off makes the radio receive-only'**
  String get rsTransmitSub;

  /// No description provided for @rsInfraWarning.
  ///
  /// In en, this message translates to:
  /// **'{role} is for fixed infrastructure with good coverage. On a handheld it wastes airtime and battery.'**
  String rsInfraWarning(String role);

  /// No description provided for @rsRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get rsRole;

  /// No description provided for @rsRebroadcast.
  ///
  /// In en, this message translates to:
  /// **'Rebroadcast mode'**
  String get rsRebroadcast;

  /// No description provided for @rsIntervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Broadcast interval must be 0 (firmware default) or at least 30 seconds.'**
  String get rsIntervalInvalid;

  /// No description provided for @rsGpsMode.
  ///
  /// In en, this message translates to:
  /// **'GPS mode'**
  String get rsGpsMode;

  /// No description provided for @rsInterval.
  ///
  /// In en, this message translates to:
  /// **'Broadcast interval (seconds, 0 = default)'**
  String get rsInterval;

  /// No description provided for @rsSmart.
  ///
  /// In en, this message translates to:
  /// **'Smart position broadcast'**
  String get rsSmart;

  /// No description provided for @rsSmartSub.
  ///
  /// In en, this message translates to:
  /// **'Send extra updates when the node moves'**
  String get rsSmartSub;

  /// No description provided for @rsFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed position'**
  String get rsFixed;

  /// No description provided for @rsFixedSub.
  ///
  /// In en, this message translates to:
  /// **'Report the last known position instead of GPS'**
  String get rsFixedSub;

  /// No description provided for @rsShareQr.
  ///
  /// In en, this message translates to:
  /// **'Share as QR code'**
  String get rsShareQr;

  /// No description provided for @rsImportLink.
  ///
  /// In en, this message translates to:
  /// **'Import channel link'**
  String get rsImportLink;

  /// No description provided for @rsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get rsDisabled;

  /// No description provided for @rsDefaultName.
  ///
  /// In en, this message translates to:
  /// **'(default name)'**
  String get rsDefaultName;

  /// No description provided for @rsChannelsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read channels: {error}'**
  String rsChannelsFailed(String error);

  /// No description provided for @rsNoEncryption.
  ///
  /// In en, this message translates to:
  /// **'No encryption'**
  String get rsNoEncryption;

  /// No description provided for @rsDefaultKey.
  ///
  /// In en, this message translates to:
  /// **'Default key'**
  String get rsDefaultKey;

  /// No description provided for @rsAes128.
  ///
  /// In en, this message translates to:
  /// **'AES-128 key'**
  String get rsAes128;

  /// No description provided for @rsAes256.
  ///
  /// In en, this message translates to:
  /// **'AES-256 key'**
  String get rsAes256;

  /// No description provided for @rsUnknownKey.
  ///
  /// In en, this message translates to:
  /// **'Unrecognized key'**
  String get rsUnknownKey;

  /// No description provided for @rsChannelN.
  ///
  /// In en, this message translates to:
  /// **'Channel {index}'**
  String rsChannelN(int index);

  /// No description provided for @rsKeyWarning.
  ///
  /// In en, this message translates to:
  /// **'The encryption key changes. Nodes without the new key can no longer read this channel. Share it from the channel QR code.'**
  String get rsKeyWarning;

  /// No description provided for @rsChannelName.
  ///
  /// In en, this message translates to:
  /// **'Name (blank uses the preset name)'**
  String get rsChannelName;

  /// No description provided for @rsEncryption.
  ///
  /// In en, this message translates to:
  /// **'Encryption: {key}'**
  String rsEncryption(String key);

  /// No description provided for @rsNewAes256.
  ///
  /// In en, this message translates to:
  /// **'New random AES-256'**
  String get rsNewAes256;

  /// No description provided for @rsGpsHidden.
  ///
  /// In en, this message translates to:
  /// **'GPS pins are hidden: {model} has its GPS wired by the maker, so they do nothing.'**
  String rsGpsHidden(String model);

  /// No description provided for @bcShareQ.
  ///
  /// In en, this message translates to:
  /// **'Share your primary channel?'**
  String get bcShareQ;

  /// No description provided for @bcShareBody.
  ///
  /// In en, this message translates to:
  /// **'The beacon will include your primary channel\'s name and key. Anyone in range can then join it and read its messages.'**
  String get bcShareBody;

  /// No description provided for @bcShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get bcShare;

  /// No description provided for @bcSent.
  ///
  /// In en, this message translates to:
  /// **'Beacon sent.'**
  String get bcSent;

  /// No description provided for @bcNotSent.
  ///
  /// In en, this message translates to:
  /// **'Beacon not sent: {error}'**
  String bcNotSent(String error);

  /// No description provided for @bcTitle.
  ///
  /// In en, this message translates to:
  /// **'Mesh beacons'**
  String get bcTitle;

  /// No description provided for @bcClear.
  ///
  /// In en, this message translates to:
  /// **'Clear heard beacons'**
  String get bcClear;

  /// No description provided for @bcIntro.
  ///
  /// In en, this message translates to:
  /// **'A beacon is a short broadcast that tells nearby radios a mesh is here, and can invite them to a channel. Radios on the newer Meshtastic firmware show it; NOTORYX Connect shows beacons it hears with any firmware.'**
  String get bcIntro;

  /// No description provided for @bcSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send a beacon'**
  String get bcSendTitle;

  /// No description provided for @bcMessage.
  ///
  /// In en, this message translates to:
  /// **'Beacon message'**
  String get bcMessage;

  /// No description provided for @bcMessageHelp.
  ///
  /// In en, this message translates to:
  /// **'Sent on your primary channel. At most one beacon an hour.'**
  String get bcMessageHelp;

  /// No description provided for @bcBytes.
  ///
  /// In en, this message translates to:
  /// **'{used}/{max} bytes'**
  String bcBytes(int used, int max);

  /// No description provided for @bcTooLong.
  ///
  /// In en, this message translates to:
  /// **'Too long'**
  String get bcTooLong;

  /// No description provided for @bcAddLocationNone.
  ///
  /// In en, this message translates to:
  /// **'Add my location (no position yet)'**
  String get bcAddLocationNone;

  /// No description provided for @bcAddLocation.
  ///
  /// In en, this message translates to:
  /// **'Add my location as a Plus Code'**
  String get bcAddLocation;

  /// No description provided for @bcInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite to my primary channel'**
  String get bcInvite;

  /// No description provided for @bcInviteSub.
  ///
  /// In en, this message translates to:
  /// **'Includes the channel name and key, and your region and preset'**
  String get bcInviteSub;

  /// No description provided for @bcSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get bcSending;

  /// No description provided for @bcSend.
  ///
  /// In en, this message translates to:
  /// **'Send beacon'**
  String get bcSend;

  /// No description provided for @bcConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to send a beacon.'**
  String get bcConnect;

  /// No description provided for @bcNext.
  ///
  /// In en, this message translates to:
  /// **'Next beacon can be sent at {time}.'**
  String bcNext(String time);

  /// No description provided for @bcHeard.
  ///
  /// In en, this message translates to:
  /// **'Heard beacons'**
  String get bcHeard;

  /// No description provided for @bcNoneHeard.
  ///
  /// In en, this message translates to:
  /// **'No beacons heard yet'**
  String get bcNoneHeard;

  /// No description provided for @bcNoneHeardSub.
  ///
  /// In en, this message translates to:
  /// **'Beacons from radios in range on your channels appear here.'**
  String get bcNoneHeardSub;

  /// No description provided for @bcFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String bcFrom(String name);

  /// No description provided for @bcHeardAt.
  ///
  /// In en, this message translates to:
  /// **'heard {time}'**
  String bcHeardAt(String time);

  /// No description provided for @bcChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel \"{name}\"'**
  String bcChannel(String name);

  /// No description provided for @bcDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get bcDefault;

  /// No description provided for @bcRegion.
  ///
  /// In en, this message translates to:
  /// **'region {name}'**
  String bcRegion(String name);

  /// No description provided for @bcPreset.
  ///
  /// In en, this message translates to:
  /// **'preset {name}'**
  String bcPreset(String name);

  /// No description provided for @bcSlot.
  ///
  /// In en, this message translates to:
  /// **'slot {slot}'**
  String bcSlot(int slot);

  /// No description provided for @bcNoMessage.
  ///
  /// In en, this message translates to:
  /// **'(no message)'**
  String get bcNoMessage;

  /// No description provided for @bcInvitesTo.
  ///
  /// In en, this message translates to:
  /// **'Invites to: {offer}'**
  String bcInvitesTo(String offer);

  /// No description provided for @bcJoin.
  ///
  /// In en, this message translates to:
  /// **'Review and join channel'**
  String get bcJoin;

  /// No description provided for @csShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share channels'**
  String get csShareTitle;

  /// No description provided for @csReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read channels: {error}'**
  String csReadFailed(String error);

  /// No description provided for @csRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get csRetry;

  /// No description provided for @csPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary: {name}'**
  String csPrimary(String name);

  /// No description provided for @csSecondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary: {name}'**
  String csSecondary(String name);

  /// No description provided for @csDefaultName.
  ///
  /// In en, this message translates to:
  /// **'(default name)'**
  String get csDefaultName;

  /// No description provided for @csCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get csCopyLink;

  /// No description provided for @csCopied.
  ///
  /// In en, this message translates to:
  /// **'Channel link copied.'**
  String get csCopied;

  /// No description provided for @csNfcWrite.
  ///
  /// In en, this message translates to:
  /// **'Write NFC tag'**
  String get csNfcWrite;

  /// No description provided for @csNfcTitle.
  ///
  /// In en, this message translates to:
  /// **'Write to NFC tag'**
  String get csNfcTitle;

  /// No description provided for @csNfcWaiting.
  ///
  /// In en, this message translates to:
  /// **'Hold an NFC tag near the back of your phone.'**
  String get csNfcWaiting;

  /// No description provided for @csNfcDone.
  ///
  /// In en, this message translates to:
  /// **'NFC tag written.'**
  String get csNfcDone;

  /// No description provided for @csNfcError.
  ///
  /// In en, this message translates to:
  /// **'NFC write failed: {reason}'**
  String csNfcError(String reason);

  /// No description provided for @csKeysWarning.
  ///
  /// In en, this message translates to:
  /// **'This code contains your channel encryption keys. Anyone who scans it can read and send on these channels.'**
  String get csKeysWarning;

  /// No description provided for @csReplaceQ.
  ///
  /// In en, this message translates to:
  /// **'Replace all channels?'**
  String get csReplaceQ;

  /// No description provided for @csAddQ.
  ///
  /// In en, this message translates to:
  /// **'Add channels?'**
  String get csAddQ;

  /// No description provided for @csReplaceBody.
  ///
  /// In en, this message translates to:
  /// **'All 8 channel slots will be overwritten. You will lose access to current channels unless you have their link. The radio will reboot.'**
  String get csReplaceBody;

  /// No description provided for @csReplaceLoraBody.
  ///
  /// In en, this message translates to:
  /// **'All 8 channel slots and the LoRa settings will be overwritten. You will lose access to current channels unless you have their link. The radio will reboot.'**
  String get csReplaceLoraBody;

  /// No description provided for @csAddBody.
  ///
  /// In en, this message translates to:
  /// **'New channels from the link go into free slots. Existing channels and LoRa settings stay the same.'**
  String get csAddBody;

  /// No description provided for @csApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get csApply;

  /// No description provided for @csAlreadyThere.
  ///
  /// In en, this message translates to:
  /// **'All channels from the link are already on the radio.'**
  String get csAlreadyThere;

  /// No description provided for @csWritten.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} channel written and verified from radio.} other{{count} channels written and verified from radio.}}'**
  String csWritten(int count);

  /// No description provided for @csNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Import not verified: {error}\nNothing will be resent automatically.'**
  String csNotVerified(String error);

  /// No description provided for @csRefused.
  ///
  /// In en, this message translates to:
  /// **'Import refused: {error}'**
  String csRefused(String error);

  /// No description provided for @csFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String csFailed(String error);

  /// No description provided for @csImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import channels'**
  String get csImportTitle;

  /// No description provided for @csScan.
  ///
  /// In en, this message translates to:
  /// **'Scan channel QR code'**
  String get csScan;

  /// No description provided for @csScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan channel QR'**
  String get csScanTitle;

  /// No description provided for @csLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Meshtastic channel link'**
  String get csLinkLabel;

  /// No description provided for @csPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get csPaste;

  /// No description provided for @csLora.
  ///
  /// In en, this message translates to:
  /// **'LoRa: {region}, {modem}'**
  String csLora(String region, String modem);

  /// No description provided for @csCustomModem.
  ///
  /// In en, this message translates to:
  /// **'custom modem'**
  String get csCustomModem;

  /// No description provided for @csAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to radio'**
  String get csAdd;

  /// No description provided for @csReplaceAll.
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get csReplaceAll;

  /// No description provided for @csApplyRadio.
  ///
  /// In en, this message translates to:
  /// **'Apply to radio'**
  String get csApplyRadio;

  /// No description provided for @trTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your trip'**
  String get trTitle;

  /// No description provided for @trName.
  ///
  /// In en, this message translates to:
  /// **'Trip name'**
  String get trName;

  /// No description provided for @trContacts.
  ///
  /// In en, this message translates to:
  /// **'TRIP CONTACTS ({count}/{max})'**
  String trContacts(int count, int max);

  /// No description provided for @trContactsSub.
  ///
  /// In en, this message translates to:
  /// **'Check-ins and SOS go to each of them as a direct message.'**
  String get trContactsSub;

  /// No description provided for @trNoNodes.
  ///
  /// In en, this message translates to:
  /// **'No nodes yet'**
  String get trNoNodes;

  /// No description provided for @trNoNodesSub.
  ///
  /// In en, this message translates to:
  /// **'Connect to your radio so nearby nodes and favorites appear here.'**
  String get trNoNodesSub;

  /// No description provided for @trOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue alert'**
  String get trOverdue;

  /// No description provided for @trOverdueHelp.
  ///
  /// In en, this message translates to:
  /// **'Warns you when a trip contact has not been heard for this long'**
  String get trOverdueHelp;

  /// No description provided for @trOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get trOff;

  /// No description provided for @trMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String trMinutes(int count);

  /// No description provided for @trHours.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String trHours(int count);

  /// No description provided for @trReminder.
  ///
  /// In en, this message translates to:
  /// **'Check-in reminder'**
  String get trReminder;

  /// No description provided for @trReminderHelp.
  ///
  /// In en, this message translates to:
  /// **'Reminds you to check in this long after your last check-in'**
  String get trReminderHelp;

  /// No description provided for @trEvery.
  ///
  /// In en, this message translates to:
  /// **'Every {time}'**
  String trEvery(String time);

  /// No description provided for @trSosChannel.
  ///
  /// In en, this message translates to:
  /// **'Also send SOS on a channel'**
  String get trSosChannel;

  /// No description provided for @trSosChannelHelp.
  ///
  /// In en, this message translates to:
  /// **'Everyone on that channel sees your SOS, not just trip contacts'**
  String get trSosChannelHelp;

  /// No description provided for @trContactsOnly.
  ///
  /// In en, this message translates to:
  /// **'No, trip contacts only'**
  String get trContactsOnly;

  /// No description provided for @trChannelItem.
  ///
  /// In en, this message translates to:
  /// **'Channel {index} • {name}'**
  String trChannelItem(int index, String name);

  /// No description provided for @trDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get trDefault;

  /// No description provided for @trReadiness.
  ///
  /// In en, this message translates to:
  /// **'Readiness check'**
  String get trReadiness;

  /// No description provided for @trEnd.
  ///
  /// In en, this message translates to:
  /// **'End trip'**
  String get trEnd;

  /// No description provided for @trStart.
  ///
  /// In en, this message translates to:
  /// **'Start trip'**
  String get trStart;

  /// No description provided for @trRunning.
  ///
  /// In en, this message translates to:
  /// **'Trip running since {time}. Overdue alerts and reminders are on.'**
  String trRunning(String time);

  /// No description provided for @trNotRunning.
  ///
  /// In en, this message translates to:
  /// **'Starting the trip turns on overdue alerts and check-in reminders. Check-ins and SOS work any time.'**
  String get trNotRunning;

  /// No description provided for @pvEncryptedOn.
  ///
  /// In en, this message translates to:
  /// **'Chat history is now encrypted.'**
  String get pvEncryptedOn;

  /// No description provided for @pvEncryptedOff.
  ///
  /// In en, this message translates to:
  /// **'Chat history is no longer encrypted.'**
  String get pvEncryptedOff;

  /// No description provided for @pvLockOnReason.
  ///
  /// In en, this message translates to:
  /// **'Turn on app lock'**
  String get pvLockOnReason;

  /// No description provided for @pvLockOffReason.
  ///
  /// In en, this message translates to:
  /// **'Turn off app lock'**
  String get pvLockOffReason;

  /// No description provided for @pvLockUnchanged.
  ///
  /// In en, this message translates to:
  /// **'App lock was not changed.'**
  String get pvLockUnchanged;

  /// No description provided for @pvStored1.
  ///
  /// In en, this message translates to:
  /// **'Chat history and offline queues for each radio (newest 500 messages per radio)'**
  String get pvStored1;

  /// No description provided for @pvStored2.
  ///
  /// In en, this message translates to:
  /// **'NodeVault: nodes your radios have heard, plus your favorites and notes'**
  String get pvStored2;

  /// No description provided for @pvStored3.
  ///
  /// In en, this message translates to:
  /// **'Waypoints received from the mesh'**
  String get pvStored3;

  /// No description provided for @pvStored4.
  ///
  /// In en, this message translates to:
  /// **'Incident log and coverage records, only if you create them'**
  String get pvStored4;

  /// No description provided for @pvStored5.
  ///
  /// In en, this message translates to:
  /// **'Field alert, bot, location and appearance settings'**
  String get pvStored5;

  /// No description provided for @pvStored6.
  ///
  /// In en, this message translates to:
  /// **'Map tiles for areas you have viewed'**
  String get pvStored6;

  /// No description provided for @pvSent1.
  ///
  /// In en, this message translates to:
  /// **'Messages you send go to your radio, which transmits them on the mesh using the channel\'s encryption key'**
  String get pvSent1;

  /// No description provided for @pvSent2.
  ///
  /// In en, this message translates to:
  /// **'Your phone location, only while \"Share phone location\" is on, at the precision you choose'**
  String get pvSent2;

  /// No description provided for @pvSent3.
  ///
  /// In en, this message translates to:
  /// **'Position, telemetry and traceroute requests that you start'**
  String get pvSent3;

  /// No description provided for @pvSent4.
  ///
  /// In en, this message translates to:
  /// **'Map tile requests to OpenStreetMap servers when you view the map; they see your IP address'**
  String get pvSent4;

  /// No description provided for @pvSent5.
  ///
  /// In en, this message translates to:
  /// **'Topographic map tile requests to OpenTopoMap servers, only while the topo map is shown; they see your IP address'**
  String get pvSent5;

  /// No description provided for @pvSent6.
  ///
  /// In en, this message translates to:
  /// **'Points along a link to the Open-Meteo elevation service, only when you check a link in the Link planner'**
  String get pvSent6;

  /// No description provided for @pvDisconnectFirst.
  ///
  /// In en, this message translates to:
  /// **'Disconnect the radio before deleting phone data.'**
  String get pvDisconnectFirst;

  /// No description provided for @pvDeleteAllQ.
  ///
  /// In en, this message translates to:
  /// **'Delete all phone data?'**
  String get pvDeleteAllQ;

  /// No description provided for @pvDeleteChatsQ.
  ///
  /// In en, this message translates to:
  /// **'Delete chat history?'**
  String get pvDeleteChatsQ;

  /// No description provided for @pvDeleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'Deletes chats and offline queues for every radio, NodeVault, favorites and notes, waypoints, field records, cached map tiles and all app settings from this phone. Radio settings are not changed. This cannot be undone; make a phone data backup first if you may need it.\n\nThe app closes afterwards.'**
  String get pvDeleteAllBody;

  /// No description provided for @pvDeleteChatsBody.
  ///
  /// In en, this message translates to:
  /// **'Deletes chat history and queued messages for every radio from this phone. Messages already sent on the mesh are not affected. This cannot be undone.\n\nThe app closes afterwards.'**
  String get pvDeleteChatsBody;

  /// No description provided for @pvDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get pvDelete;

  /// No description provided for @pvDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Delete failed: {error}'**
  String pvDeleteFailed(String error);

  /// No description provided for @pvDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get pvDeleted;

  /// No description provided for @pvDeletedBody.
  ///
  /// In en, this message translates to:
  /// **'NOTORYX Connect will close now so nothing still in memory is saved again.'**
  String get pvDeletedBody;

  /// No description provided for @pvCloseApp.
  ///
  /// In en, this message translates to:
  /// **'Close app'**
  String get pvCloseApp;

  /// No description provided for @pvTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get pvTitle;

  /// No description provided for @pdTitle.
  ///
  /// In en, this message translates to:
  /// **'What leaves this phone'**
  String get pdTitle;

  /// No description provided for @pdEntrySub.
  ///
  /// In en, this message translates to:
  /// **'Everything the app can send, where it goes, and what\'s on now'**
  String get pdEntrySub;

  /// No description provided for @pdIntro.
  ///
  /// In en, this message translates to:
  /// **'Everything NOTORYX Connect can send off this phone, where it goes, and whether it\'s on right now. Switch items off here, or leave them for when you need them.'**
  String get pdIntro;

  /// No description provided for @pdSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing is switched on to send.} =1{1 item is switched on to send.} other{{count} items are switched on to send.}}'**
  String pdSummary(int count);

  /// No description provided for @pdInternet.
  ///
  /// In en, this message translates to:
  /// **'Over the internet'**
  String get pdInternet;

  /// No description provided for @pdMesh.
  ///
  /// In en, this message translates to:
  /// **'Over the mesh'**
  String get pdMesh;

  /// No description provided for @pdOtherApps.
  ///
  /// In en, this message translates to:
  /// **'To other apps on this phone'**
  String get pdOtherApps;

  /// No description provided for @pdOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get pdOn;

  /// No description provided for @pdOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get pdOff;

  /// No description provided for @pdWhenAsked.
  ///
  /// In en, this message translates to:
  /// **'Only when you use it'**
  String get pdWhenAsked;

  /// No description provided for @pdMapTiles.
  ///
  /// In en, this message translates to:
  /// **'Map pictures'**
  String get pdMapTiles;

  /// No description provided for @pdMapTilesSub.
  ///
  /// In en, this message translates to:
  /// **'Downloaded from OpenStreetMap or OpenTopoMap when you look at a new area. They see that area and your IP address. Areas you\'ve viewed stay on the phone for offline use.'**
  String get pdMapTilesSub;

  /// No description provided for @pdPlaceSearch.
  ///
  /// In en, this message translates to:
  /// **'Search online'**
  String get pdPlaceSearch;

  /// No description provided for @pdPlaceSearchSub.
  ///
  /// In en, this message translates to:
  /// **'When you press Search online on the map, the search text goes to OpenStreetMap\'s Nominatim.'**
  String get pdPlaceSearchSub;

  /// No description provided for @pdTerrain.
  ///
  /// In en, this message translates to:
  /// **'Terrain check'**
  String get pdTerrain;

  /// No description provided for @pdTerrainSub.
  ///
  /// In en, this message translates to:
  /// **'When you check line of sight, the two positions go to the Open-Meteo elevation service.'**
  String get pdTerrainSub;

  /// No description provided for @pdTrails.
  ///
  /// In en, this message translates to:
  /// **'Trail download'**
  String get pdTrails;

  /// No description provided for @pdTrailsSub.
  ///
  /// In en, this message translates to:
  /// **'When you download trails, the map area goes to the Overpass service.'**
  String get pdTrailsSub;

  /// No description provided for @pdLinkPreviewsSub.
  ///
  /// In en, this message translates to:
  /// **'Opens web links in messages to show a title. The website sees your IP address.'**
  String get pdLinkPreviewsSub;

  /// No description provided for @pdMqtt.
  ///
  /// In en, this message translates to:
  /// **'MQTT proxy'**
  String get pdMqtt;

  /// No description provided for @pdMqttSub.
  ///
  /// In en, this message translates to:
  /// **'Passes your radio\'s MQTT traffic through this phone\'s internet connection, to the server set on the radio.'**
  String get pdMqttSub;

  /// No description provided for @pdModeration.
  ///
  /// In en, this message translates to:
  /// **'Moderation'**
  String get pdModeration;

  /// No description provided for @pdModerationSub.
  ///
  /// In en, this message translates to:
  /// **'Downloads the list of flagged senders. A report is sent only when you file one.'**
  String get pdModerationSub;

  /// No description provided for @pdWebhooks.
  ///
  /// In en, this message translates to:
  /// **'Automation web addresses'**
  String get pdWebhooks;

  /// No description provided for @pdWebhooksSub.
  ///
  /// In en, this message translates to:
  /// **'Automations you create with a web address send their details there when they run.'**
  String get pdWebhooksSub;

  /// No description provided for @pdLocation.
  ///
  /// In en, this message translates to:
  /// **'Share my location'**
  String get pdLocation;

  /// No description provided for @pdLocationSub.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s position goes to your radio, which shares it on the mesh.'**
  String get pdLocationSub;

  /// No description provided for @pdTak.
  ///
  /// In en, this message translates to:
  /// **'ATAK bridge'**
  String get pdTak;

  /// No description provided for @pdTakSub.
  ///
  /// In en, this message translates to:
  /// **'Sends mesh positions and messages to ATAK on this phone. Nothing goes to the internet.'**
  String get pdTakSub;

  /// No description provided for @pdSms.
  ///
  /// In en, this message translates to:
  /// **'SMS relay'**
  String get pdSms;

  /// No description provided for @pdSmsSub.
  ///
  /// In en, this message translates to:
  /// **'Forwards mesh messages as text messages to the contacts you allow.'**
  String get pdSmsSub;

  /// No description provided for @pdNeverSent.
  ///
  /// In en, this message translates to:
  /// **'Never sent by the app: chat history, keys, backups and the support report. They leave only if you share them yourself.'**
  String get pdNeverSent;

  /// No description provided for @pvIntro.
  ///
  /// In en, this message translates to:
  /// **'NOTORYX Connect has no account, analytics, ads or servers of its own. Everything it keeps stays in this app\'s private storage on your phone and is removed if you uninstall it.'**
  String get pvIntro;

  /// No description provided for @pvAppLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get pvAppLock;

  /// No description provided for @pvAppLockSub.
  ///
  /// In en, this message translates to:
  /// **'Ask for your fingerprint, face or screen lock when opening the app, and after a minute away. You will also need it to reach SOS. The radio stays connected.'**
  String get pvAppLockSub;

  /// No description provided for @pvAppLockNone.
  ///
  /// In en, this message translates to:
  /// **'Set a screen lock on this phone to use app lock.'**
  String get pvAppLockNone;

  /// No description provided for @pvEncrypt.
  ///
  /// In en, this message translates to:
  /// **'Encrypt chat history'**
  String get pvEncrypt;

  /// No description provided for @pvEncryptSub.
  ///
  /// In en, this message translates to:
  /// **'Scrambles saved messages using a key held in this phone\'s secure storage. If that key is lost, for example after moving to a new phone, the saved history can\'t be read. Export anything you need first.'**
  String get pvEncryptSub;

  /// No description provided for @pvStored.
  ///
  /// In en, this message translates to:
  /// **'Stored on this phone'**
  String get pvStored;

  /// No description provided for @pvSent.
  ///
  /// In en, this message translates to:
  /// **'Sent off this phone'**
  String get pvSent;

  /// No description provided for @pvDeleteChats.
  ///
  /// In en, this message translates to:
  /// **'Delete chat history'**
  String get pvDeleteChats;

  /// No description provided for @pvDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all phone data'**
  String get pvDeleteAll;

  /// No description provided for @pbFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed: {error}'**
  String pbFailed(String error);

  /// No description provided for @pbShortPassword.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters for the backup password.'**
  String get pbShortPassword;

  /// No description provided for @pbCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup created. Save the file somewhere off this phone. Keep the password separately; it cannot be recovered.'**
  String get pbCreated;

  /// No description provided for @pbDisconnectFirst.
  ///
  /// In en, this message translates to:
  /// **'Disconnect the radio before restoring phone data.'**
  String get pbDisconnectFirst;

  /// No description provided for @pbReplaceQ.
  ///
  /// In en, this message translates to:
  /// **'Replace all phone data?'**
  String get pbReplaceQ;

  /// No description provided for @pbSummary.
  ///
  /// In en, this message translates to:
  /// **'Backup created {date} by version {version}.\n\nIt has chat history for {radios, plural, one{{radios} radio} other{{radios} radios}} ({messages} messages) and {items} saved items in all.\n\nEverything NOTORYX Connect stores on this phone (chats, offline queues, NodeVault, waypoints, field records and settings) is replaced. Radio settings are not changed. The app closes when the restore finishes; open it again to continue.'**
  String pbSummary(
    String date,
    String version,
    int radios,
    int messages,
    int items,
  );

  /// No description provided for @pbReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace phone data'**
  String get pbReplace;

  /// No description provided for @pbRestored.
  ///
  /// In en, this message translates to:
  /// **'Restore complete'**
  String get pbRestored;

  /// No description provided for @pbRestoredBody.
  ///
  /// In en, this message translates to:
  /// **'NOTORYX Connect will close now so nothing still in memory overwrites the restored data. Open it again to continue.'**
  String get pbRestoredBody;

  /// No description provided for @pbTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone data backup'**
  String get pbTitle;

  /// No description provided for @pbIntro.
  ///
  /// In en, this message translates to:
  /// **'Backs up everything NOTORYX Connect stores on this phone: chat history and offline queues for every radio, NodeVault favorites and notes, waypoints, field records and app settings. Use it to move to a new phone. The file is encrypted with your password. Radio settings have their own backup.'**
  String get pbIntro;

  /// No description provided for @pbPassword.
  ///
  /// In en, this message translates to:
  /// **'Backup password (at least 12 characters)'**
  String get pbPassword;

  /// No description provided for @pbCreate.
  ///
  /// In en, this message translates to:
  /// **'Create backup file'**
  String get pbCreate;

  /// No description provided for @pbSaveToPhone.
  ///
  /// In en, this message translates to:
  /// **'Save backup to phone'**
  String get pbSaveToPhone;

  /// No description provided for @pbShareBackup.
  ///
  /// In en, this message translates to:
  /// **'Share backup file'**
  String get pbShareBackup;

  /// No description provided for @pbSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved. To move to a new phone, copy the file off this one too. Keep the password separately; it cannot be recovered.'**
  String get pbSaved;

  /// No description provided for @rbPasteFirst.
  ///
  /// In en, this message translates to:
  /// **'Paste the saved encrypted backup into the box first.'**
  String get rbPasteFirst;

  /// No description provided for @pbShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get pbShowPassword;

  /// No description provided for @pbHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get pbHidePassword;

  /// No description provided for @pbConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Type the password again (new backups only)'**
  String get pbConfirmPassword;

  /// No description provided for @pbMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords don\'t match. Type them again; the backup only opens with the exact password.'**
  String get pbMismatch;

  /// No description provided for @pbVerifyFailed.
  ///
  /// In en, this message translates to:
  /// **'The new backup did not open with this password, so it was not saved. Try again.'**
  String get pbVerifyFailed;

  /// No description provided for @pbVerified.
  ///
  /// In en, this message translates to:
  /// **'Checked: this file opens with your password.'**
  String get pbVerified;

  /// No description provided for @pbWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'That password doesn\'t open this backup. Check capitals, spaces and look-alike characters (0 and O, 1 and l), then try again. The backup file is unchanged.'**
  String get pbWrongPassword;

  /// No description provided for @pbRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore from file'**
  String get pbRestore;

  /// No description provided for @rbFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed. If a restore had started, settings may be partially changed. Reconnect and check the radio before retrying.'**
  String get rbFailed;

  /// No description provided for @rbReady.
  ///
  /// In en, this message translates to:
  /// **'Encrypted backup ready. Copy it and save it in a text file. Keep the password separately; it cannot be recovered.'**
  String get rbReady;

  /// No description provided for @rbReplaceQ.
  ///
  /// In en, this message translates to:
  /// **'Replace radio settings?'**
  String get rbReplaceQ;

  /// No description provided for @rbSummary.
  ///
  /// In en, this message translates to:
  /// **'Backup from radio {source} (firmware {firmware}), created {date}.\n\nTarget: {target}. Replaces owner names, all 8 channel slots including their secret keys, {configs} configuration sections and {modules} modules. Device identity/security keys, session credentials, phone chats and maps are not restored (use Phone data backup for those).\n\nSave a backup of the target first. The radio may reboot or lose mesh connectivity. A radio write cannot guarantee rollback after a power or connection failure.'**
  String rbSummary(
    String source,
    String firmware,
    String date,
    String target,
    int configs,
    int modules,
  );

  /// No description provided for @rbReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace settings'**
  String get rbReplace;

  /// No description provided for @rbRadioChanged.
  ///
  /// In en, this message translates to:
  /// **'Connected radio changed.'**
  String get rbRadioChanged;

  /// No description provided for @rbRestored.
  ///
  /// In en, this message translates to:
  /// **'Restore complete. Fresh radio readback matches the backup.'**
  String get rbRestored;

  /// No description provided for @rbTitle.
  ///
  /// In en, this message translates to:
  /// **'Encrypted radio backup'**
  String get rbTitle;

  /// No description provided for @rbIntro.
  ///
  /// In en, this message translates to:
  /// **'Backs up fresh radio configuration and modules reported by the firmware, all channel slots and owner names. Channel keys and any network/module credentials are password encrypted. Device identity keys and session credentials are excluded.'**
  String get rbIntro;

  /// No description provided for @rbCreate.
  ///
  /// In en, this message translates to:
  /// **'Create encrypted backup'**
  String get rbCreate;

  /// No description provided for @rbText.
  ///
  /// In en, this message translates to:
  /// **'Encrypted backup text'**
  String get rbText;

  /// No description provided for @rbTextHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a saved encrypted backup to restore'**
  String get rbTextHint;

  /// No description provided for @rbCopied.
  ///
  /// In en, this message translates to:
  /// **'Encrypted backup copied. Save it in a text file.'**
  String get rbCopied;

  /// No description provided for @rbCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy encrypted backup'**
  String get rbCopy;

  /// No description provided for @rbReview.
  ///
  /// In en, this message translates to:
  /// **'Review and restore'**
  String get rbReview;

  /// No description provided for @raPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get raPower;

  /// No description provided for @raDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get raDisplay;

  /// No description provided for @raLoraQ.
  ///
  /// In en, this message translates to:
  /// **'Change LoRa settings remotely?'**
  String get raLoraQ;

  /// No description provided for @raLoraBody.
  ///
  /// In en, this message translates to:
  /// **'If the node ends up on a different region, preset or frequency from the rest of the mesh, it can no longer be reached and someone will have to fix it in person.'**
  String get raLoraBody;

  /// No description provided for @raSaveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save anyway'**
  String get raSaveAnyway;

  /// No description provided for @raSent.
  ///
  /// In en, this message translates to:
  /// **'{section} settings sent. The node may restart to apply them.'**
  String raSent(String section);

  /// No description provided for @raNameSent.
  ///
  /// In en, this message translates to:
  /// **'Name sent to the node.'**
  String get raNameSent;

  /// No description provided for @raRestartQ.
  ///
  /// In en, this message translates to:
  /// **'Restart {name}?'**
  String raRestartQ(String name);

  /// No description provided for @raRestartBody.
  ///
  /// In en, this message translates to:
  /// **'The node goes off the mesh for a short while as it restarts.'**
  String get raRestartBody;

  /// No description provided for @raRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get raRestart;

  /// No description provided for @raRestartRequested.
  ///
  /// In en, this message translates to:
  /// **'Restart requested.'**
  String get raRestartRequested;

  /// No description provided for @raDiscardQ.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get raDiscardQ;

  /// No description provided for @raDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your edits haven\'t been sent to the node.'**
  String get raDiscardBody;

  /// No description provided for @raDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get raDiscard;

  /// No description provided for @raTitle.
  ///
  /// In en, this message translates to:
  /// **'Remote admin'**
  String get raTitle;

  /// No description provided for @raIntro.
  ///
  /// In en, this message translates to:
  /// **'Change this node\'s settings over the mesh. Each request uses airtime and can take up to a minute.'**
  String get raIntro;

  /// No description provided for @raUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Remote admin isn\'t available'**
  String get raUnavailable;

  /// No description provided for @raWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the node'**
  String get raWaiting;

  /// No description provided for @raAccess.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get raAccess;

  /// No description provided for @raAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Ask the node for its details. If it answers, your radio is allowed to manage it.'**
  String get raAccessHint;

  /// No description provided for @raCheckAccess.
  ///
  /// In en, this message translates to:
  /// **'Check access'**
  String get raCheckAccess;

  /// No description provided for @raAccessConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Access confirmed'**
  String get raAccessConfirmed;

  /// No description provided for @raFirmware.
  ///
  /// In en, this message translates to:
  /// **'Firmware {version} · {role}'**
  String raFirmware(String version, String role);

  /// No description provided for @raUnknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get raUnknown;

  /// No description provided for @raNoName.
  ///
  /// In en, this message translates to:
  /// **'No name'**
  String get raNoName;

  /// No description provided for @raShortName.
  ///
  /// In en, this message translates to:
  /// **'Short name {name}'**
  String raShortName(String name);

  /// No description provided for @raRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get raRename;

  /// No description provided for @raRestartNode.
  ///
  /// In en, this message translates to:
  /// **'Restart node'**
  String get raRestartNode;

  /// No description provided for @raSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get raSettings;

  /// No description provided for @raLoraWarning.
  ///
  /// In en, this message translates to:
  /// **'A wrong LoRa setting can cut this node off the mesh. Change it only if you can reach the node in person.'**
  String get raLoraWarning;

  /// No description provided for @raSend.
  ///
  /// In en, this message translates to:
  /// **'Send {section} settings'**
  String raSend(String section);

  /// No description provided for @raUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get raUndo;

  /// No description provided for @raKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your radio\'s admin key'**
  String get raKeyTitle;

  /// No description provided for @raKeyBody.
  ///
  /// In en, this message translates to:
  /// **'Before {name} will accept changes, its owner adds this key under Radio settings → Security → Admin key, using any Meshtastic app.'**
  String raKeyBody(String name);

  /// No description provided for @raNoKey.
  ///
  /// In en, this message translates to:
  /// **'Your radio hasn\'t reported its key yet.'**
  String get raNoKey;

  /// No description provided for @raCopyKey.
  ///
  /// In en, this message translates to:
  /// **'Copy admin key'**
  String get raCopyKey;

  /// No description provided for @raKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Admin key copied.'**
  String get raKeyCopied;

  /// No description provided for @raRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename node'**
  String get raRenameTitle;

  /// No description provided for @raSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get raSendButton;

  /// No description provided for @frSaluteTitle.
  ///
  /// In en, this message translates to:
  /// **'SALUTE report'**
  String get frSaluteTitle;

  /// No description provided for @frNineTitle.
  ///
  /// In en, this message translates to:
  /// **'9-Line medical evacuation'**
  String get frNineTitle;

  /// No description provided for @frSaluteS.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get frSaluteS;

  /// No description provided for @frSaluteSHint.
  ///
  /// In en, this message translates to:
  /// **'How many people or vehicles'**
  String get frSaluteSHint;

  /// No description provided for @frSaluteA.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get frSaluteA;

  /// No description provided for @frSaluteAHint.
  ///
  /// In en, this message translates to:
  /// **'What they are doing'**
  String get frSaluteAHint;

  /// No description provided for @frSaluteL.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get frSaluteL;

  /// No description provided for @frSaluteLHint.
  ///
  /// In en, this message translates to:
  /// **'Where they are'**
  String get frSaluteLHint;

  /// No description provided for @frSaluteU.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get frSaluteU;

  /// No description provided for @frSaluteUHint.
  ///
  /// In en, this message translates to:
  /// **'Who they are, uniform or markings'**
  String get frSaluteUHint;

  /// No description provided for @frSaluteT.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get frSaluteT;

  /// No description provided for @frSaluteTHint.
  ///
  /// In en, this message translates to:
  /// **'When you saw them'**
  String get frSaluteTHint;

  /// No description provided for @frSaluteE.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get frSaluteE;

  /// No description provided for @frSaluteEHint.
  ///
  /// In en, this message translates to:
  /// **'What they have with them'**
  String get frSaluteEHint;

  /// No description provided for @frNine1.
  ///
  /// In en, this message translates to:
  /// **'Pickup location'**
  String get frNine1;

  /// No description provided for @frNine1Hint.
  ///
  /// In en, this message translates to:
  /// **'Coordinates or landmark'**
  String get frNine1Hint;

  /// No description provided for @frNine2.
  ///
  /// In en, this message translates to:
  /// **'Radio frequency and callsign'**
  String get frNine2;

  /// No description provided for @frNine2Hint.
  ///
  /// In en, this message translates to:
  /// **'How to reach you'**
  String get frNine2Hint;

  /// No description provided for @frNine3.
  ///
  /// In en, this message translates to:
  /// **'Patients by urgency'**
  String get frNine3;

  /// No description provided for @frNine3Hint.
  ///
  /// In en, this message translates to:
  /// **'For example 1 urgent, 2 routine'**
  String get frNine3Hint;

  /// No description provided for @frNine4.
  ///
  /// In en, this message translates to:
  /// **'Special equipment'**
  String get frNine4;

  /// No description provided for @frNine4Hint.
  ///
  /// In en, this message translates to:
  /// **'None, hoist, extraction, ventilator'**
  String get frNine4Hint;

  /// No description provided for @frNine5.
  ///
  /// In en, this message translates to:
  /// **'Patients by type'**
  String get frNine5;

  /// No description provided for @frNine5Hint.
  ///
  /// In en, this message translates to:
  /// **'Litter or walking'**
  String get frNine5Hint;

  /// No description provided for @frNine6.
  ///
  /// In en, this message translates to:
  /// **'Security at pickup'**
  String get frNine6;

  /// No description provided for @frNine6Hint.
  ///
  /// In en, this message translates to:
  /// **'No threat, possible, or armed escort'**
  String get frNine6Hint;

  /// No description provided for @frNine7.
  ///
  /// In en, this message translates to:
  /// **'How the site is marked'**
  String get frNine7;

  /// No description provided for @frNine7Hint.
  ///
  /// In en, this message translates to:
  /// **'Panel, smoke, light, or none'**
  String get frNine7Hint;

  /// No description provided for @frNine8.
  ///
  /// In en, this message translates to:
  /// **'Patient status'**
  String get frNine8;

  /// No description provided for @frNine8Hint.
  ///
  /// In en, this message translates to:
  /// **'Who the patients are'**
  String get frNine8Hint;

  /// No description provided for @frNine9.
  ///
  /// In en, this message translates to:
  /// **'Hazards and terrain'**
  String get frNine9;

  /// No description provided for @frNine9Hint.
  ///
  /// In en, this message translates to:
  /// **'Slope, wires, contamination'**
  String get frNine9Hint;

  /// No description provided for @svcConnectToCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to check in.'**
  String get svcConnectToCheckIn;

  /// No description provided for @svcChooseContacts.
  ///
  /// In en, this message translates to:
  /// **'Choose trip contacts first.'**
  String get svcChooseContacts;

  /// No description provided for @svcConnectToSos.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to send an SOS.'**
  String get svcConnectToSos;

  /// No description provided for @svcChooseSosTargets.
  ///
  /// In en, this message translates to:
  /// **'Choose trip contacts or an SOS channel first.'**
  String get svcChooseSosTargets;

  /// No description provided for @svcFirmwareUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Your radio runs firmware {version}. NOTORYX Connect needs {minimum} or newer to change radio settings, so settings are read-only. Messages still work. Update at {url}.'**
  String svcFirmwareUnsupported(String version, String minimum, String url);

  /// No description provided for @svcFirmwareOutdated.
  ///
  /// In en, this message translates to:
  /// **'Your radio runs firmware {version}. Updating to {recommended} or newer at {url} turns on newer features such as sensor readings and security key checks.'**
  String svcFirmwareOutdated(String version, String recommended, String url);

  /// No description provided for @svcToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get svcToday;

  /// No description provided for @svcYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get svcYesterday;

  /// No description provided for @svcLowBatteryOwn.
  ///
  /// In en, this message translates to:
  /// **'Your radio battery is low'**
  String get svcLowBatteryOwn;

  /// No description provided for @svcLowBattery.
  ///
  /// In en, this message translates to:
  /// **'{name} battery is low'**
  String svcLowBattery(String name);

  /// No description provided for @svcLowBatteryOwnBody.
  ///
  /// In en, this message translates to:
  /// **'Your radio reports {level}% battery.'**
  String svcLowBatteryOwnBody(int level);

  /// No description provided for @svcLowBatteryBody.
  ///
  /// In en, this message translates to:
  /// **'{name} reports {level}% battery.'**
  String svcLowBatteryBody(String name, int level);

  /// No description provided for @svcNewNode.
  ///
  /// In en, this message translates to:
  /// **'New node: {name}'**
  String svcNewNode(String name);

  /// No description provided for @svcNewNodeBody.
  ///
  /// In en, this message translates to:
  /// **'Your radio heard {name} for the first time.'**
  String svcNewNodeBody(String name);

  /// No description provided for @svcMeshQuieter.
  ///
  /// In en, this message translates to:
  /// **'The mesh has gone quieter'**
  String get svcMeshQuieter;

  /// No description provided for @svcMeshQuieterBody.
  ///
  /// In en, this message translates to:
  /// **'Heard {active} nodes in the last hour, down from {peak}. A repeater may be down, or you may have moved out of range.'**
  String svcMeshQuieterBody(int active, int peak);

  /// No description provided for @svcQuiet.
  ///
  /// In en, this message translates to:
  /// **'{name} has gone quiet'**
  String svcQuiet(String name);

  /// No description provided for @svcQuietBody.
  ///
  /// In en, this message translates to:
  /// **'Not heard for {time}.'**
  String svcQuietBody(String time);

  /// No description provided for @svcHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String svcHoursMinutes(int hours, int minutes);

  /// No description provided for @svcMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String svcMinutes(int minutes);

  /// No description provided for @svcReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get svcReply;

  /// No description provided for @svcDirectChannel.
  ///
  /// In en, this message translates to:
  /// **'Direct messages'**
  String get svcDirectChannel;

  /// No description provided for @svcDirectChannelSub.
  ///
  /// In en, this message translates to:
  /// **'Messages sent to you on the mesh.'**
  String get svcDirectChannelSub;

  /// No description provided for @svcChannelChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel messages'**
  String get svcChannelChannel;

  /// No description provided for @svcChannelChannelSub.
  ///
  /// In en, this message translates to:
  /// **'Messages on your mesh channels.'**
  String get svcChannelChannelSub;

  /// No description provided for @svcFieldChannel.
  ///
  /// In en, this message translates to:
  /// **'Field alerts'**
  String get svcFieldChannel;

  /// No description provided for @svcFieldChannelSub.
  ///
  /// In en, this message translates to:
  /// **'Low battery, new nodes and favorites that go quiet.'**
  String get svcFieldChannelSub;

  /// No description provided for @svcFromChannel.
  ///
  /// In en, this message translates to:
  /// **'{sender} • channel {channel}'**
  String svcFromChannel(String sender, int channel);

  /// No description provided for @mapHeatSummary.
  ///
  /// In en, this message translates to:
  /// **'Coverage map: {strong} strong, {fair} fair, {weak} weak areas, from {readings} readings.'**
  String mapHeatSummary(int strong, int fair, int weak, int readings);

  /// No description provided for @nrTitle.
  ///
  /// In en, this message translates to:
  /// **'Moving to a new radio'**
  String get nrTitle;

  /// No description provided for @nrSub.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String nrSub(int done, int total);

  /// No description provided for @nrStep1.
  ///
  /// In en, this message translates to:
  /// **'With the old radio connected, create an encrypted backup here and save the text somewhere safe.'**
  String get nrStep1;

  /// No description provided for @nrStep2.
  ///
  /// In en, this message translates to:
  /// **'Write down the old radio\'s region and modem preset (Radio settings → LoRa).'**
  String get nrStep2;

  /// No description provided for @nrStep3.
  ///
  /// In en, this message translates to:
  /// **'Update the new radio\'s firmware to the same version or newer.'**
  String get nrStep3;

  /// No description provided for @nrStep4.
  ///
  /// In en, this message translates to:
  /// **'Connect the new radio and set its region before anything else, so it may transmit.'**
  String get nrStep4;

  /// No description provided for @nrStep5.
  ///
  /// In en, this message translates to:
  /// **'Paste the backup, review it and restore. Use the same password.'**
  String get nrStep5;

  /// No description provided for @nrStep6.
  ///
  /// In en, this message translates to:
  /// **'Check Channels: names and keys should match, and send a test message to someone on each channel.'**
  String get nrStep6;

  /// No description provided for @nrStep7.
  ///
  /// In en, this message translates to:
  /// **'The new radio has its own node ID and security key. Tell your contacts, and re-add it as an admin on any nodes you manage remotely.'**
  String get nrStep7;

  /// No description provided for @nrReset.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get nrReset;

  /// No description provided for @cpLabel.
  ///
  /// In en, this message translates to:
  /// **'Position shared on this channel'**
  String get cpLabel;

  /// No description provided for @cpHelp.
  ///
  /// In en, this message translates to:
  /// **'How exact your radio\'s position is when sent on this channel. Other channels keep their own setting.'**
  String get cpHelp;

  /// No description provided for @cpNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set: the firmware decides'**
  String get cpNotSet;

  /// No description provided for @cpNone.
  ///
  /// In en, this message translates to:
  /// **'Don\'t share position'**
  String get cpNone;

  /// No description provided for @cpExact.
  ///
  /// In en, this message translates to:
  /// **'Exact position'**
  String get cpExact;

  /// No description provided for @cpWithin.
  ///
  /// In en, this message translates to:
  /// **'Within about {distance}'**
  String cpWithin(String distance);

  /// No description provided for @rdBattery.
  ///
  /// In en, this message translates to:
  /// **'Radio battery'**
  String get rdBattery;

  /// No description provided for @rdNotReported.
  ///
  /// In en, this message translates to:
  /// **'Not reported yet.'**
  String get rdNotReported;

  /// No description provided for @rdExternal.
  ///
  /// In en, this message translates to:
  /// **'On external power.'**
  String get rdExternal;

  /// No description provided for @rdChargeNow.
  ///
  /// In en, this message translates to:
  /// **'{level}%. Charge the radio before you leave.'**
  String rdChargeNow(int level);

  /// No description provided for @rdChargeSoon.
  ///
  /// In en, this message translates to:
  /// **'{level}%. Consider charging or bringing a power bank.'**
  String rdChargeSoon(int level);

  /// No description provided for @rdLevel.
  ///
  /// In en, this message translates to:
  /// **'{level}%.'**
  String rdLevel(int level);

  /// No description provided for @rdFirmware.
  ///
  /// In en, this message translates to:
  /// **'Firmware'**
  String get rdFirmware;

  /// No description provided for @rdConnectToCheck.
  ///
  /// In en, this message translates to:
  /// **'Connect your radio to check.'**
  String get rdConnectToCheck;

  /// No description provided for @rdTooOld.
  ///
  /// In en, this message translates to:
  /// **'Too old.'**
  String get rdTooOld;

  /// No description provided for @rdUpdateRecommended.
  ///
  /// In en, this message translates to:
  /// **'Update recommended.'**
  String get rdUpdateRecommended;

  /// No description provided for @rdVersionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Version not reported.'**
  String get rdVersionUnknown;

  /// No description provided for @rdSupported.
  ///
  /// In en, this message translates to:
  /// **'Supported.'**
  String get rdSupported;

  /// No description provided for @rdChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get rdChannels;

  /// No description provided for @rdNoChannels.
  ///
  /// In en, this message translates to:
  /// **'No channels on this radio.'**
  String get rdNoChannels;

  /// No description provided for @rdSosChannelGone.
  ///
  /// In en, this message translates to:
  /// **'SOS channel {channel} no longer exists. Pick another in your trip plan.'**
  String rdSosChannelGone(int channel);

  /// No description provided for @rdChannelsSet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} channel set up.} other{{count} channels set up.}}'**
  String rdChannelsSet(int count);

  /// No description provided for @rdContacts.
  ///
  /// In en, this message translates to:
  /// **'Trip contacts'**
  String get rdContacts;

  /// No description provided for @rdChooseContacts.
  ///
  /// In en, this message translates to:
  /// **'Choose who gets your check-ins and SOS.'**
  String get rdChooseContacts;

  /// No description provided for @rdNoRoute.
  ///
  /// In en, this message translates to:
  /// **'No route to {names}.'**
  String rdNoRoute(String names);

  /// No description provided for @rdNotHeard.
  ///
  /// In en, this message translates to:
  /// **'Not heard in the last 2 hours: {names}. Run a route test, or check they\'re on.'**
  String rdNotHeard(String names);

  /// No description provided for @rdAllHeard.
  ///
  /// In en, this message translates to:
  /// **'All {count} heard recently.'**
  String rdAllHeard(int count);

  /// No description provided for @rdPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get rdPosition;

  /// No description provided for @rdRecentPosition.
  ///
  /// In en, this message translates to:
  /// **'Your radio has a recent position.'**
  String get rdRecentPosition;

  /// No description provided for @rdWaitingPhone.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a position from this phone. Check location is on.'**
  String get rdWaitingPhone;

  /// No description provided for @rdNoPosition.
  ///
  /// In en, this message translates to:
  /// **'No recent position, so others can\'t see where you are. Turn on the radio\'s GPS or share this phone\'s location.'**
  String get rdNoPosition;

  /// No description provided for @rdBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get rdBackground;

  /// No description provided for @rdBackgroundRestricted.
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation can cut the link with the screen off. Set NOTORYX Connect to \"Unrestricted\".'**
  String get rdBackgroundRestricted;

  /// No description provided for @rdBackgroundOk.
  ///
  /// In en, this message translates to:
  /// **'The app can stay connected with the screen off.'**
  String get rdBackgroundOk;

  /// No description provided for @rdCouldntCheck.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check.'**
  String get rdCouldntCheck;

  /// No description provided for @rpTitle.
  ///
  /// In en, this message translates to:
  /// **'Readiness check'**
  String get rpTitle;

  /// No description provided for @rpReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to go'**
  String get rpReady;

  /// No description provided for @rpCheck.
  ///
  /// In en, this message translates to:
  /// **'Check these before you leave'**
  String get rpCheck;

  /// No description provided for @rpNotReady.
  ///
  /// In en, this message translates to:
  /// **'Not ready yet'**
  String get rpNotReady;

  /// No description provided for @rpNeedRadio.
  ///
  /// In en, this message translates to:
  /// **'Some checks need your radio'**
  String get rpNeedRadio;

  /// No description provided for @rpNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Sent or queued does not mean received. Agree a backup plan.'**
  String get rpNotReceived;

  /// No description provided for @rpTestRoute.
  ///
  /// In en, this message translates to:
  /// **'Test a route'**
  String get rpTestRoute;

  /// No description provided for @rpTestHint.
  ///
  /// In en, this message translates to:
  /// **'Sends one route request to that contact. Use sparingly on busy meshes.'**
  String get rpTestHint;

  /// No description provided for @rpRouteFound.
  ///
  /// In en, this message translates to:
  /// **'Route found'**
  String get rpRouteFound;

  /// No description provided for @rpNoRoute.
  ///
  /// In en, this message translates to:
  /// **'No route found'**
  String get rpNoRoute;

  /// No description provided for @rpNotTested.
  ///
  /// In en, this message translates to:
  /// **'Not tested'**
  String get rpNotTested;

  /// No description provided for @rpTest.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get rpTest;

  /// No description provided for @rpStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get rpStatusReady;

  /// No description provided for @rpStatusCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get rpStatusCheck;

  /// No description provided for @rpStatusFix.
  ///
  /// In en, this message translates to:
  /// **'Fix first'**
  String get rpStatusFix;

  /// No description provided for @rpStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get rpStatusUnknown;

  /// No description provided for @cdFixBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth'**
  String get cdFixBluetooth;

  /// No description provided for @cdFixPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow Bluetooth access'**
  String get cdFixPermission;

  /// No description provided for @cdFixBattery.
  ///
  /// In en, this message translates to:
  /// **'Open battery settings'**
  String get cdFixBattery;

  /// No description provided for @cdFixRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get cdFixRetry;

  /// No description provided for @cdFixScan.
  ///
  /// In en, this message translates to:
  /// **'Scan for radios'**
  String get cdFixScan;

  /// No description provided for @cdFixFirmware.
  ///
  /// In en, this message translates to:
  /// **'How to update'**
  String get cdFixFirmware;

  /// No description provided for @cdTheRadio.
  ///
  /// In en, this message translates to:
  /// **'the radio'**
  String get cdTheRadio;

  /// No description provided for @cdYourRadio.
  ///
  /// In en, this message translates to:
  /// **'your radio'**
  String get cdYourRadio;

  /// No description provided for @cdBluetoothOffDetail.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off. Turn it on and the app reconnects by itself.'**
  String get cdBluetoothOffDetail;

  /// No description provided for @cdPermissionDetail.
  ///
  /// In en, this message translates to:
  /// **'The app isn\'t allowed to use Bluetooth. Allow \"Nearby devices\" when asked, or in Android Settings → Apps → NOTORYX Connect → Permissions.'**
  String get cdPermissionDetail;

  /// No description provided for @cdPairedDetail.
  ///
  /// In en, this message translates to:
  /// **'{name} may be connected to another phone or app. A radio talks to one phone at a time: close the other app or turn off Bluetooth on the other phone, then try again. If it keeps failing, forget the radio in Android Bluetooth settings and pair again.'**
  String cdPairedDetail(String name);

  /// No description provided for @cdTimeoutDetail.
  ///
  /// In en, this message translates to:
  /// **'{name} didn\'t answer in time. Move closer, check it\'s switched on, or restart it, then try again.'**
  String cdTimeoutDetail(String name);

  /// No description provided for @cdNetworkDetail.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the radio over the network. Check the phone and radio are on the same Wi-Fi, and that the address and port (usually 4403) are right.'**
  String get cdNetworkDetail;

  /// No description provided for @cdUsbDetail.
  ///
  /// In en, this message translates to:
  /// **'The USB link failed. Unplug and plug the cable back in, and allow USB access when Android asks.'**
  String get cdUsbDetail;

  /// No description provided for @cdGaveUpDetail.
  ///
  /// In en, this message translates to:
  /// **'The link dropped and reconnecting didn\'t work. Check {name} is on and in range, then try again.'**
  String cdGaveUpDetail(String name);

  /// No description provided for @cdNotMeshtasticDetail.
  ///
  /// In en, this message translates to:
  /// **'The device answered but doesn\'t look like a Meshtastic radio, or its firmware is too old.'**
  String get cdNotMeshtasticDetail;

  /// No description provided for @cdUnknownProblem.
  ///
  /// In en, this message translates to:
  /// **'Unknown problem.'**
  String get cdUnknownProblem;

  /// No description provided for @cdBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get cdBluetooth;

  /// No description provided for @cdOn.
  ///
  /// In en, this message translates to:
  /// **'On.'**
  String get cdOn;

  /// No description provided for @cdBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off.'**
  String get cdBluetoothOff;

  /// No description provided for @cdCouldntCheck.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check.'**
  String get cdCouldntCheck;

  /// No description provided for @cdAccess.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth access'**
  String get cdAccess;

  /// No description provided for @cdAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed.'**
  String get cdAllowed;

  /// No description provided for @cdNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The app isn\'t allowed to find and connect to radios.'**
  String get cdNotAllowed;

  /// No description provided for @cdLink.
  ///
  /// In en, this message translates to:
  /// **'Radio link'**
  String get cdLink;

  /// No description provided for @cdConnectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to {name}.'**
  String cdConnectedTo(String name);

  /// No description provided for @cdConnectingTo.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {name}…'**
  String cdConnectingTo(String name);

  /// No description provided for @cdNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No radios found. Check the radio is on and within a few metres, that Bluetooth is enabled in its settings, and that it isn\'t connected to another phone.'**
  String get cdNoneFound;

  /// No description provided for @cdNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected.'**
  String get cdNotConnected;

  /// No description provided for @cdBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get cdBackground;

  /// No description provided for @cdBatteryOptimised.
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation can cut the radio link when the screen is off. Set NOTORYX Connect to \"Unrestricted\".'**
  String get cdBatteryOptimised;

  /// No description provided for @cdBackgroundOk.
  ///
  /// In en, this message translates to:
  /// **'The link can stay open with the screen off.'**
  String get cdBackgroundOk;

  /// No description provided for @cdFirmware.
  ///
  /// In en, this message translates to:
  /// **'Firmware'**
  String get cdFirmware;

  /// No description provided for @cdFirmwareTooOld.
  ///
  /// In en, this message translates to:
  /// **'Firmware too old.'**
  String get cdFirmwareTooOld;

  /// No description provided for @cdSupported.
  ///
  /// In en, this message translates to:
  /// **'Supported.'**
  String get cdSupported;

  /// No description provided for @cpFlasherCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied flasher.meshtastic.org. Open it on a computer with the radio plugged in.'**
  String get cpFlasherCopied;

  /// No description provided for @cpFixFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work: {error}'**
  String cpFixFailed(String error);

  /// No description provided for @cpReportCopied.
  ///
  /// In en, this message translates to:
  /// **'Report copied. It holds connection details only: no messages, keys or positions.'**
  String get cpReportCopied;

  /// No description provided for @cpTitle.
  ///
  /// In en, this message translates to:
  /// **'Connection doctor'**
  String get cpTitle;

  /// No description provided for @cpChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get cpChecking;

  /// No description provided for @cpNoProblems.
  ///
  /// In en, this message translates to:
  /// **'No problems found'**
  String get cpNoProblems;

  /// No description provided for @cpProblems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 problem found} other{{count} problems found}}'**
  String cpProblems(int count);

  /// No description provided for @cpStillFails.
  ///
  /// In en, this message translates to:
  /// **'If the radio still won\'t connect, copy the report below and share it.'**
  String get cpStillFails;

  /// No description provided for @cpFixFirst.
  ///
  /// In en, this message translates to:
  /// **'Fix the first problem, then check again.'**
  String get cpFixFirst;

  /// No description provided for @cpCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get cpCheckAgain;

  /// No description provided for @cpCopyReport.
  ///
  /// In en, this message translates to:
  /// **'Copy report'**
  String get cpCopyReport;

  /// No description provided for @cpRecentEvents.
  ///
  /// In en, this message translates to:
  /// **'Recent connection events'**
  String get cpRecentEvents;

  /// No description provided for @cpNoEvents.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Events appear here as the app connects.'**
  String get cpNoEvents;

  /// No description provided for @cpOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get cpOk;

  /// No description provided for @cpProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get cpProblem;

  /// No description provided for @cpUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get cpUnknown;

  /// No description provided for @sntTitle.
  ///
  /// In en, this message translates to:
  /// **'Community moderation'**
  String get sntTitle;

  /// No description provided for @sntToolSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Report spam to NOTORYX moderators and see flagged nodes'**
  String get sntToolSubtitle;

  /// No description provided for @sntIntro.
  ///
  /// In en, this message translates to:
  /// **'Reports go to NOTORYX moderators, who review each one by hand. Approved bans come back as an advisory list: flagged nodes get a label, and nothing on the mesh is blocked.'**
  String get sntIntro;

  /// No description provided for @sntEnable.
  ///
  /// In en, this message translates to:
  /// **'Use community moderation'**
  String get sntEnable;

  /// No description provided for @sntEnableSub.
  ///
  /// In en, this message translates to:
  /// **'Off by default. While it is off, NOTORYX never contacts the moderation service.'**
  String get sntEnableSub;

  /// No description provided for @sntHide.
  ///
  /// In en, this message translates to:
  /// **'Hide messages from flagged senders'**
  String get sntHide;

  /// No description provided for @sntHideSub.
  ///
  /// In en, this message translates to:
  /// **'Channel messages only. You can turn this off at any time.'**
  String get sntHideSub;

  /// No description provided for @sntSynced.
  ///
  /// In en, this message translates to:
  /// **'Ban list updated {time}'**
  String sntSynced(String time);

  /// No description provided for @sntNeverSynced.
  ///
  /// In en, this message translates to:
  /// **'Ban list not downloaded yet'**
  String get sntNeverSynced;

  /// No description provided for @sntFlaggedCount.
  ///
  /// In en, this message translates to:
  /// **'Flagged nodes: {count}'**
  String sntFlaggedCount(int count);

  /// No description provided for @sntQueued.
  ///
  /// In en, this message translates to:
  /// **'Reports waiting to send: {count}'**
  String sntQueued(int count);

  /// No description provided for @sntRefresh.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get sntRefresh;

  /// No description provided for @sntYourNode.
  ///
  /// In en, this message translates to:
  /// **'Your node'**
  String get sntYourNode;

  /// No description provided for @sntYourNodeClear.
  ///
  /// In en, this message translates to:
  /// **'Your node is not flagged.'**
  String get sntYourNodeClear;

  /// No description provided for @sntYourNodeFlagged.
  ///
  /// In en, this message translates to:
  /// **'Your node is flagged (case {caseRef}). If this is a mistake, you can appeal.'**
  String sntYourNodeFlagged(String caseRef);

  /// No description provided for @sntYourNodeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Connect a radio to check your node.'**
  String get sntYourNodeUnknown;

  /// No description provided for @sntAppealPending.
  ///
  /// In en, this message translates to:
  /// **'Your appeal is being reviewed.'**
  String get sntAppealPending;

  /// No description provided for @sntAppeal.
  ///
  /// In en, this message translates to:
  /// **'Appeal'**
  String get sntAppeal;

  /// No description provided for @sntAppealOther.
  ///
  /// In en, this message translates to:
  /// **'Appeal a case by number'**
  String get sntAppealOther;

  /// No description provided for @sntYourReports.
  ///
  /// In en, this message translates to:
  /// **'Your recent reports'**
  String get sntYourReports;

  /// No description provided for @sntStateReview.
  ///
  /// In en, this message translates to:
  /// **'Under review by moderators'**
  String get sntStateReview;

  /// No description provided for @sntStateClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed by moderators'**
  String get sntStateClosed;

  /// No description provided for @sntReport.
  ///
  /// In en, this message translates to:
  /// **'Report to moderators'**
  String get sntReport;

  /// No description provided for @sntReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report {name}'**
  String sntReportTitle(String name);

  /// No description provided for @sntReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or advertising'**
  String get sntReasonSpam;

  /// No description provided for @sntReasonFlooding.
  ///
  /// In en, this message translates to:
  /// **'Flooding the mesh'**
  String get sntReasonFlooding;

  /// No description provided for @sntReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Harassment or abuse'**
  String get sntReasonAbuse;

  /// No description provided for @sntReasonImpersonation.
  ///
  /// In en, this message translates to:
  /// **'Impersonation'**
  String get sntReasonImpersonation;

  /// No description provided for @sntReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sntReasonOther;

  /// No description provided for @sntNote.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get sntNote;

  /// No description provided for @sntIncludeMessage.
  ///
  /// In en, this message translates to:
  /// **'Include this message'**
  String get sntIncludeMessage;

  /// No description provided for @sntSends.
  ///
  /// In en, this message translates to:
  /// **'Sends the node\'s ID and name, your reason and, if ticked, this message. Not your name, key or location.'**
  String get sntSends;

  /// No description provided for @sntSend.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get sntSend;

  /// No description provided for @sntSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent ({caseRef})'**
  String sntSent(String caseRef);

  /// No description provided for @sntQueuedOne.
  ///
  /// In en, this message translates to:
  /// **'No connection. The report will be sent later.'**
  String get sntQueuedOne;

  /// No description provided for @sntRejected.
  ///
  /// In en, this message translates to:
  /// **'Report not accepted: {message}'**
  String sntRejected(String message);

  /// No description provided for @sntOffPrompt.
  ///
  /// In en, this message translates to:
  /// **'Turn on community moderation?'**
  String get sntOffPrompt;

  /// No description provided for @sntTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get sntTurnOn;

  /// No description provided for @sntFlagged.
  ///
  /// In en, this message translates to:
  /// **'Flagged'**
  String get sntFlagged;

  /// No description provided for @sntFlaggedHint.
  ///
  /// In en, this message translates to:
  /// **'Flagged by NOTORYX moderators (case {caseRef}). Advisory only.'**
  String sntFlaggedHint(String caseRef);

  /// No description provided for @sntCaseRef.
  ///
  /// In en, this message translates to:
  /// **'Case number (SNT-1234)'**
  String get sntCaseRef;

  /// No description provided for @sntStatement.
  ///
  /// In en, this message translates to:
  /// **'Why should the ban be lifted?'**
  String get sntStatement;

  /// No description provided for @sntContact.
  ///
  /// In en, this message translates to:
  /// **'Contact (optional, only moderators see it)'**
  String get sntContact;

  /// No description provided for @sntAppealSend.
  ///
  /// In en, this message translates to:
  /// **'Send appeal'**
  String get sntAppealSend;

  /// No description provided for @sntAppealReceived.
  ///
  /// In en, this message translates to:
  /// **'Appeal sent. A moderator will review it.'**
  String get sntAppealReceived;

  /// No description provided for @sntAppealUnknown.
  ///
  /// In en, this message translates to:
  /// **'No Meshtastic case has that number.'**
  String get sntAppealUnknown;

  /// No description provided for @sntAppealNotOpen.
  ///
  /// In en, this message translates to:
  /// **'That case has no active ban, or an appeal is already waiting.'**
  String get sntAppealNotOpen;

  /// No description provided for @sntAppealTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many appeals. Try again in a minute.'**
  String get sntAppealTooMany;

  /// No description provided for @sntFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the moderation service. Try again later.'**
  String get sntFailed;

  /// No description provided for @pvSent7.
  ///
  /// In en, this message translates to:
  /// **'Reports, appeals and ban-list checks to NOTORYX moderators through sentinel-relay.meshmayhem.org, only if you turn on Community moderation'**
  String get pvSent7;

  /// No description provided for @psTitle.
  ///
  /// In en, this message translates to:
  /// **'Find a place'**
  String get psTitle;

  /// No description provided for @psHint.
  ///
  /// In en, this message translates to:
  /// **'Node, waypoint or place name'**
  String get psHint;

  /// No description provided for @psNoLocal.
  ///
  /// In en, this message translates to:
  /// **'No nodes or waypoints match. Try searching online.'**
  String get psNoLocal;

  /// No description provided for @psOnlineNote.
  ///
  /// In en, this message translates to:
  /// **'Searching online sends what you typed to OpenStreetMap\'s Nominatim service, which also sees your IP address. It needs internet access.'**
  String get psOnlineNote;

  /// No description provided for @psSearchOnline.
  ///
  /// In en, this message translates to:
  /// **'Search online'**
  String get psSearchOnline;

  /// No description provided for @psTooSoon.
  ///
  /// In en, this message translates to:
  /// **'Wait a second before searching online again.'**
  String get psTooSoon;

  /// No description provided for @psOnlineFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search online. Check the phone has internet access and try again.'**
  String get psOnlineFailed;

  /// No description provided for @psNoOnline.
  ///
  /// In en, this message translates to:
  /// **'No places found online.'**
  String get psNoOnline;

  /// No description provided for @psAttribution.
  ///
  /// In en, this message translates to:
  /// **'Place data © OpenStreetMap contributors'**
  String get psAttribution;

  /// No description provided for @psKindNode.
  ///
  /// In en, this message translates to:
  /// **'Node'**
  String get psKindNode;

  /// No description provided for @psKindWaypoint.
  ///
  /// In en, this message translates to:
  /// **'Waypoint'**
  String get psKindWaypoint;

  /// No description provided for @psKindOnline.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get psKindOnline;

  /// No description provided for @mapFindPlace.
  ///
  /// In en, this message translates to:
  /// **'Find a place'**
  String get mapFindPlace;

  /// No description provided for @mapFoundPin.
  ///
  /// In en, this message translates to:
  /// **'Found: {name}'**
  String mapFoundPin(String name);

  /// No description provided for @pvSent8.
  ///
  /// In en, this message translates to:
  /// **'What you type into Find a place, to OpenStreetMap\'s Nominatim service, only when you press Search online; it sees your IP address'**
  String get pvSent8;

  /// No description provided for @takReceiveTitle.
  ///
  /// In en, this message translates to:
  /// **'From ATAK'**
  String get takReceiveTitle;

  /// No description provided for @takReceiveIntro.
  ///
  /// In en, this message translates to:
  /// **'Shows markers that ATAK on this phone shares, such as team members and map points, on this app\'s map. They stay on this phone and are never sent over the mesh.'**
  String get takReceiveIntro;

  /// No description provided for @takReceiveSwitch.
  ///
  /// In en, this message translates to:
  /// **'Show ATAK markers on the map'**
  String get takReceiveSwitch;

  /// No description provided for @takReceivePort.
  ///
  /// In en, this message translates to:
  /// **'UDP port to listen on'**
  String get takReceivePort;

  /// No description provided for @takReceiveStatus.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Listening. No markers yet.} one{Showing {count} marker} other{Showing {count} markers}}'**
  String takReceiveStatus(int count);

  /// No description provided for @takReceiveProblem.
  ///
  /// In en, this message translates to:
  /// **'Could not listen: {error}'**
  String takReceiveProblem(String error);

  /// No description provided for @takReceiveHowTo.
  ///
  /// In en, this message translates to:
  /// **'In ATAK, open Settings, then Network Preferences, then Manage Outputs, and add a UDP output to 127.0.0.1 on this port. Markers disappear when ATAK says they are stale.'**
  String get takReceiveHowTo;

  /// No description provided for @takLanReceiveIntro.
  ///
  /// In en, this message translates to:
  /// **'Shows markers that ATAK shares via multicast on your local Wi-Fi network, such as team members and map points.'**
  String get takLanReceiveIntro;

  /// No description provided for @takLanReceiveHowTo.
  ///
  /// In en, this message translates to:
  /// **'In ATAK, open Settings, then Network Preferences, then Manage Outputs, and add a UDP Multicast output to group 239.2.3.1 on this port. Port 6969 is the standard ATAK SA multicast port. Markers disappear when ATAK says they are stale.'**
  String get takLanReceiveHowTo;

  /// No description provided for @takClear.
  ///
  /// In en, this message translates to:
  /// **'Clear markers'**
  String get takClear;

  /// No description provided for @takFriendly.
  ///
  /// In en, this message translates to:
  /// **'Friendly'**
  String get takFriendly;

  /// No description provided for @takHostile.
  ///
  /// In en, this message translates to:
  /// **'Hostile'**
  String get takHostile;

  /// No description provided for @takNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get takNeutral;

  /// No description provided for @takUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get takUnknown;

  /// No description provided for @takPoint.
  ///
  /// In en, this message translates to:
  /// **'Map point'**
  String get takPoint;

  /// No description provided for @mapTakPin.
  ///
  /// In en, this message translates to:
  /// **'ATAK {kind}: {callsign}'**
  String mapTakPin(String kind, String callsign);

  /// No description provided for @mapTakUpdated.
  ///
  /// In en, this message translates to:
  /// **'From ATAK, updated {time}. Shown until {stale}.'**
  String mapTakUpdated(String time, String stale);

  /// No description provided for @takSamePort.
  ///
  /// In en, this message translates to:
  /// **'Use a different port from the one positions are sent to.'**
  String get takSamePort;

  /// No description provided for @nodesFavoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Favorites only'**
  String get nodesFavoritesOnly;

  /// No description provided for @nodesNoFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get nodesNoFavorites;

  /// No description provided for @nodesNoFavoritesHint.
  ///
  /// In en, this message translates to:
  /// **'Open a node and tap its star to trust it. Favorites only then shows just the people you trust.'**
  String get nodesNoFavoritesHint;

  /// No description provided for @mapShowAllNodes.
  ///
  /// In en, this message translates to:
  /// **'Show all nodes'**
  String get mapShowAllNodes;

  /// No description provided for @topologyTitle.
  ///
  /// In en, this message translates to:
  /// **'Network diagram'**
  String get topologyTitle;

  /// No description provided for @topologyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to draw yet. Nodes appear once your radio knows how many hops away they are, or a node sends Neighbor Info.'**
  String get topologyEmpty;

  /// No description provided for @topologyHint.
  ///
  /// In en, this message translates to:
  /// **'Your radio is in the middle and each ring is one more hop. Lines are links from Neighbor Info reports (bolder = better signal) and nodes your radio hears directly. Tap a dot to open the node.'**
  String get topologyHint;

  /// No description provided for @topologyNoReports.
  ///
  /// In en, this message translates to:
  /// **'No Neighbor Info reports yet, so only nodes heard directly have lines. Turn on the Neighbor Info module on your radios to see more links.'**
  String get topologyNoReports;

  /// No description provided for @topologyRing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Heard directly} =1{1 hop away} other{{count} hops away}}'**
  String topologyRing(int count);

  /// No description provided for @topologyLinks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 link} other{{count} links}}'**
  String topologyLinks(int count);

  /// No description provided for @topologySemantics.
  ///
  /// In en, this message translates to:
  /// **'Network diagram: {count} nodes on {rings} rings around your radio.'**
  String topologySemantics(int count, int rings);

  /// No description provided for @mapRouteWatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Off-route alert'**
  String get mapRouteWatchTitle;

  /// No description provided for @mapRouteWatchLimit.
  ///
  /// In en, this message translates to:
  /// **'Alert when someone is farther than'**
  String get mapRouteWatchLimit;

  /// No description provided for @mapRouteWatchWho.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get mapRouteWatchWho;

  /// No description provided for @mapRouteWatchHint.
  ///
  /// In en, this message translates to:
  /// **'Each watched person who has been on the route alerts once when they go past the limit, and again only after coming back. The alert keeps working after the route\'s waypoints expire. One route at a time.'**
  String get mapRouteWatchHint;

  /// No description provided for @mapRouteWatchStart.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get mapRouteWatchStart;

  /// No description provided for @mapRouteWatchStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get mapRouteWatchStop;

  /// No description provided for @mapRouteWatching.
  ///
  /// In en, this message translates to:
  /// **'Watching {name} • alert past {distance}'**
  String mapRouteWatching(String name, String distance);

  /// No description provided for @njTitle.
  ///
  /// In en, this message translates to:
  /// **'Node journal'**
  String get njTitle;

  /// No description provided for @njToolSub.
  ///
  /// In en, this message translates to:
  /// **'Every node this phone has heard, and how it behaves'**
  String get njToolSub;

  /// No description provided for @njSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Kept on this phone across every radio. Labels are best guesses from what was heard.'**
  String get njSubtitle;

  /// No description provided for @njStorageProblem.
  ///
  /// In en, this message translates to:
  /// **'The journal couldn\'t be read from storage. New entries are kept until the app closes.'**
  String get njStorageProblem;

  /// No description provided for @njEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing heard yet'**
  String get njEmptyTitle;

  /// No description provided for @njEmptyDetail.
  ///
  /// In en, this message translates to:
  /// **'Nodes appear here the first time a radio hears them.'**
  String get njEmptyDetail;

  /// No description provided for @njSearch.
  ///
  /// In en, this message translates to:
  /// **'Search names, IDs and tags'**
  String get njSearch;

  /// No description provided for @njAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get njAll;

  /// No description provided for @njCount.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total}'**
  String njCount(int shown, int total);

  /// No description provided for @njNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No nodes match.'**
  String get njNoMatch;

  /// No description provided for @njLearning.
  ///
  /// In en, this message translates to:
  /// **'Still learning'**
  String get njLearning;

  /// No description provided for @njLastHeard.
  ///
  /// In en, this message translates to:
  /// **'Last heard {time}'**
  String njLastHeard(String time);

  /// No description provided for @njFirstHeard.
  ///
  /// In en, this message translates to:
  /// **'First heard {time}'**
  String njFirstHeard(String time);

  /// No description provided for @njStats.
  ///
  /// In en, this message translates to:
  /// **'Heard {heard} times on {days} days'**
  String njStats(int heard, int days);

  /// No description provided for @njSteadyRelay.
  ///
  /// In en, this message translates to:
  /// **'Always-on relay'**
  String get njSteadyRelay;

  /// No description provided for @njRoamer.
  ///
  /// In en, this message translates to:
  /// **'Roamer'**
  String get njRoamer;

  /// No description provided for @njRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular visitor'**
  String get njRegular;

  /// No description provided for @njRarelyHeard.
  ///
  /// In en, this message translates to:
  /// **'Rarely heard'**
  String get njRarelyHeard;

  /// No description provided for @njNewcomer.
  ///
  /// In en, this message translates to:
  /// **'Newcomer'**
  String get njNewcomer;

  /// No description provided for @njGoneQuiet.
  ///
  /// In en, this message translates to:
  /// **'Gone quiet'**
  String get njGoneQuiet;

  /// No description provided for @njInternetLinked.
  ///
  /// In en, this message translates to:
  /// **'Internet-linked'**
  String get njInternetLinked;

  /// No description provided for @njConfLow.
  ///
  /// In en, this message translates to:
  /// **'Low confidence'**
  String get njConfLow;

  /// No description provided for @njConfMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium confidence'**
  String get njConfMedium;

  /// No description provided for @njConfHigh.
  ///
  /// In en, this message translates to:
  /// **'High confidence'**
  String get njConfHigh;

  /// No description provided for @njEvHoursOnAir.
  ///
  /// In en, this message translates to:
  /// **'On the air in {a} of the last {b} hours'**
  String njEvHoursOnAir(int a, int b);

  /// No description provided for @njEvPlacesSpread.
  ///
  /// In en, this message translates to:
  /// **'Reported {count} places up to {distance} apart'**
  String njEvPlacesSpread(int count, String distance);

  /// No description provided for @njEvStaysPut.
  ///
  /// In en, this message translates to:
  /// **'Reported positions stay within {distance}'**
  String njEvStaysPut(String distance);

  /// No description provided for @njEvExternalPower.
  ///
  /// In en, this message translates to:
  /// **'{count} updates said it runs on external power'**
  String njEvExternalPower(int count);

  /// No description provided for @njEvDaysHeard.
  ///
  /// In en, this message translates to:
  /// **'Heard on {count} different days'**
  String njEvDaysHeard(int count);

  /// No description provided for @njEvFewHours.
  ///
  /// In en, this message translates to:
  /// **'Heard in only {hours} hours over {days} days'**
  String njEvFewHours(int hours, int days);

  /// No description provided for @njEvFirstHeard.
  ///
  /// In en, this message translates to:
  /// **'First heard {hours} hours ago'**
  String njEvFirstHeard(int hours);

  /// No description provided for @njEvSilentDays.
  ///
  /// In en, this message translates to:
  /// **'Silent for {days} days'**
  String njEvSilentDays(int days);

  /// No description provided for @njEvViaInternet.
  ///
  /// In en, this message translates to:
  /// **'{a} of {b} updates came over the internet'**
  String njEvViaInternet(int a, int b);

  /// No description provided for @njWhy.
  ///
  /// In en, this message translates to:
  /// **'What it tends to do'**
  String get njWhy;

  /// No description provided for @njNoLabels.
  ///
  /// In en, this message translates to:
  /// **'Not enough heard yet to describe this node.'**
  String get njNoLabels;

  /// No description provided for @njTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get njTags;

  /// No description provided for @njAddTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get njAddTag;

  /// No description provided for @njAddThisTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag {tag}'**
  String njAddThisTag(String tag);

  /// No description provided for @njRemoveTag.
  ///
  /// In en, this message translates to:
  /// **'Remove tag {tag}'**
  String njRemoveTag(String tag);

  /// No description provided for @njNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get njNotes;

  /// No description provided for @njNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything worth remembering about this node'**
  String get njNoteHint;

  /// No description provided for @njSaveNote.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get njSaveNote;

  /// No description provided for @njSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get njSaved;

  /// No description provided for @njSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. The change is kept until the app closes.'**
  String get njSaveFailed;

  /// No description provided for @drTitle.
  ///
  /// In en, this message translates to:
  /// **'Day replay'**
  String get drTitle;

  /// No description provided for @drToolSub.
  ///
  /// In en, this message translates to:
  /// **'Play back where your team went on a chosen day'**
  String get drToolSub;

  /// No description provided for @drSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trip contacts and this radio, kept on this phone for 14 days.'**
  String get drSubtitle;

  /// No description provided for @drEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No days recorded yet'**
  String get drEmptyTitle;

  /// No description provided for @drEmptyDetail.
  ///
  /// In en, this message translates to:
  /// **'Add people as trip contacts. Their positions are kept by day from then on.'**
  String get drEmptyDetail;

  /// No description provided for @drDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get drDay;

  /// No description provided for @drNoPositions.
  ///
  /// In en, this message translates to:
  /// **'No positions on this day.'**
  String get drNoPositions;

  /// No description provided for @drPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get drPlay;

  /// No description provided for @drPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get drPause;

  /// No description provided for @drAt.
  ///
  /// In en, this message translates to:
  /// **'At {time}'**
  String drAt(String time);

  /// No description provided for @drSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get drSpeed;

  /// No description provided for @drSpeedTimes.
  ///
  /// In en, this message translates to:
  /// **'{times}×'**
  String drSpeedTimes(int times);

  /// No description provided for @drWho.
  ///
  /// In en, this message translates to:
  /// **'Team at this time'**
  String get drWho;

  /// No description provided for @drNotYet.
  ///
  /// In en, this message translates to:
  /// **'First position at {time}'**
  String drNotYet(String time);

  /// No description provided for @drMoving.
  ///
  /// In en, this message translates to:
  /// **'On the move, last report {time}'**
  String drMoving(String time);

  /// No description provided for @drStill.
  ///
  /// In en, this message translates to:
  /// **'Last report {time}'**
  String drStill(String time);

  /// No description provided for @drCovered.
  ///
  /// In en, this message translates to:
  /// **'Covered {distance} so far'**
  String drCovered(String distance);

  /// No description provided for @drMapSummary.
  ///
  /// In en, this message translates to:
  /// **'Map of {count} team members at {time}. Their positions are listed below.'**
  String drMapSummary(int count, String time);

  /// No description provided for @clTitle.
  ///
  /// In en, this message translates to:
  /// **'Checklists'**
  String get clTitle;

  /// No description provided for @clToolSub.
  ///
  /// In en, this message translates to:
  /// **'Reusable checklists that work offline, with saved records'**
  String get clToolSub;

  /// No description provided for @auTitle.
  ///
  /// In en, this message translates to:
  /// **'Automations'**
  String get auTitle;

  /// No description provided for @auToolSub.
  ///
  /// In en, this message translates to:
  /// **'Rules that send, alert or change channel when something happens'**
  String get auToolSub;

  /// No description provided for @auSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rules run on this phone while a radio is connected. Messages they send start with [auto] so other automations ignore them. Each rule waits its cooldown, and all rules together run at most 30 times an hour.'**
  String get auSubtitle;

  /// No description provided for @auNotReady.
  ///
  /// In en, this message translates to:
  /// **'Rules run only while a radio is connected and ready.'**
  String get auNotReady;

  /// No description provided for @auStorageProblem.
  ///
  /// In en, this message translates to:
  /// **'Saved automations couldn\'t be read or saved.'**
  String get auStorageProblem;

  /// No description provided for @auWebhooks.
  ///
  /// In en, this message translates to:
  /// **'Allow web requests'**
  String get auWebhooks;

  /// No description provided for @auWebhooksSub.
  ///
  /// In en, this message translates to:
  /// **'Needs internet. Webhook actions send what happened to the address you give. Off until you turn it on.'**
  String get auWebhooksSub;

  /// No description provided for @auRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get auRules;

  /// No description provided for @auEmpty.
  ///
  /// In en, this message translates to:
  /// **'No automations yet.'**
  String get auEmpty;

  /// No description provided for @auNew.
  ///
  /// In en, this message translates to:
  /// **'New automation'**
  String get auNew;

  /// No description provided for @auEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit automation'**
  String get auEdit;

  /// No description provided for @auToggle.
  ///
  /// In en, this message translates to:
  /// **'{name} on'**
  String auToggle(String name);

  /// No description provided for @auWhenAny.
  ///
  /// In en, this message translates to:
  /// **'When any: {list}'**
  String auWhenAny(String list);

  /// No description provided for @auWhenAll.
  ///
  /// In en, this message translates to:
  /// **'When all: {list}'**
  String auWhenAll(String list);

  /// No description provided for @auThen.
  ///
  /// In en, this message translates to:
  /// **'Then: {list}'**
  String auThen(String list);

  /// No description provided for @auNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'Needs internet'**
  String get auNeedsInternet;

  /// No description provided for @auWebOffNote.
  ///
  /// In en, this message translates to:
  /// **'Needs internet. Web requests are off, so this won\'t run until you allow them.'**
  String get auWebOffNote;

  /// No description provided for @auActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get auActivity;

  /// No description provided for @auNoActivity.
  ///
  /// In en, this message translates to:
  /// **'Nothing has run yet.'**
  String get auNoActivity;

  /// No description provided for @auRunOk.
  ///
  /// In en, this message translates to:
  /// **'{rule}: {action}'**
  String auRunOk(String rule, String action);

  /// No description provided for @auRunFailed.
  ///
  /// In en, this message translates to:
  /// **'{rule}: {action} (didn\'t run: {problem})'**
  String auRunFailed(String rule, String action, String problem);

  /// No description provided for @auProblemNotConnected.
  ///
  /// In en, this message translates to:
  /// **'radio not connected'**
  String get auProblemNotConnected;

  /// No description provided for @auProblemWebOff.
  ///
  /// In en, this message translates to:
  /// **'web requests are off'**
  String get auProblemWebOff;

  /// No description provided for @auProblemHttp.
  ///
  /// In en, this message translates to:
  /// **'server answered {status}'**
  String auProblemHttp(int status);

  /// No description provided for @auProblemFailed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get auProblemFailed;

  /// No description provided for @auName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get auName;

  /// No description provided for @auNeedAll.
  ///
  /// In en, this message translates to:
  /// **'Give it a name, at least one trigger and at least one action.'**
  String get auNeedAll;

  /// No description provided for @auMatch.
  ///
  /// In en, this message translates to:
  /// **'Run when'**
  String get auMatch;

  /// No description provided for @auMatchAny.
  ///
  /// In en, this message translates to:
  /// **'Any trigger (OR)'**
  String get auMatchAny;

  /// No description provided for @auMatchAll.
  ///
  /// In en, this message translates to:
  /// **'All triggers (AND)'**
  String get auMatchAll;

  /// No description provided for @auTriggers.
  ///
  /// In en, this message translates to:
  /// **'Triggers'**
  String get auTriggers;

  /// No description provided for @auActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get auActions;

  /// No description provided for @auAddTrigger.
  ///
  /// In en, this message translates to:
  /// **'Add trigger'**
  String get auAddTrigger;

  /// No description provided for @auAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add action'**
  String get auAddAction;

  /// No description provided for @auRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get auRemove;

  /// No description provided for @auCooldown.
  ///
  /// In en, this message translates to:
  /// **'Wait at least this long between runs'**
  String get auCooldown;

  /// No description provided for @auMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} minute} other{{count} minutes}}'**
  String auMinutes(int count);

  /// No description provided for @auSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get auSave;

  /// No description provided for @auDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete automation'**
  String get auDelete;

  /// No description provided for @auCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get auCancel;

  /// No description provided for @auAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get auAdd;

  /// No description provided for @auKindBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery low'**
  String get auKindBattery;

  /// No description provided for @auKindTime.
  ///
  /// In en, this message translates to:
  /// **'Time of day'**
  String get auKindTime;

  /// No description provided for @auKindZone.
  ///
  /// In en, this message translates to:
  /// **'Geofence zone'**
  String get auKindZone;

  /// No description provided for @auKindMessage.
  ///
  /// In en, this message translates to:
  /// **'Message received'**
  String get auKindMessage;

  /// No description provided for @auKindPresence.
  ///
  /// In en, this message translates to:
  /// **'Node online or offline'**
  String get auKindPresence;

  /// No description provided for @auKindSend.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get auKindSend;

  /// No description provided for @auKindAlert.
  ///
  /// In en, this message translates to:
  /// **'Show alert'**
  String get auKindAlert;

  /// No description provided for @auKindChannel.
  ///
  /// In en, this message translates to:
  /// **'Change channel (add from link)'**
  String get auKindChannel;

  /// No description provided for @auKindSound.
  ///
  /// In en, this message translates to:
  /// **'Play alert sound'**
  String get auKindSound;

  /// No description provided for @auKindWebhook.
  ///
  /// In en, this message translates to:
  /// **'Webhook (needs internet)'**
  String get auKindWebhook;

  /// No description provided for @auTrigBattery.
  ///
  /// In en, this message translates to:
  /// **'{node} battery below {percent}%'**
  String auTrigBattery(String node, int percent);

  /// No description provided for @auTrigTime.
  ///
  /// In en, this message translates to:
  /// **'Every day at {time}'**
  String auTrigTime(String time);

  /// No description provided for @auTrigTimeDays.
  ///
  /// In en, this message translates to:
  /// **'At {time} on {days}'**
  String auTrigTimeDays(String time, String days);

  /// No description provided for @auTrigZoneEnter.
  ///
  /// In en, this message translates to:
  /// **'{who} enters {zone}'**
  String auTrigZoneEnter(String who, String zone);

  /// No description provided for @auTrigZoneLeave.
  ///
  /// In en, this message translates to:
  /// **'{who} leaves {zone}'**
  String auTrigZoneLeave(String who, String zone);

  /// No description provided for @auZoneMissing.
  ///
  /// In en, this message translates to:
  /// **'a deleted zone'**
  String get auZoneMissing;

  /// No description provided for @auAnyNode.
  ///
  /// In en, this message translates to:
  /// **'Any node'**
  String get auAnyNode;

  /// No description provided for @auTrigMessageAny.
  ///
  /// In en, this message translates to:
  /// **'Any message received'**
  String get auTrigMessageAny;

  /// No description provided for @auTrigMessageHas.
  ///
  /// In en, this message translates to:
  /// **'Message containing “{text}”'**
  String auTrigMessageHas(String text);

  /// No description provided for @auTrigOnline.
  ///
  /// In en, this message translates to:
  /// **'{node} back after {minutes} min quiet'**
  String auTrigOnline(String node, int minutes);

  /// No description provided for @auTrigOffline.
  ///
  /// In en, this message translates to:
  /// **'{node} quiet for {minutes} min'**
  String auTrigOffline(String node, int minutes);

  /// No description provided for @auActSend.
  ///
  /// In en, this message translates to:
  /// **'Send to {target}: {text}'**
  String auActSend(String target, String text);

  /// No description provided for @auActAlert.
  ///
  /// In en, this message translates to:
  /// **'Alert: {text}'**
  String auActAlert(String text);

  /// No description provided for @auActWebhook.
  ///
  /// In en, this message translates to:
  /// **'Web request to {host}'**
  String auActWebhook(String host);

  /// No description provided for @auNode.
  ///
  /// In en, this message translates to:
  /// **'Node'**
  String get auNode;

  /// No description provided for @auBelow.
  ///
  /// In en, this message translates to:
  /// **'Below'**
  String get auBelow;

  /// No description provided for @auTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get auTime;

  /// No description provided for @auDays.
  ///
  /// In en, this message translates to:
  /// **'Days (none picked means every day)'**
  String get auDays;

  /// No description provided for @auZone.
  ///
  /// In en, this message translates to:
  /// **'Zone'**
  String get auZone;

  /// No description provided for @auNoZones.
  ///
  /// In en, this message translates to:
  /// **'No zones yet. Add a geofence zone on the map first.'**
  String get auNoZones;

  /// No description provided for @auEnters.
  ///
  /// In en, this message translates to:
  /// **'Enters'**
  String get auEnters;

  /// No description provided for @auLeaves.
  ///
  /// In en, this message translates to:
  /// **'Leaves'**
  String get auLeaves;

  /// No description provided for @auContains.
  ///
  /// In en, this message translates to:
  /// **'Containing (optional)'**
  String get auContains;

  /// No description provided for @auDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct messages only'**
  String get auDirect;

  /// No description provided for @auChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get auChannel;

  /// No description provided for @auChannelN.
  ///
  /// In en, this message translates to:
  /// **'Channel {index}'**
  String auChannelN(int index);

  /// No description provided for @auAnywhere.
  ///
  /// In en, this message translates to:
  /// **'Any channel'**
  String get auAnywhere;

  /// No description provided for @auGoesQuiet.
  ///
  /// In en, this message translates to:
  /// **'Goes quiet'**
  String get auGoesQuiet;

  /// No description provided for @auComesBack.
  ///
  /// In en, this message translates to:
  /// **'Comes back'**
  String get auComesBack;

  /// No description provided for @auAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get auAfter;

  /// No description provided for @auEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone on a channel'**
  String get auEveryone;

  /// No description provided for @auOneNode.
  ///
  /// In en, this message translates to:
  /// **'One node'**
  String get auOneNode;

  /// No description provided for @auMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get auMessage;

  /// No description provided for @auAlertText.
  ///
  /// In en, this message translates to:
  /// **'Alert text'**
  String get auAlertText;

  /// No description provided for @auPlaceholders.
  ///
  /// In en, this message translates to:
  /// **'You can use {list}.'**
  String auPlaceholders(String list);

  /// No description provided for @auLink.
  ///
  /// In en, this message translates to:
  /// **'Channel share link'**
  String get auLink;

  /// No description provided for @auLinkHint.
  ///
  /// In en, this message translates to:
  /// **'Adds the link\'s channels to the radio and keeps the ones already there.'**
  String get auLinkHint;

  /// No description provided for @auBadLink.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a channel share link.'**
  String get auBadLink;

  /// No description provided for @auUrl.
  ///
  /// In en, this message translates to:
  /// **'Web address (https://…)'**
  String get auUrl;

  /// No description provided for @auBadUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a full http or https address.'**
  String get auBadUrl;

  /// No description provided for @clSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this phone. Each finished run is kept with its times and can be exported.'**
  String get clSubtitle;

  /// No description provided for @clStorageProblem.
  ///
  /// In en, this message translates to:
  /// **'Saved checklists couldn\'t be read. Changes are kept until the app closes and nothing stored is overwritten.'**
  String get clStorageProblem;

  /// No description provided for @clInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get clInProgress;

  /// No description provided for @clChecklists.
  ///
  /// In en, this message translates to:
  /// **'Checklists'**
  String get clChecklists;

  /// No description provided for @clCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get clCompleted;

  /// No description provided for @clEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No checklists yet'**
  String get clEmptyTitle;

  /// No description provided for @clEmptyDetail.
  ///
  /// In en, this message translates to:
  /// **'Make your own, or start from two common ones.'**
  String get clEmptyDetail;

  /// No description provided for @clAddStarters.
  ///
  /// In en, this message translates to:
  /// **'Add starter checklists'**
  String get clAddStarters;

  /// No description provided for @clStarterRadio.
  ///
  /// In en, this message translates to:
  /// **'Radio check'**
  String get clStarterRadio;

  /// No description provided for @clStarterRadio0.
  ///
  /// In en, this message translates to:
  /// **'Battery above half'**
  String get clStarterRadio0;

  /// No description provided for @clStarterRadio1.
  ///
  /// In en, this message translates to:
  /// **'Channel and region match the team'**
  String get clStarterRadio1;

  /// No description provided for @clStarterRadio2.
  ///
  /// In en, this message translates to:
  /// **'Position sharing set as agreed'**
  String get clStarterRadio2;

  /// No description provided for @clStarterRadio3.
  ///
  /// In en, this message translates to:
  /// **'Test message delivered'**
  String get clStarterRadio3;

  /// No description provided for @clStarterRadio4.
  ///
  /// In en, this message translates to:
  /// **'Spare power packed'**
  String get clStarterRadio4;

  /// No description provided for @clNew.
  ///
  /// In en, this message translates to:
  /// **'New checklist'**
  String get clNew;

  /// No description provided for @clEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit checklist'**
  String get clEdit;

  /// No description provided for @clEditNamed.
  ///
  /// In en, this message translates to:
  /// **'Edit {name}'**
  String clEditNamed(String name);

  /// No description provided for @clStartNamed.
  ///
  /// In en, this message translates to:
  /// **'Start {name}'**
  String clStartNamed(String name);

  /// No description provided for @clSteps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 step} other{{count} steps}}'**
  String clSteps(int count);

  /// No description provided for @clProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String clProgress(int done, int total);

  /// No description provided for @clName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get clName;

  /// No description provided for @clStepsLabel.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get clStepsLabel;

  /// No description provided for @clStepN.
  ///
  /// In en, this message translates to:
  /// **'Step {n}'**
  String clStepN(int n);

  /// No description provided for @clMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move step {n} up'**
  String clMoveUp(int n);

  /// No description provided for @clMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move step {n} down'**
  String clMoveDown(int n);

  /// No description provided for @clRemoveStep.
  ///
  /// In en, this message translates to:
  /// **'Remove step {n}'**
  String clRemoveStep(int n);

  /// No description provided for @clAddStep.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get clAddStep;

  /// No description provided for @clNeedTitleAndStep.
  ///
  /// In en, this message translates to:
  /// **'Give the checklist a name and at least one step.'**
  String get clNeedTitleAndStep;

  /// No description provided for @clSave.
  ///
  /// In en, this message translates to:
  /// **'Save checklist'**
  String get clSave;

  /// No description provided for @clDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get clDelete;

  /// No description provided for @clCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get clCancel;

  /// No description provided for @clDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this checklist?'**
  String get clDeleteTitle;

  /// No description provided for @clDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Records of earlier runs are kept.'**
  String get clDeleteBody;

  /// No description provided for @clStarted.
  ///
  /// In en, this message translates to:
  /// **'Started {time}'**
  String clStarted(String time);

  /// No description provided for @clFinishedAt.
  ///
  /// In en, this message translates to:
  /// **'Finished {time}'**
  String clFinishedAt(String time);

  /// No description provided for @clTickedAt.
  ///
  /// In en, this message translates to:
  /// **'Done {time}'**
  String clTickedAt(String time);

  /// No description provided for @clNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get clNote;

  /// No description provided for @clNoNote.
  ///
  /// In en, this message translates to:
  /// **'No note.'**
  String get clNoNote;

  /// No description provided for @clNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything to remember about this run'**
  String get clNoteHint;

  /// No description provided for @clFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish and save record'**
  String get clFinish;

  /// No description provided for @clFinishEarlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish with steps left?'**
  String get clFinishEarlyTitle;

  /// No description provided for @clFinishEarlyBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 step is not done. It is saved as not done.} other{{count} steps are not done. They are saved as not done.}}'**
  String clFinishEarlyBody(int count);

  /// No description provided for @clKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get clKeepGoing;

  /// No description provided for @clExport.
  ///
  /// In en, this message translates to:
  /// **'Export record'**
  String get clExport;

  /// No description provided for @clExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet (CSV)'**
  String get clExportCsv;

  /// No description provided for @clExportJson.
  ///
  /// In en, this message translates to:
  /// **'Data file (JSON)'**
  String get clExportJson;

  /// No description provided for @clExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the share sheet.'**
  String get clExportFailed;

  /// No description provided for @nodesLookalike.
  ///
  /// In en, this message translates to:
  /// **'Name looks like {name}'**
  String nodesLookalike(String name);

  /// No description provided for @chatsLookalikeBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is a different radio from {trusted}, but its name looks almost the same. Anyone can pick any name, so check with {trusted}\'s owner before trusting it.'**
  String chatsLookalikeBody(String name, String trusted);

  /// No description provided for @tsShare.
  ///
  /// In en, this message translates to:
  /// **'Share trip plan'**
  String get tsShare;

  /// No description provided for @tsReturnPrompt.
  ///
  /// In en, this message translates to:
  /// **'When do you expect to be back? (optional)'**
  String get tsReturnPrompt;

  /// No description provided for @tsMyRadioUnknown.
  ///
  /// In en, this message translates to:
  /// **'My radio: not connected when this was made'**
  String get tsMyRadioUnknown;

  /// No description provided for @tsNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Trip not started yet'**
  String get tsNotStarted;

  /// No description provided for @tsContacts.
  ///
  /// In en, this message translates to:
  /// **'People with me (trip contacts) and their radios:'**
  String get tsContacts;

  /// No description provided for @tsNoContacts.
  ///
  /// In en, this message translates to:
  /// **'none set'**
  String get tsNoContacts;

  /// No description provided for @tsIfNoContact.
  ///
  /// In en, this message translates to:
  /// **'If you haven\'t heard from me by the time I expect to be back, try to reach me and the people above. If you still can\'t, call the local emergency number and give them this plan.'**
  String get tsIfNoContact;

  /// No description provided for @tsFooter.
  ///
  /// In en, this message translates to:
  /// **'Made with NOTORYX Connect. Off-grid radios can be out of range for hours; silence alone doesn\'t mean something is wrong.'**
  String get tsFooter;

  /// No description provided for @tsTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip plan: {name}'**
  String tsTitle(String name);

  /// No description provided for @tsMyRadio.
  ///
  /// In en, this message translates to:
  /// **'My radio: {name} ({id})'**
  String tsMyRadio(String name, String id);

  /// No description provided for @tsStarted.
  ///
  /// In en, this message translates to:
  /// **'Trip started: {time}'**
  String tsStarted(String time);

  /// No description provided for @tsReturnBy.
  ///
  /// In en, this message translates to:
  /// **'Expected back: {when}'**
  String tsReturnBy(String when);

  /// No description provided for @tsLastCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Last check-in: {label} at {time}'**
  String tsLastCheckIn(String label, String time);

  /// No description provided for @tsLastPosition.
  ///
  /// In en, this message translates to:
  /// **'Last known position: {coords}'**
  String tsLastPosition(String coords);

  /// No description provided for @tsOverdueRule.
  ///
  /// In en, this message translates to:
  /// **'My app warns our group if anyone is silent for {minutes} minutes.'**
  String tsOverdueRule(int minutes);

  /// No description provided for @ldTitle.
  ///
  /// In en, this message translates to:
  /// **'Local mesh discovery'**
  String get ldTitle;

  /// No description provided for @ldPlanOnly.
  ///
  /// In en, this message translates to:
  /// **'Plan only — scanning is not enabled. No radio settings are changed and no packets are transmitted.'**
  String get ldPlanOnly;

  /// No description provided for @ldPresets.
  ///
  /// In en, this message translates to:
  /// **'LoRa presets'**
  String get ldPresets;

  /// No description provided for @ldListenPer.
  ///
  /// In en, this message translates to:
  /// **'Listen per preset: {minutes} minutes'**
  String ldListenPer(int minutes);

  /// No description provided for @ldSelectPreset.
  ///
  /// In en, this message translates to:
  /// **'Select at least one preset.'**
  String get ldSelectPreset;

  /// No description provided for @ldEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated listening time: {minutes} minutes'**
  String ldEstimate(int minutes);

  /// No description provided for @ldStartScan.
  ///
  /// In en, this message translates to:
  /// **'Start scan (not yet available)'**
  String get ldStartScan;

  /// No description provided for @ldAlreadyHeard.
  ///
  /// In en, this message translates to:
  /// **'Already heard on connected radio'**
  String get ldAlreadyHeard;

  /// No description provided for @ldObserved.
  ///
  /// In en, this message translates to:
  /// **'{count} observed nodes — existing radio data only; no scan has started.'**
  String ldObserved(int count);

  /// No description provided for @ldLastHeard.
  ///
  /// In en, this message translates to:
  /// **'Last heard: {date} {time}'**
  String ldLastHeard(String date, String time);

  /// No description provided for @lpHeightRange.
  ///
  /// In en, this message translates to:
  /// **'Antenna heights must be between 0 and 300 m.'**
  String get lpHeightRange;

  /// No description provided for @lpTerrainFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not get terrain heights. Check your internet connection. ({error})'**
  String lpTerrainFailed(String error);

  /// No description provided for @lpTitle.
  ///
  /// In en, this message translates to:
  /// **'Link planner'**
  String get lpTitle;

  /// No description provided for @lpIntro.
  ///
  /// In en, this message translates to:
  /// **'Check whether two nodes can reach each other over the hills between them.'**
  String get lpIntro;

  /// No description provided for @lpNeedPositions.
  ///
  /// In en, this message translates to:
  /// **'At least two nodes need a known position. Positions come from the mesh once a radio is connected.'**
  String get lpNeedPositions;

  /// No description provided for @lpLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get lpLink;

  /// No description provided for @lpFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get lpFrom;

  /// No description provided for @lpTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get lpTo;

  /// No description provided for @lpFromAntenna.
  ///
  /// In en, this message translates to:
  /// **'From antenna (m above ground)'**
  String get lpFromAntenna;

  /// No description provided for @lpToAntenna.
  ///
  /// In en, this message translates to:
  /// **'To antenna (m above ground)'**
  String get lpToAntenna;

  /// No description provided for @lpBand.
  ///
  /// In en, this message translates to:
  /// **'Frequency band'**
  String get lpBand;

  /// No description provided for @lpChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking terrain…'**
  String get lpChecking;

  /// No description provided for @lpCheck.
  ///
  /// In en, this message translates to:
  /// **'Check line of sight'**
  String get lpCheck;

  /// No description provided for @lpPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Terrain heights come from the Open-Meteo elevation service, which receives the points along this line. Needs internet.'**
  String get lpPrivacy;

  /// No description provided for @lpResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get lpResult;

  /// No description provided for @lpClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear line of sight'**
  String get lpClearTitle;

  /// No description provided for @lpMarginalTitle.
  ///
  /// In en, this message translates to:
  /// **'Line of sight, but close to the ground'**
  String get lpMarginalTitle;

  /// No description provided for @lpBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Blocked by terrain'**
  String get lpBlockedTitle;

  /// No description provided for @lpClearBody.
  ///
  /// In en, this message translates to:
  /// **'The path clears the terrain with room to spare. This link should work if both radios are in range.'**
  String get lpClearBody;

  /// No description provided for @lpMarginalBody.
  ///
  /// In en, this message translates to:
  /// **'The ground comes close to the path, which weakens the signal. Raising an antenna a few metres may help.'**
  String get lpMarginalBody;

  /// No description provided for @lpBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Terrain is in the way about {distance} from the start. A relay on high ground or taller antennas may get around it.'**
  String lpBlockedBody(String distance);

  /// No description provided for @lpDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get lpDistance;

  /// No description provided for @lpPathLoss.
  ///
  /// In en, this message translates to:
  /// **'Path loss'**
  String get lpPathLoss;

  /// No description provided for @lpBlockedBy.
  ///
  /// In en, this message translates to:
  /// **'Blocked by'**
  String get lpBlockedBy;

  /// No description provided for @lpLowestClearance.
  ///
  /// In en, this message translates to:
  /// **'Lowest clearance'**
  String get lpLowestClearance;

  /// No description provided for @lpProfile.
  ///
  /// In en, this message translates to:
  /// **'Height profile'**
  String get lpProfile;

  /// No description provided for @lpProfileLabel.
  ///
  /// In en, this message translates to:
  /// **'Height profile. Ground from {low} to {high} metres.'**
  String lpProfileLabel(int low, int high);

  /// No description provided for @lpProfileLegend.
  ///
  /// In en, this message translates to:
  /// **'Shaded: ground, including the curve of the earth. Line: the direct path between antennas. Dashed: bottom of the Fresnel zone; keep most of the space above it clear.'**
  String get lpProfileLegend;

  /// No description provided for @lpEstimateNote.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate from 90 m terrain data. Trees and buildings are not included.'**
  String get lpEstimateNote;

  /// No description provided for @mhGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get mhGood;

  /// No description provided for @mhBusy.
  ///
  /// In en, this message translates to:
  /// **'Busy'**
  String get mhBusy;

  /// No description provided for @mhOverloaded.
  ///
  /// In en, this message translates to:
  /// **'Overloaded'**
  String get mhOverloaded;

  /// No description provided for @mhNotReported.
  ///
  /// In en, this message translates to:
  /// **'Not reported'**
  String get mhNotReported;

  /// No description provided for @mhTitle.
  ///
  /// In en, this message translates to:
  /// **'Mesh health'**
  String get mhTitle;

  /// No description provided for @mhConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to see live readings. Figures below may be out of date.'**
  String get mhConnect;

  /// No description provided for @mhNeedsRoom.
  ///
  /// In en, this message translates to:
  /// **'The mesh needs some room'**
  String get mhNeedsRoom;

  /// No description provided for @mhPlentyRoom.
  ///
  /// In en, this message translates to:
  /// **'The channel has plenty of room. Messages should get through normally.'**
  String get mhPlentyRoom;

  /// No description provided for @mhAirtime.
  ///
  /// In en, this message translates to:
  /// **'Airtime'**
  String get mhAirtime;

  /// No description provided for @mhChannelBusy.
  ///
  /// In en, this message translates to:
  /// **'Channel busy'**
  String get mhChannelBusy;

  /// No description provided for @mhChannelBusyHelp.
  ///
  /// In en, this message translates to:
  /// **'How much of the time anyone is transmitting, as your radio hears it.'**
  String get mhChannelBusyHelp;

  /// No description provided for @mhYourTx.
  ///
  /// In en, this message translates to:
  /// **'Your transmit time'**
  String get mhYourTx;

  /// No description provided for @mhYourTxHelp.
  ///
  /// In en, this message translates to:
  /// **'Share of the last hour your radio spent sending. Many regions allow about 10%.'**
  String get mhYourTxHelp;

  /// No description provided for @mhTraffic.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get mhTraffic;

  /// No description provided for @mhMsgsHour.
  ///
  /// In en, this message translates to:
  /// **'Messages, last hour'**
  String get mhMsgsHour;

  /// No description provided for @mhSentReached.
  ///
  /// In en, this message translates to:
  /// **'Your messages that reached the mesh (24 h)'**
  String get mhSentReached;

  /// No description provided for @mhMessageHops.
  ///
  /// In en, this message translates to:
  /// **'How far messages travel (24 h)'**
  String get mhMessageHops;

  /// No description provided for @mhMessageHopsHelp.
  ///
  /// In en, this message translates to:
  /// **'Messages you received, by how many relays they came through.'**
  String get mhMessageHopsHelp;

  /// No description provided for @mhViaInternet.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get mhViaInternet;

  /// No description provided for @mhOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String mhOfTotal(int count, int total);

  /// No description provided for @mhBarNodes.
  ///
  /// In en, this message translates to:
  /// **'{label}: {count} of {total} nodes'**
  String mhBarNodes(String label, int count, int total);

  /// No description provided for @mhBarMessages.
  ///
  /// In en, this message translates to:
  /// **'{label}: {count} of {total} messages'**
  String mhBarMessages(String label, int count, int total);

  /// No description provided for @mhMsgsDay.
  ///
  /// In en, this message translates to:
  /// **'Messages, last day'**
  String get mhMsgsDay;

  /// No description provided for @mhNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get mhNodes;

  /// No description provided for @mhHeard2h.
  ///
  /// In en, this message translates to:
  /// **'Heard in last 2 h'**
  String get mhHeard2h;

  /// No description provided for @mhQuiet.
  ///
  /// In en, this message translates to:
  /// **'Quiet longer'**
  String get mhQuiet;

  /// No description provided for @mhHopDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance in hops'**
  String get mhHopDistance;

  /// No description provided for @mhHopUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get mhHopUnknown;

  /// No description provided for @mhHopDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get mhHopDirect;

  /// No description provided for @mhHops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hop} other{{count} hops}}'**
  String mhHops(int count);

  /// No description provided for @mhLastSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal of last packet'**
  String get mhLastSignal;

  /// No description provided for @mhBusiest.
  ///
  /// In en, this message translates to:
  /// **'Busiest transmitters'**
  String get mhBusiest;

  /// No description provided for @mhYourRadio.
  ///
  /// In en, this message translates to:
  /// **'Your radio'**
  String get mhYourRadio;

  /// No description provided for @mhFootnote.
  ///
  /// In en, this message translates to:
  /// **'Figures come from device telemetry that nodes send every so often, so they can lag a few minutes behind.'**
  String get mhFootnote;

  /// No description provided for @mhMarks.
  ///
  /// In en, this message translates to:
  /// **'Marks at {busy}% busy and {limit}% limit'**
  String mhMarks(String busy, String limit);

  /// No description provided for @mtTitle.
  ///
  /// In en, this message translates to:
  /// **'Mesh tools'**
  String get mtTitle;

  /// No description provided for @mtLocalDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Local mesh discovery'**
  String get mtLocalDiscovery;

  /// No description provided for @mtRangeTest.
  ///
  /// In en, this message translates to:
  /// **'Range test'**
  String get mtRangeTest;

  /// No description provided for @mtStoreForward.
  ///
  /// In en, this message translates to:
  /// **'Store & forward'**
  String get mtStoreForward;

  /// No description provided for @mtRangeHelp.
  ///
  /// In en, this message translates to:
  /// **'Set one radio as the Range Test sender (Settings → Change radio settings → Rangetest: enabled, sender interval). Carry this radio away from it; each packet heard appears here with signal and distance. Gaps in the sequence number are lost packets.'**
  String get mtRangeHelp;

  /// No description provided for @mtPacketsHeard.
  ///
  /// In en, this message translates to:
  /// **'{count} packets heard'**
  String mtPacketsHeard(int count);

  /// No description provided for @mtClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get mtClear;

  /// No description provided for @mtLastMinutes.
  ///
  /// In en, this message translates to:
  /// **'Last {n} minutes'**
  String mtLastMinutes(int n);

  /// No description provided for @mtLastHours.
  ///
  /// In en, this message translates to:
  /// **'Last {n} hours'**
  String mtLastHours(int n);

  /// No description provided for @mtStoreForwardHelp.
  ///
  /// In en, this message translates to:
  /// **'A Store & Forward router keeps recent messages and can replay the ones you missed while out of range. Replayed messages appear in Chats.'**
  String get mtStoreForwardHelp;

  /// No description provided for @mtCatchUp.
  ///
  /// In en, this message translates to:
  /// **'Catch up automatically'**
  String get mtCatchUp;

  /// No description provided for @mtCatchUpHelp.
  ///
  /// In en, this message translates to:
  /// **'After 15 minutes or more offline, ask a router once per connection for what you missed'**
  String get mtCatchUpHelp;

  /// No description provided for @mtReplayFrom.
  ///
  /// In en, this message translates to:
  /// **'Replay messages from'**
  String get mtReplayFrom;

  /// No description provided for @mtNoRouters.
  ///
  /// In en, this message translates to:
  /// **'No Store & Forward router heard yet. Routers announce themselves with a heartbeat every few minutes, if heartbeats are enabled on them.'**
  String get mtNoRouters;

  /// No description provided for @mtHeardAt.
  ///
  /// In en, this message translates to:
  /// **'Heard {time}'**
  String mtHeardAt(String time);

  /// No description provided for @mtHistoryRequested.
  ///
  /// In en, this message translates to:
  /// **'History requested.'**
  String get mtHistoryRequested;

  /// No description provided for @mtRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed: {error}'**
  String mtRequestFailed(String error);

  /// No description provided for @mtReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get mtReplay;

  /// No description provided for @smsTitle.
  ///
  /// In en, this message translates to:
  /// **'SMS relay'**
  String get smsTitle;

  /// No description provided for @smsAllowFirst.
  ///
  /// In en, this message translates to:
  /// **'Allow SMS when asked, then turn the relay on again.'**
  String get smsAllowFirst;

  /// No description provided for @smsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This phone cannot send SMS.'**
  String get smsUnsupported;

  /// No description provided for @smsBadContact.
  ///
  /// In en, this message translates to:
  /// **'Use a short name (letters, numbers, - or _) and a phone number.'**
  String get smsBadContact;

  /// No description provided for @smsHelp.
  ///
  /// In en, this message translates to:
  /// **'Lets the nodes you choose send a text message through this phone. They send a direct message like \"SMS base: on our way\". Your carrier\'s normal SMS charges apply. This is not an emergency service, and only hand-off to the phone network is confirmed.'**
  String get smsHelp;

  /// No description provided for @smsEnable.
  ///
  /// In en, this message translates to:
  /// **'Relay messages by SMS'**
  String get smsEnable;

  /// No description provided for @smsContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get smsContacts;

  /// No description provided for @smsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String smsRemove(String name);

  /// No description provided for @smsAlias.
  ///
  /// In en, this message translates to:
  /// **'Short name, e.g. base'**
  String get smsAlias;

  /// No description provided for @smsNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get smsNumber;

  /// No description provided for @smsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get smsAdd;

  /// No description provided for @smsAllowedNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes allowed to send'**
  String get smsAllowedNodes;

  /// No description provided for @smsNoNodes.
  ///
  /// In en, this message translates to:
  /// **'No nodes heard yet.'**
  String get smsNoNodes;

  /// No description provided for @trcTitle.
  ///
  /// In en, this message translates to:
  /// **'Traceroute'**
  String get trcTitle;

  /// No description provided for @trcThisRadio.
  ///
  /// In en, this message translates to:
  /// **'This radio'**
  String get trcThisRadio;

  /// No description provided for @trcDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination node'**
  String get trcDestination;

  /// No description provided for @trcRunning.
  ///
  /// In en, this message translates to:
  /// **'Tracing… up to 60 s'**
  String get trcRunning;

  /// No description provided for @trcHistTitle.
  ///
  /// In en, this message translates to:
  /// **'Past traces'**
  String get trcHistTitle;

  /// No description provided for @trcHistClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get trcHistClear;

  /// No description provided for @trcHistNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get trcHistNoAnswer;

  /// No description provided for @trcHistChanged.
  ///
  /// In en, this message translates to:
  /// **'route changed'**
  String get trcHistChanged;

  /// No description provided for @trcHistAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered {answered} of {total} times.'**
  String trcHistAnswered(int answered, int total);

  /// No description provided for @trcHistSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String trcHistSeconds(String seconds);

  /// No description provided for @trcRun.
  ///
  /// In en, this message translates to:
  /// **'Run traceroute'**
  String get trcRun;

  /// No description provided for @trcFindingBreak.
  ///
  /// In en, this message translates to:
  /// **'Finding where the path stops…'**
  String get trcFindingBreak;

  /// No description provided for @trcPathStops.
  ///
  /// In en, this message translates to:
  /// **'No reply from the node, so its last route was traced relay by relay. {hops, plural, =1{The last hop of {total} did not answer.} other{The last {hops} of {total} hops did not answer.}} Above is the part that still works.'**
  String trcPathStops(int hops, int total);

  /// No description provided for @trcHelp.
  ///
  /// In en, this message translates to:
  /// **'Firmware limits how often traceroutes can run. Each one uses airtime on every relay, so avoid repeating them quickly.'**
  String get trcHelp;

  /// No description provided for @trcConnectFirst.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio and wait for READY.'**
  String get trcConnectFirst;

  /// No description provided for @trcNoNodes.
  ///
  /// In en, this message translates to:
  /// **'No other nodes heard yet.'**
  String get trcNoNodes;

  /// No description provided for @trcDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct — no relays'**
  String get trcDirect;

  /// No description provided for @trcRelays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 relay} other{{count} relays}}'**
  String trcRelays(int count);

  /// No description provided for @trcRouteThere.
  ///
  /// In en, this message translates to:
  /// **'Route there'**
  String get trcRouteThere;

  /// No description provided for @trcRouteBack.
  ///
  /// In en, this message translates to:
  /// **'Route back'**
  String get trcRouteBack;

  /// No description provided for @trcNoRouteBack.
  ///
  /// In en, this message translates to:
  /// **'Not reported by this firmware'**
  String get trcNoRouteBack;

  /// No description provided for @trcNoMap.
  ///
  /// In en, this message translates to:
  /// **'Not enough positions to map'**
  String get trcNoMap;

  /// No description provided for @trcNoMapHelp.
  ///
  /// In en, this message translates to:
  /// **'At least two nodes on the route need a known position.'**
  String get trcNoMapHelp;

  /// No description provided for @trcSnrUnknown.
  ///
  /// In en, this message translates to:
  /// **'SNR unknown'**
  String get trcSnrUnknown;

  /// No description provided for @trcStep.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}, signal {signal}'**
  String trcStep(String from, String to, String signal);

  /// No description provided for @omTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline map'**
  String get omTitle;

  /// No description provided for @omHelp.
  ///
  /// In en, this message translates to:
  /// **'Import a raster MBTiles map file (for example one exported from a mapping app you\'re licensed to use). It\'s drawn over the online map and works with no internet. Vector (pbf) files aren\'t supported.'**
  String get omHelp;

  /// No description provided for @omNone.
  ///
  /// In en, this message translates to:
  /// **'No offline map imported.'**
  String get omNone;

  /// No description provided for @omRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove offline map'**
  String get omRemove;

  /// No description provided for @omImport.
  ///
  /// In en, this message translates to:
  /// **'Import MBTiles file'**
  String get omImport;

  /// No description provided for @omReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace with another file'**
  String get omReplace;

  /// No description provided for @omZooms.
  ///
  /// In en, this message translates to:
  /// **'Zoom {min} to {max}'**
  String omZooms(int min, int max);

  /// No description provided for @omAdded.
  ///
  /// In en, this message translates to:
  /// **'Offline map ready: {name}, zoom {min} to {max}'**
  String omAdded(String name, int min, int max);

  /// No description provided for @omUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t use that file: {reason}'**
  String omUnreadable(String reason);

  /// No description provided for @deliveryHeld.
  ///
  /// In en, this message translates to:
  /// **'Held: check before sending'**
  String get deliveryHeld;

  /// No description provided for @chatsHeldExplain.
  ///
  /// In en, this message translates to:
  /// **'This wasn\'t sent by itself. It\'s over a day old, or sending was cut off and it may already have gone out.'**
  String get chatsHeldExplain;

  /// No description provided for @chatsSendHeld.
  ///
  /// In en, this message translates to:
  /// **'Send now'**
  String get chatsSendHeld;

  /// No description provided for @chatsDeleteQueued.
  ///
  /// In en, this message translates to:
  /// **'Delete without sending'**
  String get chatsDeleteQueued;

  /// No description provided for @chatsReplayed.
  ///
  /// In en, this message translates to:
  /// **'from history'**
  String get chatsReplayed;

  /// No description provided for @chatsReplayedFull.
  ///
  /// In en, this message translates to:
  /// **'Replayed from a store-and-forward router\'s history: sent earlier, not just now.'**
  String get chatsReplayedFull;

  /// No description provided for @chatsReplayedAt.
  ///
  /// In en, this message translates to:
  /// **'Received {time}.'**
  String chatsReplayedAt(String time);

  /// No description provided for @deliveryProven.
  ///
  /// In en, this message translates to:
  /// **'Delivered • receipt proven'**
  String get deliveryProven;

  /// No description provided for @deliveryUnproven.
  ///
  /// In en, this message translates to:
  /// **'Delivered • receipt not proven'**
  String get deliveryUnproven;

  /// No description provided for @deliveryNoKey.
  ///
  /// In en, this message translates to:
  /// **'Delivered • receipt couldn\'t be checked (no key)'**
  String get deliveryNoKey;

  /// No description provided for @deliveryForged.
  ///
  /// In en, this message translates to:
  /// **'a receipt failed its check and was ignored'**
  String get deliveryForged;

  /// No description provided for @chatsSigned.
  ///
  /// In en, this message translates to:
  /// **'Sender\'s signature checked by your radio'**
  String get chatsSigned;

  /// No description provided for @chatsPkiEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted to you only'**
  String get chatsPkiEncrypted;

  /// No description provided for @gateExcluded.
  ///
  /// In en, this message translates to:
  /// **'Left out of this radio\'s firmware build'**
  String get gateExcluded;

  /// No description provided for @gateNoHardware.
  ///
  /// In en, this message translates to:
  /// **'This radio doesn\'t have the hardware for this'**
  String get gateNoHardware;

  /// No description provided for @formNewerValue.
  ///
  /// In en, this message translates to:
  /// **'Set by newer firmware (value {value}). Left unchanged.'**
  String formNewerValue(String value);

  /// No description provided for @omArea.
  ///
  /// In en, this message translates to:
  /// **'Covers {area} (dashed outline on the map). Outside it there are no offline tiles.'**
  String omArea(String area);

  /// No description provided for @omDamaged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tile in this file is damaged and will show blank.} other{{count} tiles in this file are damaged and will show blank.}}'**
  String omDamaged(int count);

  /// No description provided for @ikTitle.
  ///
  /// In en, this message translates to:
  /// **'Identity key (separate backup)'**
  String get ikTitle;

  /// No description provided for @ikIntro.
  ///
  /// In en, this message translates to:
  /// **'The private key makes this radio the same node to everyone. Back it up to move your identity to a replacement radio. Keep it secret, and never put it on two radios that are on the air at once. Uses the password above.'**
  String get ikIntro;

  /// No description provided for @ikBackup.
  ///
  /// In en, this message translates to:
  /// **'Back up identity key'**
  String get ikBackup;

  /// No description provided for @ikRestore.
  ///
  /// In en, this message translates to:
  /// **'Put identity key on this radio'**
  String get ikRestore;

  /// No description provided for @ikText.
  ///
  /// In en, this message translates to:
  /// **'Encrypted identity key'**
  String get ikText;

  /// No description provided for @ikNeedsLock.
  ///
  /// In en, this message translates to:
  /// **'Set a screen lock on this phone first. The key is only shown or replaced after the phone confirms it\'s you.'**
  String get ikNeedsLock;

  /// No description provided for @ikAuthReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you to use the radio\'s identity key'**
  String get ikAuthReason;

  /// No description provided for @ikAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed. Nothing was read or changed.'**
  String get ikAuthFailed;

  /// No description provided for @ikReady.
  ///
  /// In en, this message translates to:
  /// **'Identity key backed up (fingerprint {fingerprint}). Copy the text and keep it somewhere safe.'**
  String ikReady(String fingerprint);

  /// No description provided for @ikRestored.
  ///
  /// In en, this message translates to:
  /// **'Identity key put on this radio and confirmed by reading it back (fingerprint {fingerprint}). Contacts may need to see a new announcement before direct messages work.'**
  String ikRestored(String fingerprint);

  /// No description provided for @ikConfirmQ.
  ///
  /// In en, this message translates to:
  /// **'Replace this radio\'s identity?'**
  String get ikConfirmQ;

  /// No description provided for @ikConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Key {fingerprint}, backed up from {from}, will replace the key on {to}. The old key on this radio is lost unless you backed it up.'**
  String ikConfirmBody(String fingerprint, String from, String to);

  /// No description provided for @ikDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Warning: {nodes} on the mesh already uses this key. Turn that radio off for good first, or two radios will share one identity.'**
  String ikDuplicate(String nodes);

  /// No description provided for @ikNoKey.
  ///
  /// In en, this message translates to:
  /// **'This radio has no key pair to back up. Its firmware may be too old or have public keys turned off.'**
  String get ikNoKey;

  /// No description provided for @ikMismatch.
  ///
  /// In en, this message translates to:
  /// **'The private and public keys don\'t belong together, so nothing was changed. The backup may be damaged.'**
  String get ikMismatch;

  /// No description provided for @ikNotApplied.
  ///
  /// In en, this message translates to:
  /// **'The radio didn\'t report the restored key afterwards. Check its security settings before relying on it.'**
  String get ikNotApplied;

  /// No description provided for @ikBadFormat.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t an identity key backup.'**
  String get ikBadFormat;

  /// No description provided for @mlTitle.
  ///
  /// In en, this message translates to:
  /// **'Map as a list'**
  String get mlTitle;

  /// No description provided for @mlIntro.
  ///
  /// In en, this message translates to:
  /// **'Everything on the map in words, nearest first. Directions are from your radio\'s last position.'**
  String get mlIntro;

  /// No description provided for @mlNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get mlNodes;

  /// No description provided for @mlWaypoints.
  ///
  /// In en, this message translates to:
  /// **'Waypoints'**
  String get mlWaypoints;

  /// No description provided for @mlWeakAreas.
  ///
  /// In en, this message translates to:
  /// **'Weak coverage areas'**
  String get mlWeakAreas;

  /// No description provided for @mlWeakArea.
  ///
  /// In en, this message translates to:
  /// **'Weak signal area'**
  String get mlWeakArea;

  /// No description provided for @mlNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get mlNone;

  /// No description provided for @mlTeam.
  ///
  /// In en, this message translates to:
  /// **'Trip contacts'**
  String get mlTeam;

  /// No description provided for @mlSearch.
  ///
  /// In en, this message translates to:
  /// **'Search nodes and waypoints'**
  String get mlSearch;

  /// No description provided for @mlNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches \"{query}\"'**
  String mlNoMatch(String query);

  /// No description provided for @mlLastReading.
  ///
  /// In en, this message translates to:
  /// **'last reading {ago}'**
  String mlLastReading(String ago);

  /// No description provided for @mlNoOwnPosition.
  ///
  /// In en, this message translates to:
  /// **'Distance unknown: your radio has no position'**
  String get mlNoOwnPosition;

  /// No description provided for @mlDistanceDir.
  ///
  /// In en, this message translates to:
  /// **'{distance} {dir, select, n{north} ne{north-east} e{east} se{south-east} s{south} sw{south-west} w{west} nw{north-west} other{}}'**
  String mlDistanceDir(String distance, String dir);

  /// No description provided for @mlHeard.
  ///
  /// In en, this message translates to:
  /// **'heard {ago}'**
  String mlHeard(String ago);

  /// No description provided for @mlPositionAge.
  ///
  /// In en, this message translates to:
  /// **'position from {ago}'**
  String mlPositionAge(String ago);

  /// No description provided for @mlReadings.
  ///
  /// In en, this message translates to:
  /// **'{count} readings, average SNR {snr} dB'**
  String mlReadings(int count, String snr);

  /// No description provided for @chatsManageChannels.
  ///
  /// In en, this message translates to:
  /// **'Manage channels'**
  String get chatsManageChannels;

  /// No description provided for @chatsNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get chatsNewChat;

  /// No description provided for @chatsPinnedSection.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get chatsPinnedSection;

  /// No description provided for @chatsChannelsSection.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get chatsChannelsSection;

  /// No description provided for @chatsDirectSection.
  ///
  /// In en, this message translates to:
  /// **'Direct messages'**
  String get chatsDirectSection;

  /// No description provided for @chatsNoMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chatsNoMessagesYet;

  /// No description provided for @chatsYouPrefix.
  ///
  /// In en, this message translates to:
  /// **'You: {text}'**
  String chatsYouPrefix(String text);

  /// No description provided for @chatsUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 unread} other{{count} unread}}'**
  String chatsUnread(int count);

  /// No description provided for @chatsDirectSub.
  ///
  /// In en, this message translates to:
  /// **'Direct message'**
  String get chatsDirectSub;

  /// No description provided for @chatsPrimaryChannel.
  ///
  /// In en, this message translates to:
  /// **'Primary channel'**
  String get chatsPrimaryChannel;

  /// No description provided for @chatsNoChannels.
  ///
  /// In en, this message translates to:
  /// **'No channels yet. Connect a radio, or add one.'**
  String get chatsNoChannels;

  /// No description provided for @chatsNoDirect.
  ///
  /// In en, this message translates to:
  /// **'No direct messages yet'**
  String get chatsNoDirect;

  /// No description provided for @chatsNoDirectHint.
  ///
  /// In en, this message translates to:
  /// **'Start one with a node you can hear.'**
  String get chatsNoDirectHint;

  /// No description provided for @chatsSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch chat'**
  String get chatsSwitch;

  /// No description provided for @chatsShareChannel.
  ///
  /// In en, this message translates to:
  /// **'Share channel'**
  String get chatsShareChannel;

  /// No description provided for @chatsEditChannel.
  ///
  /// In en, this message translates to:
  /// **'Edit channel'**
  String get chatsEditChannel;

  /// No description provided for @chatsNodeInfo.
  ///
  /// In en, this message translates to:
  /// **'Node details'**
  String get chatsNodeInfo;

  /// No description provided for @chatsPinnedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 pinned message} other{{count} pinned messages}}'**
  String chatsPinnedCount(int count);

  /// No description provided for @chatsThreadEmpty.
  ///
  /// In en, this message translates to:
  /// **'No messages here yet'**
  String get chatsThreadEmpty;

  /// No description provided for @chatsNewBelow.
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get chatsNewBelow;

  /// No description provided for @chatsNeedRadioChannels.
  ///
  /// In en, this message translates to:
  /// **'Connect a radio to add or edit channels.'**
  String get chatsNeedRadioChannels;

  /// No description provided for @chatsScheduleTypeFirst.
  ///
  /// In en, this message translates to:
  /// **'Type a message first, then choose when to send it.'**
  String get chatsScheduleTypeFirst;

  /// No description provided for @chChannelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get chChannelsTitle;

  /// No description provided for @chNew.
  ///
  /// In en, this message translates to:
  /// **'New channel'**
  String get chNew;

  /// No description provided for @chJoin.
  ///
  /// In en, this message translates to:
  /// **'Join with QR code or link'**
  String get chJoin;

  /// No description provided for @chShare.
  ///
  /// In en, this message translates to:
  /// **'Share my channels'**
  String get chShare;

  /// No description provided for @chFreeSlots.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 free slot} other{{count} free slots}}'**
  String chFreeSlots(int count);

  /// No description provided for @chAllUsed.
  ///
  /// In en, this message translates to:
  /// **'All 8 channel slots are in use.'**
  String get chAllUsed;

  /// No description provided for @nodesShowAllBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Show all Bluetooth devices'**
  String get nodesShowAllBluetooth;

  /// No description provided for @nodesHiddenDevices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 other device nearby isn\'t a Meshtastic radio, so it\'s hidden.} other{{count} other devices nearby aren\'t Meshtastic radios, so they\'re hidden.}}'**
  String nodesHiddenDevices(int count);

  /// No description provided for @nodesShowAllOn.
  ///
  /// In en, this message translates to:
  /// **'Listing everything nearby. Only needed if your radio doesn\'t show up otherwise.'**
  String get nodesShowAllOn;

  /// No description provided for @nodesFindAnother.
  ///
  /// In en, this message translates to:
  /// **'Find another radio'**
  String get nodesFindAnother;

  /// No description provided for @nodesYourRadioHeading.
  ///
  /// In en, this message translates to:
  /// **'Your radio'**
  String get nodesYourRadioHeading;

  /// No description provided for @nodesManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get nodesManage;

  /// No description provided for @nodesSearch.
  ///
  /// In en, this message translates to:
  /// **'Search nodes'**
  String get nodesSearch;

  /// No description provided for @nodesActiveNow.
  ///
  /// In en, this message translates to:
  /// **'Active now'**
  String get nodesActiveNow;

  /// No description provided for @nodesOlder.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get nodesOlder;

  /// No description provided for @nodesNeverHeard.
  ///
  /// In en, this message translates to:
  /// **'Not heard yet'**
  String get nodesNeverHeard;

  /// No description provided for @nodesFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get nodesFavorite;

  /// No description provided for @nodesNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No nodes match \"{query}\"'**
  String nodesNoMatch(String query);

  /// No description provided for @nodesNoMatchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, short name or node ID.'**
  String get nodesNoMatchHint;

  /// No description provided for @nodesNoMeshYet.
  ///
  /// In en, this message translates to:
  /// **'No mesh nodes yet'**
  String get nodesNoMeshYet;

  /// No description provided for @nodesNoMeshYetBody.
  ///
  /// In en, this message translates to:
  /// **'Nodes appear here as your radio hears them.'**
  String get nodesNoMeshYetBody;

  /// No description provided for @chUse.
  ///
  /// In en, this message translates to:
  /// **'Use this channel'**
  String get chUse;

  /// No description provided for @chUseOn.
  ///
  /// In en, this message translates to:
  /// **'On: your radio sends and listens on this channel.'**
  String get chUseOn;

  /// No description provided for @chUseOff.
  ///
  /// In en, this message translates to:
  /// **'Off: this slot is empty.'**
  String get chUseOff;

  /// No description provided for @chMainAlwaysOn.
  ///
  /// In en, this message translates to:
  /// **'Your main channel. It is always on.'**
  String get chMainAlwaysOn;

  /// No description provided for @chWhoCanRead.
  ///
  /// In en, this message translates to:
  /// **'Who can read it'**
  String get chWhoCanRead;

  /// No description provided for @chPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get chPrivate;

  /// No description provided for @chPrivateSub.
  ///
  /// In en, this message translates to:
  /// **'Its own random key. Only people you share the channel with can read it.'**
  String get chPrivateSub;

  /// No description provided for @chPublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get chPublic;

  /// No description provided for @chPublicSub.
  ///
  /// In en, this message translates to:
  /// **'The default key. Anyone using the default Meshtastic settings can read it.'**
  String get chPublicSub;

  /// No description provided for @chNone.
  ///
  /// In en, this message translates to:
  /// **'No encryption'**
  String get chNone;

  /// No description provided for @chNoneSub.
  ///
  /// In en, this message translates to:
  /// **'Anyone in range can read it.'**
  String get chNoneSub;

  /// No description provided for @chNewKey.
  ///
  /// In en, this message translates to:
  /// **'Make a new key'**
  String get chNewKey;

  /// No description provided for @chAdded.
  ///
  /// In en, this message translates to:
  /// **'Channel added. Share it so others can join.'**
  String get chAdded;

  /// No description provided for @chShareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get chShareAction;

  /// No description provided for @setNoRadio.
  ///
  /// In en, this message translates to:
  /// **'No radio connected'**
  String get setNoRadio;

  /// No description provided for @setChannelsInUse.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No channels in use} one{1 channel: {names}} other{{count} channels: {names}}}'**
  String setChannelsInUse(int count, String names);

  /// No description provided for @rsMainSettings.
  ///
  /// In en, this message translates to:
  /// **'Main settings'**
  String get rsMainSettings;

  /// No description provided for @rsMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get rsMore;

  /// No description provided for @rsModulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional features such as MQTT, telemetry and store & forward'**
  String get rsModulesSubtitle;

  /// No description provided for @rsAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get rsAdvanced;

  /// No description provided for @rsAdvancedSub.
  ///
  /// In en, this message translates to:
  /// **'Every settings section, and a check of what this radio supports'**
  String get rsAdvancedSub;

  /// No description provided for @rsNotInFirmware.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 not in this radio\'s firmware} other{{count} not in this radio\'s firmware}}'**
  String rsNotInFirmware(int count);

  /// No description provided for @noticeKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Security key warning'**
  String get noticeKeyTitle;

  /// No description provided for @noticeKeyBody.
  ///
  /// In en, this message translates to:
  /// **'Your radio reported a problem with its own security key. Direct messages may not be private, or other nodes may need your new key.'**
  String get noticeKeyBody;

  /// No description provided for @noticeIdentityTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsigned name change refused'**
  String get noticeIdentityTitle;

  /// No description provided for @noticeIdentityBody.
  ///
  /// In en, this message translates to:
  /// **'A node tried to change a known node\'s name or role without a valid signature. Your radio kept the old details.'**
  String get noticeIdentityBody;

  /// No description provided for @noticeAirtimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Airtime limit reached'**
  String get noticeAirtimeTitle;

  /// No description provided for @noticeAirtimeBody.
  ///
  /// In en, this message translates to:
  /// **'Your radio stopped a send to stay within its airtime limit. Try again later.'**
  String get noticeAirtimeBody;

  /// No description provided for @noticeGeneralTitle.
  ///
  /// In en, this message translates to:
  /// **'Message from your radio'**
  String get noticeGeneralTitle;

  /// The radio firmware's own English text, quoted under a notice.
  ///
  /// In en, this message translates to:
  /// **'Radio: {message}'**
  String noticeRadioSays(String message);

  /// No description provided for @noticeDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get noticeDismiss;

  /// No description provided for @trafficTitle.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get trafficTitle;

  /// No description provided for @trafficShow.
  ///
  /// In en, this message translates to:
  /// **'Show live traffic'**
  String get trafficShow;

  /// No description provided for @trafficHide.
  ///
  /// In en, this message translates to:
  /// **'Hide live traffic'**
  String get trafficHide;

  /// No description provided for @trafficLocate.
  ///
  /// In en, this message translates to:
  /// **'Locate'**
  String get trafficLocate;

  /// No description provided for @trafficLocateNone.
  ///
  /// In en, this message translates to:
  /// **'Your radio has no position yet.'**
  String get trafficLocateNone;

  /// No description provided for @trafficFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get trafficFilter;

  /// No description provided for @trafficFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Packet types to show'**
  String get trafficFilterTitle;

  /// No description provided for @trafficSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get trafficSearch;

  /// No description provided for @trafficFit.
  ///
  /// In en, this message translates to:
  /// **'Fit all'**
  String get trafficFit;

  /// No description provided for @trafficOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get trafficOptions;

  /// No description provided for @trafficOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Traffic options'**
  String get trafficOptionsTitle;

  /// No description provided for @trafficLabels.
  ///
  /// In en, this message translates to:
  /// **'Hop labels'**
  String get trafficLabels;

  /// No description provided for @trafficLabelsHelp.
  ///
  /// In en, this message translates to:
  /// **'Name each hop while a route is on screen.'**
  String get trafficLabelsHelp;

  /// No description provided for @trafficClear.
  ///
  /// In en, this message translates to:
  /// **'Clear the route card'**
  String get trafficClear;

  /// No description provided for @trafficPathHelp.
  ///
  /// In en, this message translates to:
  /// **'Only traceroutes name every relay. Other packets show the sender, the hop count and the last relay when the radio reports it.'**
  String get trafficPathHelp;

  /// No description provided for @trafficAdvert.
  ///
  /// In en, this message translates to:
  /// **'Node info'**
  String get trafficAdvert;

  /// No description provided for @trafficDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct message'**
  String get trafficDirect;

  /// No description provided for @trafficChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel message'**
  String get trafficChannel;

  /// No description provided for @trafficAck.
  ///
  /// In en, this message translates to:
  /// **'Acknowledgement'**
  String get trafficAck;

  /// No description provided for @trafficTrace.
  ///
  /// In en, this message translates to:
  /// **'Traceroute'**
  String get trafficTrace;

  /// No description provided for @trafficOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get trafficOther;

  /// No description provided for @trafficListening.
  ///
  /// In en, this message translates to:
  /// **'Listening for packets…'**
  String get trafficListening;

  /// No description provided for @trafficDirectHop.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get trafficDirectHop;

  /// No description provided for @trafficHopsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Hops unknown'**
  String get trafficHopsUnknown;

  /// No description provided for @trafficUnnamedRelay.
  ///
  /// In en, this message translates to:
  /// **'an unnamed relay'**
  String get trafficUnnamedRelay;

  /// No description provided for @trafficHeardFrom.
  ///
  /// In en, this message translates to:
  /// **'Heard from {name}'**
  String trafficHeardFrom(String name);

  /// No description provided for @trafficHops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hop} other{{count} hops}}'**
  String trafficHops(int count);

  /// No description provided for @trafficNotOnMapCount.
  ///
  /// In en, this message translates to:
  /// **'{count} not on map'**
  String trafficNotOnMapCount(int count);

  /// No description provided for @trafficAge.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String trafficAge(int seconds);

  /// No description provided for @trafficNotOnMap.
  ///
  /// In en, this message translates to:
  /// **'Not on map: {names}'**
  String trafficNotOnMap(String names);

  /// No description provided for @trafficUnnamed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 relay without a name} other{{count} relays without a name}}'**
  String trafficUnnamed(int count);

  /// No description provided for @setStaleAfter.
  ///
  /// In en, this message translates to:
  /// **'Mark nodes stale after'**
  String get setStaleAfter;

  /// No description provided for @setStaleAfterHelp.
  ///
  /// In en, this message translates to:
  /// **'Nodes not heard for this long show as stale on Nodes and Map. They stay in the list.'**
  String get setStaleAfterHelp;

  /// No description provided for @staleOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get staleOff;

  /// No description provided for @stale1h.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get stale1h;

  /// No description provided for @stale6h.
  ///
  /// In en, this message translates to:
  /// **'6 hours'**
  String get stale6h;

  /// No description provided for @stale24h.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get stale24h;

  /// No description provided for @stale3d.
  ///
  /// In en, this message translates to:
  /// **'3 days'**
  String get stale3d;

  /// No description provided for @stale7d.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get stale7d;

  /// Node list detail for a node not heard within the stale setting; age is like "3 h ago".
  ///
  /// In en, this message translates to:
  /// **'stale · {age}'**
  String nodesStale(String age);

  /// No description provided for @mapShowRangeRings.
  ///
  /// In en, this message translates to:
  /// **'Show range rings'**
  String get mapShowRangeRings;

  /// No description provided for @mapHideRangeRings.
  ///
  /// In en, this message translates to:
  /// **'Hide range rings'**
  String get mapHideRangeRings;

  /// No description provided for @mapRangeRingsNoPosition.
  ///
  /// In en, this message translates to:
  /// **'Range rings need your radio\'s position, and it has none yet.'**
  String get mapRangeRingsNoPosition;

  /// No description provided for @nodesHeardUnknown.
  ///
  /// In en, this message translates to:
  /// **'Last heard: unknown'**
  String get nodesHeardUnknown;

  /// No description provided for @mapStackMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{and 1 more node here} other{and {count} more nodes here}}'**
  String mapStackMore(int count);

  /// No description provided for @mapStackTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} nodes at this spot'**
  String mapStackTitle(int count);

  /// No description provided for @setImportNodes.
  ///
  /// In en, this message translates to:
  /// **'Import nodes from Meshtastic'**
  String get setImportNodes;

  /// No description provided for @setImportNodesSub.
  ///
  /// In en, this message translates to:
  /// **'Add nodes from a node database file saved in the Meshtastic app'**
  String get setImportNodesSub;

  /// No description provided for @ndbTitle.
  ///
  /// In en, this message translates to:
  /// **'Import nodes'**
  String get ndbTitle;

  /// No description provided for @ndbIntro.
  ///
  /// In en, this message translates to:
  /// **'Adds the nodes from a Meshtastic app node database to the nodes this phone remembers: names, hardware, when they were last heard, positions and favorites.'**
  String get ndbIntro;

  /// No description provided for @ndbHowTo.
  ///
  /// In en, this message translates to:
  /// **'In the Meshtastic app, export the node database. It saves a file named like Meshtastic_nodedb_….json, usually in Downloads.'**
  String get ndbHowTo;

  /// No description provided for @ndbChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get ndbChoose;

  /// No description provided for @ndbFileSummary.
  ///
  /// In en, this message translates to:
  /// **'In this file'**
  String get ndbFileSummary;

  /// No description provided for @ndbFileFrom.
  ///
  /// In en, this message translates to:
  /// **'Saved from {name}'**
  String ndbFileFrom(String name);

  /// No description provided for @ndbHeardByRadio.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} node heard by radio} other{{count} nodes heard by radio}}'**
  String ndbHeardByRadio(int count);

  /// No description provided for @ndbFavorites.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} favorite} other{{count} favorites}}'**
  String ndbFavorites(int count);

  /// No description provided for @ndbInternet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} node heard only over the internet (MQTT)} other{{count} nodes heard only over the internet (MQTT)}}'**
  String ndbInternet(int count);

  /// No description provided for @ndbIncludeInternet.
  ///
  /// In en, this message translates to:
  /// **'Also add internet (MQTT) nodes'**
  String get ndbIncludeInternet;

  /// No description provided for @ndbIncludeInternetSub.
  ///
  /// In en, this message translates to:
  /// **'The newest {limit} only. These are usually far away and not reachable by your radio.'**
  String ndbIncludeInternetSub(int limit);

  /// No description provided for @ndbAddsTo.
  ///
  /// In en, this message translates to:
  /// **'Adds them to the nodes remembered for {radio}.'**
  String ndbAddsTo(String radio);

  /// No description provided for @ndbNothingSent.
  ///
  /// In en, this message translates to:
  /// **'Nothing is sent to the radio. Nodes you already know keep their history, and a security key is only added for nodes with none remembered yet.'**
  String get ndbNothingSent;

  /// No description provided for @ndbImport.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Import {count} node} other{Import {count} nodes}}'**
  String ndbImport(int count);

  /// No description provided for @ndbDone.
  ///
  /// In en, this message translates to:
  /// **'Done for {radio}: {added} new, {updated} already known. {keys} security keys added.'**
  String ndbDone(int added, int updated, int keys, String radio);

  /// No description provided for @ndbEmpty.
  ///
  /// In en, this message translates to:
  /// **'This file has no nodes to add.'**
  String get ndbEmpty;

  /// No description provided for @ndbNotNodeDb.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a Meshtastic node database file.'**
  String get ndbNotNodeDb;

  /// No description provided for @ndbNewerVersion.
  ///
  /// In en, this message translates to:
  /// **'This file comes from a newer Meshtastic app. Update NOTORYX Connect to read it.'**
  String get ndbNewerVersion;

  /// No description provided for @ndbTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That file is too large to be a node database.'**
  String get ndbTooLarge;

  /// No description provided for @ndbNotSaved.
  ///
  /// In en, this message translates to:
  /// **'The nodes could not be saved on this phone. Nothing was changed.'**
  String get ndbNotSaved;

  /// No description provided for @ndbFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String ndbFailed(String error);

  /// No description provided for @rsDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes haven\'t been saved to the radio.'**
  String get rsDiscardBody;

  /// No description provided for @rsKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get rsKeepEditing;

  /// No description provided for @searchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTooltip;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search nodes, messages, places…'**
  String get searchHint;

  /// No description provided for @searchStart.
  ///
  /// In en, this message translates to:
  /// **'Search everything on this phone: nodes, messages, channels, places, settings and tools. Nothing is sent.'**
  String get searchStart;

  /// No description provided for @searchNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”.'**
  String searchNone(String query);

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClear;

  /// No description provided for @searchNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get searchNodes;

  /// No description provided for @searchMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get searchMessages;

  /// No description provided for @searchChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get searchChannels;

  /// No description provided for @searchPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get searchPlaces;

  /// No description provided for @searchFeatures.
  ///
  /// In en, this message translates to:
  /// **'Settings and tools'**
  String get searchFeatures;

  /// No description provided for @searchRemembered.
  ///
  /// In en, this message translates to:
  /// **'Remembered'**
  String get searchRemembered;

  /// SARNEG: Search And Rescue Numerical Encryption Grid. Keep the word SARNEG untranslated.
  ///
  /// In en, this message translates to:
  /// **'SARNEG code word'**
  String get sarneg_title;

  /// No description provided for @sarneg_toolSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send grids and frequencies as code letters'**
  String get sarneg_toolSubtitle;

  /// No description provided for @sarneg_intro.
  ///
  /// In en, this message translates to:
  /// **'Agree a 10-letter word with no repeated letter. Its first letter stands for 0, the next for 1, and so on, so the numbers in a message go out as letters.'**
  String get sarneg_intro;

  /// No description provided for @sarneg_notEncryption.
  ///
  /// In en, this message translates to:
  /// **'SARNEG hides numbers (grids, frequencies, times) from a casual listener. It is not encryption: someone who hears a few messages can work out the word. Keep using private channels for anything that matters.'**
  String get sarneg_notEncryption;

  /// No description provided for @sarneg_noWord.
  ///
  /// In en, this message translates to:
  /// **'No code word on this phone yet.'**
  String get sarneg_noWord;

  /// No description provided for @sarneg_typeWord.
  ///
  /// In en, this message translates to:
  /// **'Type a word'**
  String get sarneg_typeWord;

  /// No description provided for @sarneg_scanOrPaste.
  ///
  /// In en, this message translates to:
  /// **'Scan or paste'**
  String get sarneg_scanOrPaste;

  /// No description provided for @sarneg_change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get sarneg_change;

  /// No description provided for @sarneg_share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get sarneg_share;

  /// No description provided for @sarneg_forget.
  ///
  /// In en, this message translates to:
  /// **'Forget'**
  String get sarneg_forget;

  /// No description provided for @sarneg_forgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Forget the code words?'**
  String get sarneg_forgetTitle;

  /// No description provided for @sarneg_forgetBody.
  ///
  /// In en, this message translates to:
  /// **'Messages already received stay as they are, but this phone can no longer decode them.'**
  String get sarneg_forgetBody;

  /// No description provided for @sarneg_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sarneg_cancel;

  /// No description provided for @sarneg_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get sarneg_save;

  /// No description provided for @sarneg_done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get sarneg_done;

  /// No description provided for @sarneg_todayWord.
  ///
  /// In en, this message translates to:
  /// **'Today\'s word'**
  String get sarneg_todayWord;

  /// No description provided for @sarneg_todayWordDated.
  ///
  /// In en, this message translates to:
  /// **'Today\'s word (dated)'**
  String get sarneg_todayWordDated;

  /// No description provided for @sarneg_show.
  ///
  /// In en, this message translates to:
  /// **'Show the word'**
  String get sarneg_show;

  /// No description provided for @sarneg_hide.
  ///
  /// In en, this message translates to:
  /// **'Hide the word'**
  String get sarneg_hide;

  /// No description provided for @sarneg_datedTitle.
  ///
  /// In en, this message translates to:
  /// **'Words for given days'**
  String get sarneg_datedTitle;

  /// No description provided for @sarneg_datedHint.
  ///
  /// In en, this message translates to:
  /// **'On these days the dated word replaces the main one. Old days are removed.'**
  String get sarneg_datedHint;

  /// No description provided for @sarneg_addDay.
  ///
  /// In en, this message translates to:
  /// **'Add a day'**
  String get sarneg_addDay;

  /// No description provided for @sarneg_removeDay.
  ///
  /// In en, this message translates to:
  /// **'Remove {day}'**
  String sarneg_removeDay(String day);

  /// No description provided for @sarneg_dayPickerHelp.
  ///
  /// In en, this message translates to:
  /// **'Day for this word'**
  String get sarneg_dayPickerHelp;

  /// No description provided for @sarneg_wordForDay.
  ///
  /// In en, this message translates to:
  /// **'Word for {day}'**
  String sarneg_wordForDay(String day);

  /// No description provided for @sarneg_maxDated.
  ///
  /// In en, this message translates to:
  /// **'At most {count} dated words'**
  String sarneg_maxDated(int count);

  /// No description provided for @sarneg_setTitle.
  ///
  /// In en, this message translates to:
  /// **'Set the code word'**
  String get sarneg_setTitle;

  /// No description provided for @sarneg_changeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change the code word'**
  String get sarneg_changeTitle;

  /// No description provided for @sarneg_problemLength.
  ///
  /// In en, this message translates to:
  /// **'Use exactly 10 letters'**
  String get sarneg_problemLength;

  /// No description provided for @sarneg_problemLetters.
  ///
  /// In en, this message translates to:
  /// **'Use only the letters A to Z'**
  String get sarneg_problemLetters;

  /// No description provided for @sarneg_problemRepeats.
  ///
  /// In en, this message translates to:
  /// **'No letter may appear twice'**
  String get sarneg_problemRepeats;

  /// No description provided for @sarneg_tryTitle.
  ///
  /// In en, this message translates to:
  /// **'Encode or decode by hand'**
  String get sarneg_tryTitle;

  /// No description provided for @sarneg_numbersToEncode.
  ///
  /// In en, this message translates to:
  /// **'Numbers to encode'**
  String get sarneg_numbersToEncode;

  /// No description provided for @sarneg_lettersToDecode.
  ///
  /// In en, this message translates to:
  /// **'Letters to decode'**
  String get sarneg_lettersToDecode;

  /// No description provided for @sarneg_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get sarneg_copy;

  /// No description provided for @sarneg_copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get sarneg_copied;

  /// No description provided for @sarneg_shareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share the code word'**
  String get sarneg_shareTitle;

  /// No description provided for @sarneg_shareBody.
  ///
  /// In en, this message translates to:
  /// **'Show this to your team in person. Anyone who scans it can read your SARNEG messages.'**
  String get sarneg_shareBody;

  /// No description provided for @sarneg_copyText.
  ///
  /// In en, this message translates to:
  /// **'Copy as text'**
  String get sarneg_copyText;

  /// No description provided for @sarneg_copiedPrivate.
  ///
  /// In en, this message translates to:
  /// **'Copied. Paste it only somewhere private.'**
  String get sarneg_copiedPrivate;

  /// No description provided for @sarneg_importTitle.
  ///
  /// In en, this message translates to:
  /// **'Get a code word'**
  String get sarneg_importTitle;

  /// No description provided for @sarneg_scanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get sarneg_scanQr;

  /// No description provided for @sarneg_pasteLabel.
  ///
  /// In en, this message translates to:
  /// **'Or paste the text'**
  String get sarneg_pasteLabel;

  /// No description provided for @sarneg_useWord.
  ///
  /// In en, this message translates to:
  /// **'Use this word'**
  String get sarneg_useWord;

  /// No description provided for @sarneg_saved.
  ///
  /// In en, this message translates to:
  /// **'Code word saved'**
  String get sarneg_saved;

  /// No description provided for @sarneg_badShare.
  ///
  /// In en, this message translates to:
  /// **'Not a valid SARNEG code word'**
  String get sarneg_badShare;

  /// No description provided for @sarneg_cameraOff.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable. Paste the text below.'**
  String get sarneg_cameraOff;

  /// No description provided for @sarneg_composeTitle.
  ///
  /// In en, this message translates to:
  /// **'Send numbers in SARNEG'**
  String get sarneg_composeTitle;

  /// No description provided for @sarneg_composeHint.
  ///
  /// In en, this message translates to:
  /// **'Digits go out as code letters. Other words are sent as they are.'**
  String get sarneg_composeHint;

  /// No description provided for @sarneg_numbersToSend.
  ///
  /// In en, this message translates to:
  /// **'Numbers to send'**
  String get sarneg_numbersToSend;

  /// No description provided for @sarneg_addPosition.
  ///
  /// In en, this message translates to:
  /// **'Add my position'**
  String get sarneg_addPosition;

  /// No description provided for @sarneg_goesOutAs.
  ///
  /// In en, this message translates to:
  /// **'Goes out as'**
  String get sarneg_goesOutAs;

  /// No description provided for @sarneg_putInMessage.
  ///
  /// In en, this message translates to:
  /// **'Put in message'**
  String get sarneg_putInMessage;

  /// No description provided for @sarneg_needWord.
  ///
  /// In en, this message translates to:
  /// **'Set your team\'s code word first. Everyone who should read the numbers needs the same word.'**
  String get sarneg_needWord;

  /// No description provided for @sarneg_locationOff.
  ///
  /// In en, this message translates to:
  /// **'Location is off for this app'**
  String get sarneg_locationOff;

  /// No description provided for @sarneg_noFix.
  ///
  /// In en, this message translates to:
  /// **'No position fix yet. Try again in the open.'**
  String get sarneg_noFix;

  /// No description provided for @sarneg_composeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Send numbers in SARNEG'**
  String get sarneg_composeTooltip;

  /// No description provided for @sarneg_tapToDecode.
  ///
  /// In en, this message translates to:
  /// **'SARNEG · tap to decode'**
  String get sarneg_tapToDecode;

  /// No description provided for @sarneg_noWordSet.
  ///
  /// In en, this message translates to:
  /// **'SARNEG · no code word set'**
  String get sarneg_noWordSet;

  /// No description provided for @sarneg_decoded.
  ///
  /// In en, this message translates to:
  /// **'Decoded: {text}'**
  String sarneg_decoded(String text);

  /// No description provided for @sarneg_decodeA11y.
  ///
  /// In en, this message translates to:
  /// **'Decode SARNEG numbers'**
  String get sarneg_decodeA11y;

  /// No description provided for @tabMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tabMore;

  /// No description provided for @bgTitle.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get bgTitle;

  /// No description provided for @bgKindTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme glow'**
  String get bgKindTheme;

  /// No description provided for @bgKindSolid.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get bgKindSolid;

  /// No description provided for @bgKindLinear.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get bgKindLinear;

  /// No description provided for @bgKindMesh.
  ///
  /// In en, this message translates to:
  /// **'Mesh blend'**
  String get bgKindMesh;

  /// No description provided for @bgKindPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get bgKindPhoto;

  /// No description provided for @bgColor1.
  ///
  /// In en, this message translates to:
  /// **'First color'**
  String get bgColor1;

  /// No description provided for @bgColor2.
  ///
  /// In en, this message translates to:
  /// **'Second color'**
  String get bgColor2;

  /// No description provided for @bgColorN.
  ///
  /// In en, this message translates to:
  /// **'Color {index}'**
  String bgColorN(int index);

  /// No description provided for @bgDim.
  ///
  /// In en, this message translates to:
  /// **'Dim'**
  String get bgDim;

  /// No description provided for @bgBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get bgBlur;

  /// No description provided for @bgChoosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get bgChoosePhoto;

  /// No description provided for @bgReset.
  ///
  /// In en, this message translates to:
  /// **'Back to the theme\'s background'**
  String get bgReset;

  /// No description provided for @bgHint.
  ///
  /// In en, this message translates to:
  /// **'Cards sit on frosted glass over this. Turn up Dim if text is hard to read.'**
  String get bgHint;

  /// No description provided for @bgPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get bgPreviewTitle;

  /// No description provided for @bgPreviewBody.
  ///
  /// In en, this message translates to:
  /// **'Text on a glass card looks like this.'**
  String get bgPreviewBody;

  /// No description provided for @bgPhotoNotBackedUp.
  ///
  /// In en, this message translates to:
  /// **'The photo stays on this phone and isn\'t included in backups.'**
  String get bgPhotoNotBackedUp;

  /// No description provided for @bgPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t use that photo. Try a different one.'**
  String get bgPhotoFailed;

  /// No description provided for @nlMenu.
  ///
  /// In en, this message translates to:
  /// **'Photo or color'**
  String get nlMenu;

  /// No description provided for @nlTitle.
  ///
  /// In en, this message translates to:
  /// **'Look for {name}'**
  String nlTitle(String name);

  /// No description provided for @nlHint.
  ///
  /// In en, this message translates to:
  /// **'Only on this phone. It\'s never sent over the mesh.'**
  String get nlHint;

  /// No description provided for @nlChoosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get nlChoosePhoto;

  /// No description provided for @nlRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get nlRemovePhoto;

  /// No description provided for @nlClear.
  ///
  /// In en, this message translates to:
  /// **'Use the default look'**
  String get nlClear;

  /// No description provided for @nlColorN.
  ///
  /// In en, this message translates to:
  /// **'Color {index}'**
  String nlColorN(int index);

  /// No description provided for @nlPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t use that photo. Try a different one.'**
  String get nlPhotoFailed;

  /// No description provided for @snsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sensors'**
  String get snsTitle;

  /// No description provided for @snsNone.
  ///
  /// In en, this message translates to:
  /// **'No sensor readings from your radio.'**
  String get snsNone;

  /// No description provided for @chatJumpLatest.
  ///
  /// In en, this message translates to:
  /// **'Jump to the latest message'**
  String get chatJumpLatest;

  /// No description provided for @pvSent9.
  ///
  /// In en, this message translates to:
  /// **'Requests for web pages linked in chats, only if you turn on Link previews; the linked site sees your IP address'**
  String get pvSent9;

  /// No description provided for @tlgTitle.
  ///
  /// In en, this message translates to:
  /// **'Track log'**
  String get tlgTitle;

  /// No description provided for @tlgToolSub.
  ///
  /// In en, this message translates to:
  /// **'Record where you go, export it as GPX, or get a warning when you stray from it'**
  String get tlgToolSub;

  /// No description provided for @tlgSources.
  ///
  /// In en, this message translates to:
  /// **'Points come from your radio\'s GPS while it\'s connected, and from this phone\'s location while the app is open. Tracks stay on this phone.'**
  String get tlgSources;

  /// No description provided for @tlgStart.
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get tlgStart;

  /// No description provided for @tlgStop.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get tlgStop;

  /// No description provided for @tlgRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get tlgRecording;

  /// No description provided for @tlgStats.
  ///
  /// In en, this message translates to:
  /// **'{points} points • {distance} • {time}'**
  String tlgStats(int points, String distance, String time);

  /// No description provided for @tlgSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved tracks'**
  String get tlgSaved;

  /// No description provided for @tlgEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tracks yet. Start a recording before you head out.'**
  String get tlgEmpty;

  /// No description provided for @tlgShowMap.
  ///
  /// In en, this message translates to:
  /// **'Show on the map'**
  String get tlgShowMap;

  /// No description provided for @tlgOnMap.
  ///
  /// In en, this message translates to:
  /// **'Added to the map as a layer.'**
  String get tlgOnMap;

  /// No description provided for @tlgMapFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add this track to the map.'**
  String get tlgMapFailed;

  /// No description provided for @tlgExport.
  ///
  /// In en, this message translates to:
  /// **'Export GPX'**
  String get tlgExport;

  /// No description provided for @tlgWatchAt.
  ///
  /// In en, this message translates to:
  /// **'Warn me if I stray more than {distance}'**
  String tlgWatchAt(String distance);

  /// No description provided for @tlgUnwatch.
  ///
  /// In en, this message translates to:
  /// **'Stop the stray warning'**
  String get tlgUnwatch;

  /// No description provided for @tlgWatching.
  ///
  /// In en, this message translates to:
  /// **'Watching {name}: warns past {distance}'**
  String tlgWatching(String name, String distance);

  /// No description provided for @tlgWaitingFix.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a position.'**
  String get tlgWaitingFix;

  /// No description provided for @tlgOffNow.
  ///
  /// In en, this message translates to:
  /// **'You are {distance} from it now.'**
  String tlgOffNow(String distance);

  /// No description provided for @tlgDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get tlgDelete;

  /// No description provided for @tlgDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this track?'**
  String get tlgDeleteQ;

  /// No description provided for @tlgDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Track {date}'**
  String tlgDefaultName(String date);

  /// No description provided for @tlgPhoneLocationOff.
  ///
  /// In en, this message translates to:
  /// **'Phone location is off ({reason}). The radio\'s GPS can still record.'**
  String tlgPhoneLocationOff(String reason);

  /// No description provided for @tlgOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Off your route'**
  String get tlgOffTitle;

  /// No description provided for @tlgOffBody.
  ///
  /// In en, this message translates to:
  /// **'You are {distance} from {name}.'**
  String tlgOffBody(String distance, String name);

  /// No description provided for @gdTitle.
  ///
  /// In en, this message translates to:
  /// **'Field guide'**
  String get gdTitle;

  /// No description provided for @gdToolSub.
  ///
  /// In en, this message translates to:
  /// **'Mesh basics, batteries in the cold, solar and antennas'**
  String get gdToolSub;

  /// No description provided for @gdSecMesh.
  ///
  /// In en, this message translates to:
  /// **'Getting on the mesh'**
  String get gdSecMesh;

  /// No description provided for @gdMesh1.
  ///
  /// In en, this message translates to:
  /// **'Your phone talks to your radio over Bluetooth, USB or Wi-Fi; the radio talks to the mesh over LoRa. Messages still work with no phone signal.'**
  String get gdMesh1;

  /// No description provided for @gdMesh2.
  ///
  /// In en, this message translates to:
  /// **'Every radio that hears a message can pass it on. Each pass is a hop, and the hop limit (3 by default) sets how far a message spreads.'**
  String get gdMesh2;

  /// No description provided for @gdMesh3.
  ///
  /// In en, this message translates to:
  /// **'Leave your role as Client unless your radio sits somewhere high and is always on. Too many routers make the mesh worse, not better.'**
  String get gdMesh3;

  /// No description provided for @gdMesh4.
  ///
  /// In en, this message translates to:
  /// **'Keep messages short and avoid flooding busy channels: every message uses shared airtime.'**
  String get gdMesh4;

  /// No description provided for @gdSecCold.
  ///
  /// In en, this message translates to:
  /// **'Batteries in the cold'**
  String get gdSecCold;

  /// No description provided for @gdCold1.
  ///
  /// In en, this message translates to:
  /// **'Don’t charge lithium batteries below freezing (0 °C / 32 °F): it damages them permanently.'**
  String get gdCold1;

  /// No description provided for @gdCold2.
  ///
  /// In en, this message translates to:
  /// **'Carry the radio inside your jacket. Cold cuts capacity, but it comes back once the battery warms up.'**
  String get gdCold2;

  /// No description provided for @gdCold3.
  ///
  /// In en, this message translates to:
  /// **'For fixed sites in cold climates, LiFePO4 copes better than lithium-ion; a heated or insulated box helps either.'**
  String get gdCold3;

  /// No description provided for @gdSecSolar.
  ///
  /// In en, this message translates to:
  /// **'Solar for fixed nodes'**
  String get gdSecSolar;

  /// No description provided for @gdSolar1.
  ///
  /// In en, this message translates to:
  /// **'A node uses little power, but size the panel and battery for your darkest winter week, not a summer day.'**
  String get gdSolar1;

  /// No description provided for @gdSolar2.
  ///
  /// In en, this message translates to:
  /// **'Face the panel toward the equator and tilt it steeply in winter; keep snow and shade off it.'**
  String get gdSolar2;

  /// No description provided for @gdSecAntenna.
  ///
  /// In en, this message translates to:
  /// **'Antennas and placement'**
  String get gdSecAntenna;

  /// No description provided for @gdAnt1.
  ///
  /// In en, this message translates to:
  /// **'Height beats power: a radio a few meters up reaches far more than one on a desk.'**
  String get gdAnt1;

  /// No description provided for @gdAnt2.
  ///
  /// In en, this message translates to:
  /// **'Keep the antenna vertical and clear of metal, and use one made for your band (for example 915 MHz in the US, 868 MHz in Europe). Never transmit without one.'**
  String get gdAnt2;

  /// No description provided for @gdSecMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get gdSecMore;

  /// No description provided for @gdMore.
  ///
  /// In en, this message translates to:
  /// **'Meshtastic documentation: meshtastic.org/docs'**
  String get gdMore;

  /// No description provided for @tgSection.
  ///
  /// In en, this message translates to:
  /// **'Something else wrong?'**
  String get tgSection;

  /// No description provided for @tgNoDelivery.
  ///
  /// In en, this message translates to:
  /// **'Messages aren’t delivered'**
  String get tgNoDelivery;

  /// No description provided for @tgHearNobody.
  ///
  /// In en, this message translates to:
  /// **'I don’t hear anyone'**
  String get tgHearNobody;

  /// No description provided for @tgStartHere.
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get tgStartHere;

  /// No description provided for @tgOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get tgOk;

  /// No description provided for @tgProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get tgProblem;

  /// No description provided for @tgUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Can’t check'**
  String get tgUnchecked;

  /// No description provided for @tgAllOk.
  ///
  /// In en, this message translates to:
  /// **'Every check passed. If it still doesn’t work, the steps below are worth a look.'**
  String get tgAllOk;

  /// No description provided for @tgConnected.
  ///
  /// In en, this message translates to:
  /// **'Your radio is connected'**
  String get tgConnected;

  /// No description provided for @tgConnectedAdvice.
  ///
  /// In en, this message translates to:
  /// **'Connect your radio first: Nodes → Scan for radios.'**
  String get tgConnectedAdvice;

  /// No description provided for @tgHeardRecently.
  ///
  /// In en, this message translates to:
  /// **'The people you message were heard in the last day'**
  String get tgHeardRecently;

  /// No description provided for @tgHeardRecentlyAdvice.
  ///
  /// In en, this message translates to:
  /// **'Someone not heard in a while may be out of range or switched off. A direct message can’t be acknowledged until they’re back.'**
  String get tgHeardRecentlyAdvice;

  /// No description provided for @tgNeighbours.
  ///
  /// In en, this message translates to:
  /// **'Your radio hears other nodes'**
  String get tgNeighbours;

  /// No description provided for @tgNeighboursAdvice.
  ///
  /// In en, this message translates to:
  /// **'Nothing heard in the last hour means your radio can’t reach the mesh from here. Raise the antenna, go higher, or move closer to other nodes.'**
  String get tgNeighboursAdvice;

  /// No description provided for @tgBusy.
  ///
  /// In en, this message translates to:
  /// **'The channel isn’t too busy'**
  String get tgBusy;

  /// No description provided for @tgBusyAdvice.
  ///
  /// In en, this message translates to:
  /// **'Above 40% channel use, messages collide and get lost. Send less, and check nobody nearby is flooding the mesh.'**
  String get tgBusyAdvice;

  /// No description provided for @tgSameChannel.
  ///
  /// In en, this message translates to:
  /// **'You share a channel with the people you message'**
  String get tgSameChannel;

  /// No description provided for @tgSameChannelAdvice.
  ///
  /// In en, this message translates to:
  /// **'Channel messages only reach radios with the same channel name and key. Share the channel’s QR code to be sure.'**
  String get tgSameChannelAdvice;

  /// No description provided for @tgHops.
  ///
  /// In en, this message translates to:
  /// **'Your hop limit reaches them'**
  String get tgHops;

  /// No description provided for @tgHopsAdvice.
  ///
  /// In en, this message translates to:
  /// **'Each relay uses one hop. If they’re far away, raise the hop limit in Radio settings → LoRa; more than 3 is rarely needed.'**
  String get tgHopsAdvice;

  /// No description provided for @tgRegion.
  ///
  /// In en, this message translates to:
  /// **'Your radio has a region set'**
  String get tgRegion;

  /// No description provided for @tgRegionAdvice.
  ///
  /// In en, this message translates to:
  /// **'A radio with no region set can’t transmit. Choose your country’s region in Radio settings → LoRa.'**
  String get tgRegionAdvice;

  /// No description provided for @tgPreset.
  ///
  /// In en, this message translates to:
  /// **'Your radio uses the same preset as the local mesh'**
  String get tgPreset;

  /// No description provided for @tgPresetAdvice.
  ///
  /// In en, this message translates to:
  /// **'Radios on a different modem preset or frequency slot hear no one. Long Fast is the default; ask your local mesh what they use.'**
  String get tgPresetAdvice;

  /// No description provided for @tgAntenna.
  ///
  /// In en, this message translates to:
  /// **'The antenna is fitted'**
  String get tgAntenna;

  /// No description provided for @tgAntennaAdvice.
  ///
  /// In en, this message translates to:
  /// **'Make sure the antenna is screwed on firmly. Never transmit without one; it can damage the radio.'**
  String get tgAntennaAdvice;

  /// No description provided for @bwTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery watch'**
  String get bwTitle;

  /// No description provided for @bwToolSub.
  ///
  /// In en, this message translates to:
  /// **'Every node that reports its battery, the most worrying first'**
  String get bwToolSub;

  /// No description provided for @bwEmpty.
  ///
  /// In en, this message translates to:
  /// **'No node has reported its battery yet.'**
  String get bwEmpty;

  /// No description provided for @bwPlugged.
  ///
  /// In en, this message translates to:
  /// **'On external power'**
  String get bwPlugged;

  /// No description provided for @bwSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get bwSteady;

  /// No description provided for @bwNoTrend.
  ///
  /// In en, this message translates to:
  /// **'Not enough readings yet for a trend'**
  String get bwNoTrend;

  /// No description provided for @bwRising.
  ///
  /// In en, this message translates to:
  /// **'Rising about {rate}% a day'**
  String bwRising(String rate);

  /// No description provided for @bwDropping.
  ///
  /// In en, this message translates to:
  /// **'Dropping about {rate}% a day'**
  String bwDropping(String rate);

  /// No description provided for @bwDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{about 1 day left} other{about {days} days left}}'**
  String bwDaysLeft(int days);

  /// No description provided for @bwUnderDay.
  ///
  /// In en, this message translates to:
  /// **'less than a day left'**
  String get bwUnderDay;

  /// No description provided for @bwPluggedShort.
  ///
  /// In en, this message translates to:
  /// **'Plugged in'**
  String get bwPluggedShort;

  /// No description provided for @svcFavBack.
  ///
  /// In en, this message translates to:
  /// **'{name} is back'**
  String svcFavBack(String name);

  /// No description provided for @svcFavBackBody.
  ///
  /// In en, this message translates to:
  /// **'Heard again after {time} of silence.'**
  String svcFavBackBody(String time);

  /// No description provided for @setFavBack.
  ///
  /// In en, this message translates to:
  /// **'Favorite is back'**
  String get setFavBack;

  /// No description provided for @setFavBackSub.
  ///
  /// In en, this message translates to:
  /// **'When a favorite is heard again after {time} or more of silence'**
  String setFavBackSub(String time);

  /// No description provided for @setBackAfter.
  ///
  /// In en, this message translates to:
  /// **'Back after at least'**
  String get setBackAfter;

  /// No description provided for @lnkPrevTitle.
  ///
  /// In en, this message translates to:
  /// **'Link previews'**
  String get lnkPrevTitle;

  /// No description provided for @lnkPrevSub.
  ///
  /// In en, this message translates to:
  /// **'Show the title of web links in chats. This fetches the page from the internet, so the site sees your phone ask for it.'**
  String get lnkPrevSub;

  /// No description provided for @teamTitle.
  ///
  /// In en, this message translates to:
  /// **'Team setup'**
  String get teamTitle;

  /// No description provided for @teamToolSub.
  ///
  /// In en, this message translates to:
  /// **'Channels, radio settings and trip contacts in one QR code'**
  String get teamToolSub;

  /// No description provided for @teamIntro.
  ///
  /// In en, this message translates to:
  /// **'Everything a teammate needs in one scan: your channels and their keys, the radio settings, and your trip contacts, including you.'**
  String get teamIntro;

  /// No description provided for @teamChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get teamChannels;

  /// No description provided for @teamContacts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trip contact} other{{count} trip contacts}}'**
  String teamContacts(int count);

  /// No description provided for @teamHowTo.
  ///
  /// In en, this message translates to:
  /// **'On the other phone: More → Settings → Channels → Join with QR code or link, then scan this code.'**
  String get teamHowTo;

  /// No description provided for @teamAddContacts.
  ///
  /// In en, this message translates to:
  /// **'Add them as trip contacts'**
  String get teamAddContacts;

  /// No description provided for @teamAddContactsSub.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{They are already your trip contacts.} =1{Adds 1 new contact to your trip.} other{Adds {count} new contacts to your trip.}}'**
  String teamAddContactsSub(int count);

  /// No description provided for @teamAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trip contact added.} other{{count} trip contacts added.}}'**
  String teamAdded(int count);

  /// No description provided for @teamShareButton.
  ///
  /// In en, this message translates to:
  /// **'Share team setup'**
  String get teamShareButton;

  /// No description provided for @maTitle.
  ///
  /// In en, this message translates to:
  /// **'Mesh activity'**
  String get maTitle;

  /// No description provided for @maToolSub.
  ///
  /// In en, this message translates to:
  /// **'Field stats, network changes and a live packet log'**
  String get maToolSub;

  /// No description provided for @maTabStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get maTabStats;

  /// No description provided for @maTabChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get maTabChanges;

  /// No description provided for @maTabPackets.
  ///
  /// In en, this message translates to:
  /// **'Packets'**
  String get maTabPackets;

  /// No description provided for @maRealOnly.
  ///
  /// In en, this message translates to:
  /// **'Recorded from your radio while it’s connected. The demo radio isn’t recorded.'**
  String get maRealOnly;

  /// No description provided for @maLastHour.
  ///
  /// In en, this message translates to:
  /// **'Last hour'**
  String get maLastHour;

  /// No description provided for @maPackets.
  ///
  /// In en, this message translates to:
  /// **'Packets heard'**
  String get maPackets;

  /// No description provided for @maSenders.
  ///
  /// In en, this message translates to:
  /// **'Nodes heard'**
  String get maSenders;

  /// No description provided for @maDirect.
  ///
  /// In en, this message translates to:
  /// **'Heard directly'**
  String get maDirect;

  /// No description provided for @maAvgHops.
  ///
  /// In en, this message translates to:
  /// **'Average hops'**
  String get maAvgHops;

  /// No description provided for @maSnrRange.
  ///
  /// In en, this message translates to:
  /// **'Signal (SNR)'**
  String get maSnrRange;

  /// No description provided for @maMqtt.
  ///
  /// In en, this message translates to:
  /// **'Through the internet (MQTT)'**
  String get maMqtt;

  /// No description provided for @maByKind.
  ///
  /// In en, this message translates to:
  /// **'By type'**
  String get maByKind;

  /// No description provided for @maBusiest.
  ///
  /// In en, this message translates to:
  /// **'Heard most'**
  String get maBusiest;

  /// No description provided for @maNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing heard yet. Connect your radio and leave this open for a while.'**
  String get maNothing;

  /// No description provided for @maNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No changes yet. Nodes appearing, going quiet, coming back or being renamed show here.'**
  String get maNoChanges;

  /// No description provided for @maAppeared.
  ///
  /// In en, this message translates to:
  /// **'{name} appeared'**
  String maAppeared(String name);

  /// No description provided for @maQuiet.
  ///
  /// In en, this message translates to:
  /// **'{name} went quiet'**
  String maQuiet(String name);

  /// No description provided for @maBack.
  ///
  /// In en, this message translates to:
  /// **'{name} is back'**
  String maBack(String name);

  /// No description provided for @maRenamed.
  ///
  /// In en, this message translates to:
  /// **'{old} is now {name}'**
  String maRenamed(String old, String name);

  /// No description provided for @maClear.
  ///
  /// In en, this message translates to:
  /// **'Clear changes'**
  String get maClear;

  /// No description provided for @maEveryone.
  ///
  /// In en, this message translates to:
  /// **'everyone'**
  String get maEveryone;

  /// No description provided for @maHops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{direct} =1{1 hop} other{{count} hops}}'**
  String maHops(int count);

  /// No description provided for @maViaMqtt.
  ///
  /// In en, this message translates to:
  /// **'via MQTT'**
  String get maViaMqtt;

  /// No description provided for @maFromTo.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to}'**
  String maFromTo(String from, String to);

  /// No description provided for @ahTitle.
  ///
  /// In en, this message translates to:
  /// **'Antenna hunt'**
  String get ahTitle;

  /// No description provided for @ahToolSub.
  ///
  /// In en, this message translates to:
  /// **'Clicks speed up as the signal from one node gets stronger, for aiming an antenna or finding a spot'**
  String get ahToolSub;

  /// No description provided for @ahPick.
  ///
  /// In en, this message translates to:
  /// **'Choose a node you hear directly'**
  String get ahPick;

  /// No description provided for @ahNoneDirect.
  ///
  /// In en, this message translates to:
  /// **'No node heard directly yet. Antenna hunt needs a node your radio hears with no relay in between.'**
  String get ahNoneDirect;

  /// No description provided for @ahStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get ahStart;

  /// No description provided for @ahStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get ahStop;

  /// No description provided for @ahSound.
  ///
  /// In en, this message translates to:
  /// **'Clicks and vibration'**
  String get ahSound;

  /// No description provided for @ahPing.
  ///
  /// In en, this message translates to:
  /// **'Ask it to reply every 30 s'**
  String get ahPing;

  /// No description provided for @ahPingSub.
  ///
  /// In en, this message translates to:
  /// **'Sends a traceroute each time. It uses airtime, so leave it off on a busy mesh; without it, any packet the node sends still counts.'**
  String get ahPingSub;

  /// No description provided for @ahWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to transmit…'**
  String ahWaiting(String name);

  /// No description provided for @ahYouHear.
  ///
  /// In en, this message translates to:
  /// **'You hear it'**
  String get ahYouHear;

  /// No description provided for @ahTheyHear.
  ///
  /// In en, this message translates to:
  /// **'It hears you'**
  String get ahTheyHear;

  /// No description provided for @ahBest.
  ///
  /// In en, this message translates to:
  /// **'Best so far'**
  String get ahBest;

  /// No description provided for @ahAgo.
  ///
  /// In en, this message translates to:
  /// **'Last heard {seconds} s ago'**
  String ahAgo(int seconds);

  /// No description provided for @ahLost.
  ///
  /// In en, this message translates to:
  /// **'Not heard for a while: clicks stopped.'**
  String get ahLost;

  /// No description provided for @ahChange.
  ///
  /// In en, this message translates to:
  /// **'Change node'**
  String get ahChange;

  /// No description provided for @srTitle.
  ///
  /// In en, this message translates to:
  /// **'Relay SOS the mesh can’t carry'**
  String get srTitle;

  /// No description provided for @srSub.
  ///
  /// In en, this message translates to:
  /// **'When a NOTORYX SOS on a channel reaches you with no hops left, or your radio is set not to rebroadcast, pass it on once from your radio. Uses airtime; off by default.'**
  String get srSub;

  /// No description provided for @srCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Relayed 1 SOS so far.} other{Relayed {count} SOS so far.}}'**
  String srCount(int count);

  /// No description provided for @srRelayedTitle.
  ///
  /// In en, this message translates to:
  /// **'You passed on an SOS'**
  String get srRelayedTitle;

  /// No description provided for @srRelayedBody.
  ///
  /// In en, this message translates to:
  /// **'Your radio relayed the SOS from {name} on the same channel.'**
  String srRelayedBody(String name);

  /// No description provided for @trlTitle.
  ///
  /// In en, this message translates to:
  /// **'Trail routing'**
  String get trlTitle;

  /// No description provided for @trlToolSub.
  ///
  /// In en, this message translates to:
  /// **'Plan walking routes with no signal, over trails you download beforehand'**
  String get trlToolSub;

  /// No description provided for @trlIntro.
  ///
  /// In en, this message translates to:
  /// **'Download the trails around you while you have signal. Later, plan walking routes along them anywhere in that area, with no signal at all.'**
  String get trlIntro;

  /// No description provided for @trlPlanSection.
  ///
  /// In en, this message translates to:
  /// **'Plan a route from where you are'**
  String get trlPlanSection;

  /// No description provided for @trlTo.
  ///
  /// In en, this message translates to:
  /// **'To: a peak, hut, trailhead or saved waypoint'**
  String get trlTo;

  /// No description provided for @trlNoAreas.
  ///
  /// In en, this message translates to:
  /// **'Download an area first, below.'**
  String get trlNoAreas;

  /// No description provided for @trlAreasSection.
  ///
  /// In en, this message translates to:
  /// **'Downloaded areas'**
  String get trlAreasSection;

  /// No description provided for @trlDownloadHint.
  ///
  /// In en, this message translates to:
  /// **'Trails and named places come from OpenStreetMap. Downloading sends the area’s bounds to the Overpass service, which sees your IP address.'**
  String get trlDownloadHint;

  /// No description provided for @trlWithin.
  ///
  /// In en, this message translates to:
  /// **'Within {distance}'**
  String trlWithin(String distance);

  /// No description provided for @trlDownload.
  ///
  /// In en, this message translates to:
  /// **'Download trails around me'**
  String get trlDownload;

  /// No description provided for @trlSaved.
  ///
  /// In en, this message translates to:
  /// **'Area saved. It works with no signal now.'**
  String get trlSaved;

  /// No description provided for @trlAreaName.
  ///
  /// In en, this message translates to:
  /// **'Trails near me, {date}'**
  String trlAreaName(String date);

  /// No description provided for @trlNoPosition.
  ///
  /// In en, this message translates to:
  /// **'No position yet. Connect a radio with GPS, or allow this phone’s location.'**
  String get trlNoPosition;

  /// No description provided for @trlTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That area is too large to download at once.'**
  String get trlTooLarge;

  /// No description provided for @trlFull.
  ///
  /// In en, this message translates to:
  /// **'Not enough room: delete an area first.'**
  String get trlFull;

  /// No description provided for @trlNoTrails.
  ///
  /// In en, this message translates to:
  /// **'No trails or named places found there.'**
  String get trlNoTrails;

  /// No description provided for @trlFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t download. Check the internet connection and try again.'**
  String get trlFailed;

  /// No description provided for @trlNoArea.
  ///
  /// In en, this message translates to:
  /// **'You and that place aren’t in the same downloaded area.'**
  String get trlNoArea;

  /// No description provided for @trlStartFar.
  ///
  /// In en, this message translates to:
  /// **'You’re more than 500 m from any downloaded trail.'**
  String get trlStartFar;

  /// No description provided for @trlEndFar.
  ///
  /// In en, this message translates to:
  /// **'That place is more than 500 m from any downloaded trail.'**
  String get trlEndFar;

  /// No description provided for @trlNotConnected.
  ///
  /// In en, this message translates to:
  /// **'No trail connects you to that place in this area.'**
  String get trlNotConnected;

  /// No description provided for @trlDamaged.
  ///
  /// In en, this message translates to:
  /// **'This area’s trail data is damaged. Delete it and download it again.'**
  String get trlDamaged;

  /// No description provided for @trlRouteTo.
  ///
  /// In en, this message translates to:
  /// **'Route to {name}'**
  String trlRouteTo(String name);

  /// No description provided for @trlRouteStats.
  ///
  /// In en, this message translates to:
  /// **'{distance} • about {time} at an easy pace'**
  String trlRouteStats(String distance, String time);

  /// No description provided for @trlNoClimb.
  ///
  /// In en, this message translates to:
  /// **'The time doesn’t include climbing; allow more in hills.'**
  String get trlNoClimb;

  /// No description provided for @trlKindPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get trlKindPeak;

  /// No description provided for @trlKindPass.
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get trlKindPass;

  /// No description provided for @trlKindSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring'**
  String get trlKindSpring;

  /// No description provided for @trlKindHut.
  ///
  /// In en, this message translates to:
  /// **'Hut'**
  String get trlKindHut;

  /// No description provided for @trlKindCampsite.
  ///
  /// In en, this message translates to:
  /// **'Campsite'**
  String get trlKindCampsite;

  /// No description provided for @trlKindViewpoint.
  ///
  /// In en, this message translates to:
  /// **'Viewpoint'**
  String get trlKindViewpoint;

  /// No description provided for @trlKindShelter.
  ///
  /// In en, this message translates to:
  /// **'Shelter'**
  String get trlKindShelter;

  /// No description provided for @trlKindTrailhead.
  ///
  /// In en, this message translates to:
  /// **'Trailhead'**
  String get trlKindTrailhead;

  /// No description provided for @trlKindTown.
  ///
  /// In en, this message translates to:
  /// **'Town'**
  String get trlKindTown;

  /// No description provided for @trlKindLocality.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get trlKindLocality;

  /// No description provided for @trlKindWaypoint.
  ///
  /// In en, this message translates to:
  /// **'Saved waypoint'**
  String get trlKindWaypoint;

  /// No description provided for @pvSent10.
  ///
  /// In en, this message translates to:
  /// **'The bounds of an area to OpenStreetMap’s Overpass service, only when you download trails; it sees your IP address'**
  String get pvSent10;

  /// No description provided for @homeFieldTools.
  ///
  /// In en, this message translates to:
  /// **'Field tools'**
  String get homeFieldTools;

  /// No description provided for @sarneg_wordHidden.
  ///
  /// In en, this message translates to:
  /// **'Code word hidden'**
  String get sarneg_wordHidden;

  /// No description provided for @sarneg_randomWord.
  ///
  /// In en, this message translates to:
  /// **'Random word'**
  String get sarneg_randomWord;

  /// No description provided for @sarneg_wellKnownWord.
  ///
  /// In en, this message translates to:
  /// **'This word is printed in public guides, so anyone can try it. A random word is safer.'**
  String get sarneg_wellKnownWord;

  /// No description provided for @sarneg_clipboardClears.
  ///
  /// In en, this message translates to:
  /// **'The clipboard is cleared in 1 minute. Some keyboards keep their own clipboard history; clear it in the keyboard if you need to.'**
  String get sarneg_clipboardClears;

  /// No description provided for @sarneg_autoClear.
  ///
  /// In en, this message translates to:
  /// **'Clears after 1 minute without typing.'**
  String get sarneg_autoClear;

  /// No description provided for @sarneg_optionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get sarneg_optionsTitle;

  /// No description provided for @sarneg_keepZone.
  ///
  /// In en, this message translates to:
  /// **'Keep grid zone in clear'**
  String get sarneg_keepZone;

  /// No description provided for @sarneg_keepZoneHint.
  ///
  /// In en, this message translates to:
  /// **'17S 4823 goes out as 17s KSAC. The zone is rarely secret, and other SARNEG tools read it this way.'**
  String get sarneg_keepZoneHint;

  /// No description provided for @sarneg_noMarker.
  ///
  /// In en, this message translates to:
  /// **'Send without the [SARNEG] marker'**
  String get sarneg_noMarker;

  /// No description provided for @sarneg_noMarkerHint.
  ///
  /// In en, this message translates to:
  /// **'Listeners can\'t tell that numbers are hidden. Your team must turn on Decode unmarked messages.'**
  String get sarneg_noMarkerHint;

  /// No description provided for @sarneg_readUnmarked.
  ///
  /// In en, this message translates to:
  /// **'Decode unmarked messages'**
  String get sarneg_readUnmarked;

  /// No description provided for @sarneg_readUnmarkedHint.
  ///
  /// In en, this message translates to:
  /// **'A message without the marker gets a decode line when all its capital letters belong to the day\'s word.'**
  String get sarneg_readUnmarkedHint;

  /// No description provided for @sarneg_wipeAfter.
  ///
  /// In en, this message translates to:
  /// **'Delete all words after a day'**
  String get sarneg_wipeAfter;

  /// No description provided for @sarneg_wipeAfterOff.
  ///
  /// In en, this message translates to:
  /// **'Off. Dated words are deleted once their day has passed.'**
  String get sarneg_wipeAfterOff;

  /// No description provided for @sarneg_wipeAfterSet.
  ///
  /// In en, this message translates to:
  /// **'Every word is deleted after {day}.'**
  String sarneg_wipeAfterSet(String day);

  /// No description provided for @sarneg_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sarneg_remove;

  /// No description provided for @sarneg_sardotTitle.
  ///
  /// In en, this message translates to:
  /// **'SARDOT reference point'**
  String get sarneg_sardotTitle;

  /// No description provided for @sarneg_sardotHint.
  ///
  /// In en, this message translates to:
  /// **'Send a bearing and distance from a secret point instead of a position. Agree the point in person: it is never sent.'**
  String get sarneg_sardotHint;

  /// No description provided for @sarneg_sardotSet.
  ///
  /// In en, this message translates to:
  /// **'Reference point set'**
  String get sarneg_sardotSet;

  /// No description provided for @sarneg_sardotNone.
  ///
  /// In en, this message translates to:
  /// **'No reference point'**
  String get sarneg_sardotNone;

  /// No description provided for @sarneg_useMyPosition.
  ///
  /// In en, this message translates to:
  /// **'Use my position'**
  String get sarneg_useMyPosition;

  /// No description provided for @sarneg_typePoint.
  ///
  /// In en, this message translates to:
  /// **'Type a point'**
  String get sarneg_typePoint;

  /// No description provided for @sarneg_pointLabel.
  ///
  /// In en, this message translates to:
  /// **'Latitude, longitude'**
  String get sarneg_pointLabel;

  /// No description provided for @sarneg_pointInvalid.
  ///
  /// In en, this message translates to:
  /// **'Type latitude, longitude, for example 41.33, -73.09'**
  String get sarneg_pointInvalid;

  /// No description provided for @sarneg_addSardot.
  ///
  /// In en, this message translates to:
  /// **'Add SARDOT from my position'**
  String get sarneg_addSardot;

  /// No description provided for @sarneg_showOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get sarneg_showOnMap;

  /// No description provided for @sarneg_mapTitle.
  ///
  /// In en, this message translates to:
  /// **'Decoded position'**
  String get sarneg_mapTitle;

  /// No description provided for @sarneg_authTitle.
  ///
  /// In en, this message translates to:
  /// **'Number and letter of the day'**
  String get sarneg_authTitle;

  /// No description provided for @sarneg_authHint.
  ///
  /// In en, this message translates to:
  /// **'Challenge and reply: they say a number, you answer the number that adds up to the number of the day. Kept on this phone only.'**
  String get sarneg_authHint;

  /// No description provided for @sarneg_numberOfDay.
  ///
  /// In en, this message translates to:
  /// **'Number of the day (0 to 99)'**
  String get sarneg_numberOfDay;

  /// No description provided for @sarneg_letterOfDay.
  ///
  /// In en, this message translates to:
  /// **'Letter of the day'**
  String get sarneg_letterOfDay;

  /// No description provided for @sarneg_notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get sarneg_notSet;

  /// No description provided for @sarneg_numberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use a number from 0 to 99'**
  String get sarneg_numberInvalid;

  /// No description provided for @sarneg_letterInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use one letter, A to Z'**
  String get sarneg_letterInvalid;

  /// No description provided for @sarneg_challenge.
  ///
  /// In en, this message translates to:
  /// **'Number they said'**
  String get sarneg_challenge;

  /// No description provided for @sarneg_reply.
  ///
  /// In en, this message translates to:
  /// **'Reply: {number}'**
  String sarneg_reply(int number);

  /// No description provided for @sarneg_noReply.
  ///
  /// In en, this message translates to:
  /// **'No valid reply: that number is bigger than the number of the day.'**
  String get sarneg_noReply;

  /// No description provided for @sarneg_maybeUnmarked.
  ///
  /// In en, this message translates to:
  /// **'Maybe SARNEG · tap to decode'**
  String get sarneg_maybeUnmarked;

  /// No description provided for @sarneg_guideTitle.
  ///
  /// In en, this message translates to:
  /// **'SARNEG or real encryption?'**
  String get sarneg_guideTitle;

  /// No description provided for @sarneg_guideBody.
  ///
  /// In en, this message translates to:
  /// **'SARNEG swaps digits for letters with one shared word. Anyone who hears a few messages can work the word out, so it only keeps numbers from a casual listener. It is not encryption.\n\nFor real secrecy, use a private channel with its own key. The radio encrypts everything on it, and only people with the key can read it.\n\nSARNEG still helps on top of that: on shared or public channels, through relays and bridges, in logs and screenshots, and against someone who has the channel key but not the code word.'**
  String get sarneg_guideBody;

  /// No description provided for @frHopDirect.
  ///
  /// In en, this message translates to:
  /// **'direct'**
  String get frHopDirect;

  /// No description provided for @frHopRelayed.
  ///
  /// In en, this message translates to:
  /// **'relayed'**
  String get frHopRelayed;

  /// No description provided for @frHopUnknown.
  ///
  /// In en, this message translates to:
  /// **'hops unknown'**
  String get frHopUnknown;

  /// No description provided for @frDriveReading.
  ///
  /// In en, this message translates to:
  /// **'Node {node} • {hops} • SNR {snr} • RSSI {rssi}'**
  String frDriveReading(String node, String hops, String snr, String rssi);

  /// No description provided for @drvTitle.
  ///
  /// In en, this message translates to:
  /// **'Drive'**
  String get drvTitle;

  /// No description provided for @drvToolSub.
  ///
  /// In en, this message translates to:
  /// **'Map where the mesh reaches as you drive'**
  String get drvToolSub;

  /// No description provided for @drvOpen.
  ///
  /// In en, this message translates to:
  /// **'Open drive screen'**
  String get drvOpen;

  /// No description provided for @drvName.
  ///
  /// In en, this message translates to:
  /// **'Drive name (optional)'**
  String get drvName;

  /// No description provided for @drvStart.
  ///
  /// In en, this message translates to:
  /// **'Start drive'**
  String get drvStart;

  /// No description provided for @drvStop.
  ///
  /// In en, this message translates to:
  /// **'Stop drive'**
  String get drvStop;

  /// No description provided for @drvPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Drive paused'**
  String get drvPausedTitle;

  /// No description provided for @drvPausedRadio.
  ///
  /// In en, this message translates to:
  /// **'The radio disconnected. The drive carries on by itself when it reconnects.'**
  String get drvPausedRadio;

  /// No description provided for @drvPausedLocation.
  ///
  /// In en, this message translates to:
  /// **'Location stopped. Open the drive screen to carry on.'**
  String get drvPausedLocation;

  /// No description provided for @drvPausedName.
  ///
  /// In en, this message translates to:
  /// **'Paused: {name}'**
  String drvPausedName(String name);

  /// No description provided for @drvPausedBanner.
  ///
  /// In en, this message translates to:
  /// **'Nothing is saved until the radio is back. The drive carries on by itself when this radio reconnects, or finish it now.'**
  String get drvPausedBanner;

  /// No description provided for @drvResume.
  ///
  /// In en, this message translates to:
  /// **'Resume drive'**
  String get drvResume;

  /// No description provided for @drvFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish drive'**
  String get drvFinish;

  /// No description provided for @drvRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get drvRecording;

  /// No description provided for @drvScreenOff.
  ///
  /// In en, this message translates to:
  /// **'GPS keeps running with the screen off until you stop the drive.'**
  String get drvScreenOff;

  /// No description provided for @drvNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to start a drive.'**
  String get drvNotConnected;

  /// No description provided for @drvShowing.
  ///
  /// In en, this message translates to:
  /// **'On the map: {name}'**
  String drvShowing(String name);

  /// No description provided for @drvMapEmpty.
  ///
  /// In en, this message translates to:
  /// **'No coverage readings on this drive yet.'**
  String get drvMapEmpty;

  /// No description provided for @drvBands.
  ///
  /// In en, this message translates to:
  /// **'Squares: {strong} strong, {fair} fair, {weak} weak'**
  String drvBands(int strong, int fair, int weak);

  /// No description provided for @drvSquareSize.
  ///
  /// In en, this message translates to:
  /// **'Square size'**
  String get drvSquareSize;

  /// No description provided for @drvShowRelayed.
  ///
  /// In en, this message translates to:
  /// **'Show relayed readings'**
  String get drvShowRelayed;

  /// No description provided for @drvShowRelayedSub.
  ///
  /// In en, this message translates to:
  /// **'A relayed packet only proves the signal reached the node that passed it on.'**
  String get drvShowRelayedSub;

  /// No description provided for @drvFollow.
  ///
  /// In en, this message translates to:
  /// **'Follow me'**
  String get drvFollow;

  /// No description provided for @drvStats.
  ///
  /// In en, this message translates to:
  /// **'{distance} • {duration} • {readings} readings'**
  String drvStats(String distance, String duration, int readings);

  /// No description provided for @drvNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes heard: {nodes} • direct: {direct} • new: {fresh}'**
  String drvNodes(int nodes, int direct, int fresh);

  /// No description provided for @drvSquares.
  ///
  /// In en, this message translates to:
  /// **'300 m squares with direct coverage: {squares} • best SNR: {snr}'**
  String drvSquares(int squares, String snr);

  /// No description provided for @drvAlert.
  ///
  /// In en, this message translates to:
  /// **'New node alert'**
  String get drvAlert;

  /// No description provided for @drvAlertOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get drvAlertOff;

  /// No description provided for @drvAlertTrip.
  ///
  /// In en, this message translates to:
  /// **'First time on this drive'**
  String get drvAlertTrip;

  /// No description provided for @drvAlertEver.
  ///
  /// In en, this message translates to:
  /// **'First time on any drive'**
  String get drvAlertEver;

  /// No description provided for @drvNewNode.
  ///
  /// In en, this message translates to:
  /// **'Heard on this drive for the first time: {node}'**
  String drvNewNode(String node);

  /// No description provided for @drvNewNodeEver.
  ///
  /// In en, this message translates to:
  /// **'Never heard on a drive before: {node}'**
  String drvNewNodeEver(String node);

  /// No description provided for @drvSettingsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Radio settings not recorded'**
  String get drvSettingsUnknown;

  /// No description provided for @drvSlot.
  ///
  /// In en, this message translates to:
  /// **'slot {slot}'**
  String drvSlot(int slot);

  /// No description provided for @drvSettingsAll.
  ///
  /// In en, this message translates to:
  /// **'All settings'**
  String get drvSettingsAll;

  /// No description provided for @drvSettingsFilter.
  ///
  /// In en, this message translates to:
  /// **'Show drives recorded on'**
  String get drvSettingsFilter;

  /// No description provided for @drvDrivingView.
  ///
  /// In en, this message translates to:
  /// **'Driving view'**
  String get drvDrivingView;

  /// No description provided for @drvDrivingNone.
  ///
  /// In en, this message translates to:
  /// **'No drive is running.'**
  String get drvDrivingNone;

  /// No description provided for @drvDrivingAwake.
  ///
  /// In en, this message translates to:
  /// **'The screen stays on while this view is open.'**
  String get drvDrivingAwake;

  /// No description provided for @drvStatTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get drvStatTime;

  /// No description provided for @drvStatDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get drvStatDistance;

  /// No description provided for @drvStatReadings.
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get drvStatReadings;

  /// No description provided for @drvStatNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes heard'**
  String get drvStatNodes;

  /// No description provided for @drvStatNew.
  ///
  /// In en, this message translates to:
  /// **'New nodes'**
  String get drvStatNew;

  /// No description provided for @drvStatBestSnr.
  ///
  /// In en, this message translates to:
  /// **'Best SNR'**
  String get drvStatBestSnr;

  /// No description provided for @drvOpacity.
  ///
  /// In en, this message translates to:
  /// **'Square opacity'**
  String get drvOpacity;

  /// No description provided for @drvRecenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get drvRecenter;

  /// No description provided for @drvSpotTitle.
  ///
  /// In en, this message translates to:
  /// **'Test signal here'**
  String get drvSpotTitle;

  /// No description provided for @drvSpotSub.
  ///
  /// In en, this message translates to:
  /// **'Sends one small packet that can\'t be relayed to a node you pick and waits up to 30 s for its answer. A direct answer proves both radios reach each other from where you are. Works with or without a drive.'**
  String get drvSpotSub;

  /// No description provided for @drvSpotNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to test the signal.'**
  String get drvSpotNotConnected;

  /// No description provided for @drvSpotNone.
  ///
  /// In en, this message translates to:
  /// **'No node heard directly in the last 2 hours.'**
  String get drvSpotNone;

  /// No description provided for @drvSpotTwoWay.
  ///
  /// In en, this message translates to:
  /// **'{node} answered directly: two-way here.'**
  String drvSpotTwoWay(String node);

  /// No description provided for @drvSpotRelayed.
  ///
  /// In en, this message translates to:
  /// **'{node} answered through another node.'**
  String drvSpotRelayed(String node);

  /// No description provided for @drvSpotNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer from {node}.'**
  String drvSpotNoAnswer(String node);

  /// No description provided for @drvAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Start a drive when the radio connects'**
  String get drvAutoStart;

  /// No description provided for @drvAutoStartSub.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Needs location access. A drive already open carries on instead.'**
  String get drvAutoStartSub;

  /// No description provided for @drvSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved drives'**
  String get drvSaved;

  /// No description provided for @drvEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved drives yet.'**
  String get drvEmpty;

  /// No description provided for @drvShowOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get drvShowOnMap;

  /// No description provided for @drvRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get drvRename;

  /// No description provided for @drvSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get drvSave;

  /// No description provided for @drvDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get drvDelete;

  /// No description provided for @drvDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String drvDeleteQ(String name);

  /// No description provided for @drvDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Its readings and trail are removed from this phone. This can\'t be undone.'**
  String get drvDeleteBody;

  /// No description provided for @drvDeleted.
  ///
  /// In en, this message translates to:
  /// **'Drive deleted.'**
  String get drvDeleted;

  /// No description provided for @drvGuide.
  ///
  /// In en, this message translates to:
  /// **'How drives work'**
  String get drvGuide;

  /// No description provided for @drvGuideDirectTitle.
  ///
  /// In en, this message translates to:
  /// **'Direct and relayed'**
  String get drvGuideDirectTitle;

  /// No description provided for @drvGuideDirect.
  ///
  /// In en, this message translates to:
  /// **'A direct packet came straight from the node that sent it, so it proves your radio and that node reach each other from here. A relayed packet was passed on by another node and only proves you reach that relayer. The map counts direct readings, plus older readings saved before hop counts were kept. Packets that came over the internet are never counted.'**
  String get drvGuideDirect;

  /// No description provided for @drvGuideListenTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening only'**
  String get drvGuideListenTitle;

  /// No description provided for @drvGuideListen.
  ///
  /// In en, this message translates to:
  /// **'A drive only listens: your radio sends nothing extra, so it adds no traffic to the mesh. Nodes show up when they send something on their own.'**
  String get drvGuideListen;

  /// No description provided for @drvGuideAntennaTitle.
  ///
  /// In en, this message translates to:
  /// **'Antenna'**
  String get drvGuideAntennaTitle;

  /// No description provided for @drvGuideAntenna.
  ///
  /// In en, this message translates to:
  /// **'Put the radio as high as you can with the antenna upright, ideally outside the car or against a window. A radio on the floor or in a pocket hears much less, and the map will show it.'**
  String get drvGuideAntenna;

  /// No description provided for @drvGuidePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get drvGuidePrivacyTitle;

  /// No description provided for @drvGuidePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Drives stay on this phone. Positions are always your phone\'s, never another node\'s. Nothing is uploaded; sharing a drive file is up to you.'**
  String get drvGuidePrivacy;

  /// No description provided for @drvExport.
  ///
  /// In en, this message translates to:
  /// **'Export this drive'**
  String get drvExport;

  /// No description provided for @drvTrim.
  ///
  /// In en, this message translates to:
  /// **'Leave out the first and last 500 m'**
  String get drvTrim;

  /// No description provided for @drvTrimSub.
  ///
  /// In en, this message translates to:
  /// **'Keeps the file from showing where you started and stopped, like home or work.'**
  String get drvTrimSub;

  /// No description provided for @drvDriveFile.
  ///
  /// In en, this message translates to:
  /// **'Drive file'**
  String get drvDriveFile;

  /// No description provided for @drvExportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to export. Turn off the 500 m trim for a short drive.'**
  String get drvExportEmpty;

  /// No description provided for @drvImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get drvImport;

  /// No description provided for @drvImportedName.
  ///
  /// In en, this message translates to:
  /// **'{name} (imported)'**
  String drvImportedName(String name);

  /// No description provided for @drvImported.
  ///
  /// In en, this message translates to:
  /// **'Drive imported with {count} readings.'**
  String drvImported(int count);

  /// No description provided for @drvImportBad.
  ///
  /// In en, this message translates to:
  /// **'That file can\'t be imported: {reason}'**
  String drvImportBad(String reason);

  /// No description provided for @drvImportUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The file could not be read.'**
  String get drvImportUnreadable;

  /// No description provided for @drvCheck.
  ///
  /// In en, this message translates to:
  /// **'Two-way check (sends)'**
  String get drvCheck;

  /// No description provided for @drvCheckSub.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Every 30 s and 25 m at most, sends one small packet that can\'t be relayed to a node you pick and waits for its answer. A direct answer proves both radios reach each other here. Skips places with a direct reading in the last 7 days and pauses when the channel is busy. Never broadcasts.'**
  String get drvCheckSub;

  /// No description provided for @drvCheckNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No node heard directly on this drive yet.'**
  String get drvCheckNoCandidates;

  /// No description provided for @drvCheckTarget.
  ///
  /// In en, this message translates to:
  /// **'Node to check (heard directly)'**
  String get drvCheckTarget;

  /// No description provided for @drvCheckPickTarget.
  ///
  /// In en, this message translates to:
  /// **'Pick a node to start checking.'**
  String get drvCheckPickTarget;

  /// No description provided for @drvCheckWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for an answer…'**
  String get drvCheckWaiting;

  /// No description provided for @drvCheckBusy.
  ///
  /// In en, this message translates to:
  /// **'Paused: the channel is over {percent}% busy.'**
  String drvCheckBusy(int percent);

  /// No description provided for @drvCheckReady.
  ///
  /// In en, this message translates to:
  /// **'Checks are sent as you move.'**
  String get drvCheckReady;

  /// No description provided for @drvCheckResults.
  ///
  /// In en, this message translates to:
  /// **'Answered directly: {twoWay} • answered via another node: {relayed} • no answer: {none}'**
  String drvCheckResults(int twoWay, int relayed, int none);

  /// No description provided for @deliveryWhyNoKey.
  ///
  /// In en, this message translates to:
  /// **'Your radio doesn\'t have their key yet. Open their node, request node info, then send again.'**
  String get deliveryWhyNoKey;

  /// No description provided for @deliveryWhyTheyLackYourKey.
  ///
  /// In en, this message translates to:
  /// **'Their radio doesn\'t have your key yet. Ask them to request your node info, then send again.'**
  String get deliveryWhyTheyLackYourKey;

  /// No description provided for @deliveryWhyKeyMismatch.
  ///
  /// In en, this message translates to:
  /// **'Their radio couldn\'t decrypt it, so one of you may have a new key. Request node info on both radios.'**
  String get deliveryWhyKeyMismatch;

  /// No description provided for @deliveryWhyNoRoute.
  ///
  /// In en, this message translates to:
  /// **'Your radio has no way to reach them right now. Try again from higher ground or when they\'re active.'**
  String get deliveryWhyNoRoute;

  /// No description provided for @deliveryWhyNoReply.
  ///
  /// In en, this message translates to:
  /// **'No reply after several tries. They may be out of range or switched off. Try again later.'**
  String get deliveryWhyNoReply;

  /// No description provided for @deliveryWhyTooLong.
  ///
  /// In en, this message translates to:
  /// **'Too long for one radio packet. Shorten it and send again.'**
  String get deliveryWhyTooLong;

  /// No description provided for @deliveryWhyAirtimeLimit.
  ///
  /// In en, this message translates to:
  /// **'Your radio reached its legal airtime limit. Wait a few minutes, then send again.'**
  String get deliveryWhyAirtimeLimit;

  /// No description provided for @deliveryWhyNoChannel.
  ///
  /// In en, this message translates to:
  /// **'One of the radios doesn\'t have this channel. Check you share the same channel.'**
  String get deliveryWhyNoChannel;

  /// No description provided for @deliveryWhyRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Sent too quickly. Wait a moment, then send again.'**
  String get deliveryWhyRateLimited;

  /// No description provided for @deliveryWhyRejected.
  ///
  /// In en, this message translates to:
  /// **'Their radio refused the message.'**
  String get deliveryWhyRejected;

  /// No description provided for @deliveryWhyRadioError.
  ///
  /// In en, this message translates to:
  /// **'Your radio couldn\'t transmit it. Check the radio, then send again.'**
  String get deliveryWhyRadioError;

  /// No description provided for @deliveryWhyUnknown.
  ///
  /// In en, this message translates to:
  /// **'The radio reported error {code}.'**
  String deliveryWhyUnknown(int code);

  /// No description provided for @ndPointTo.
  ///
  /// In en, this message translates to:
  /// **'Point me to it'**
  String get ndPointTo;

  /// No description provided for @ndCheckTerrain.
  ///
  /// In en, this message translates to:
  /// **'Check terrain'**
  String get ndCheckTerrain;

  /// No description provided for @ndNoPositionTools.
  ///
  /// In en, this message translates to:
  /// **'No position shared yet, so Point me to it and Check terrain are off.'**
  String get ndNoPositionTools;

  /// No description provided for @ndPositionApprox.
  ///
  /// In en, this message translates to:
  /// **'Position shared'**
  String get ndPositionApprox;

  /// No description provided for @ndPositionApproxValue.
  ///
  /// In en, this message translates to:
  /// **'Approximate, within about {distance}'**
  String ndPositionApproxValue(String distance);

  /// No description provided for @lpApproximate.
  ///
  /// In en, this message translates to:
  /// **'{name} shares only an approximate position (within about {distance}), so this check is a rough guide.'**
  String lpApproximate(String name, String distance);

  /// No description provided for @ncTitle.
  ///
  /// In en, this message translates to:
  /// **'Point me to it'**
  String get ncTitle;

  /// No description provided for @ncPoints.
  ///
  /// In en, this message translates to:
  /// **'N,NE,E,SE,S,SW,W,NW'**
  String get ncPoints;

  /// No description provided for @ncOnTarget.
  ///
  /// In en, this message translates to:
  /// **'Straight ahead'**
  String get ncOnTarget;

  /// No description provided for @ncTurnLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn left {degrees}°'**
  String ncTurnLeft(int degrees);

  /// No description provided for @ncTurnRight.
  ///
  /// In en, this message translates to:
  /// **'Turn right {degrees}°'**
  String ncTurnRight(int degrees);

  /// No description provided for @ncBearing.
  ///
  /// In en, this message translates to:
  /// **'Bearing {degrees}° {point}'**
  String ncBearing(int degrees, String point);

  /// No description provided for @ncNoTarget.
  ///
  /// In en, this message translates to:
  /// **'{name} hasn\'t shared a position yet.'**
  String ncNoTarget(String name);

  /// No description provided for @ncNoPosition.
  ///
  /// In en, this message translates to:
  /// **'No position to point from. Use the phone\'s location, or wait for this radio to get a GPS fix.'**
  String get ncNoPosition;

  /// No description provided for @ncNoCompass.
  ///
  /// In en, this message translates to:
  /// **'This device has no compass, so north is at the top. Turn until you face the bearing shown.'**
  String get ncNoCompass;

  /// No description provided for @ncCalibrate.
  ///
  /// In en, this message translates to:
  /// **'The compass needs calibrating: move the phone in a figure of eight.'**
  String get ncCalibrate;

  /// No description provided for @ncFromPhone.
  ///
  /// In en, this message translates to:
  /// **'Measured from this phone\'s location.'**
  String get ncFromPhone;

  /// No description provided for @ncFromRadio.
  ///
  /// In en, this message translates to:
  /// **'Measured from this radio\'s position.'**
  String get ncFromRadio;

  /// No description provided for @ncUsePhone.
  ///
  /// In en, this message translates to:
  /// **'Use phone location'**
  String get ncUsePhone;

  /// No description provided for @ncPrivacy.
  ///
  /// In en, this message translates to:
  /// **'The phone\'s location and compass are used only on this phone while this page is open. Nothing is sent.'**
  String get ncPrivacy;

  /// No description provided for @ncApproximate.
  ///
  /// In en, this message translates to:
  /// **'{name} shares only an approximate position (within about {distance}). Use the arrow as a general direction.'**
  String ncApproximate(String name, String distance);

  /// No description provided for @ncRadioApproximate.
  ///
  /// In en, this message translates to:
  /// **'Your radio\'s position is only approximate (within about {distance}), so the arrow may be off. Tap Use phone location for a better one.'**
  String ncRadioApproximate(String distance);

  /// No description provided for @inboundTracesTitle.
  ///
  /// In en, this message translates to:
  /// **'Traceroutes to this radio'**
  String get inboundTracesTitle;

  /// No description provided for @inboundTracesEmpty.
  ///
  /// In en, this message translates to:
  /// **'None yet. When another node traces a route to you, it shows here with the relays it came through.'**
  String get inboundTracesEmpty;

  /// No description provided for @inboundTracesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 traceroute} other{{count} traceroutes}}'**
  String inboundTracesCount(int count);

  /// No description provided for @inboundTracesDirect.
  ///
  /// In en, this message translates to:
  /// **'direct'**
  String get inboundTracesDirect;

  /// No description provided for @regionSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up this radio'**
  String get regionSetupTitle;

  /// No description provided for @regionSetupIntro.
  ///
  /// In en, this message translates to:
  /// **'This radio has no region yet, so it can\'t transmit. Choose the region for where you are; it sets the legal frequencies and power. The radio restarts after saving.'**
  String get regionSetupIntro;

  /// No description provided for @regionSetupSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested for your phone\'s country. Check it\'s right for where you are.'**
  String get regionSetupSuggested;

  /// No description provided for @regionSetupCheckLaw.
  ///
  /// In en, this message translates to:
  /// **'Use the region where the radio is used; the wrong one can be illegal.'**
  String get regionSetupCheckLaw;

  /// No description provided for @regionSetupSave.
  ///
  /// In en, this message translates to:
  /// **'Save and restart radio'**
  String get regionSetupSave;

  /// No description provided for @regionSetupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save: {error}'**
  String regionSetupFailed(String error);

  /// No description provided for @regionSetupDone.
  ///
  /// In en, this message translates to:
  /// **'Region saved'**
  String get regionSetupDone;

  /// No description provided for @regionSetupRestart.
  ///
  /// In en, this message translates to:
  /// **'The radio is restarting and will reconnect on its own.'**
  String get regionSetupRestart;

  /// No description provided for @regionSetupFindMeshes.
  ///
  /// In en, this message translates to:
  /// **'Find meshes near you'**
  String get regionSetupFindMeshes;

  /// No description provided for @regionSetupBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'No region set'**
  String get regionSetupBannerTitle;

  /// No description provided for @regionSetupBannerBody.
  ///
  /// In en, this message translates to:
  /// **'This radio can\'t transmit until it has a region.'**
  String get regionSetupBannerBody;

  /// No description provided for @regionSetupBannerAction.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get regionSetupBannerAction;

  /// No description provided for @homePosOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Position broadcast is off'**
  String get homePosOffTitle;

  /// No description provided for @homePosOffBody.
  ///
  /// In en, this message translates to:
  /// **'Firmware 2.8 turns off position broadcasts by default. Enable them in Position settings if you want other nodes to see your location.'**
  String get homePosOffBody;

  /// No description provided for @homePosOffAction.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homePosOffAction;

  /// No description provided for @linkScanCode.
  ///
  /// In en, this message translates to:
  /// **'Scan code'**
  String get linkScanCode;

  /// No description provided for @linkNotConnect.
  ///
  /// In en, this message translates to:
  /// **'That code isn\'t a radio connect link.'**
  String get linkNotConnect;

  /// No description provided for @linkSerialUnsupported.
  ///
  /// In en, this message translates to:
  /// **'That link is for a USB cable. Plug the radio in and use USB instead.'**
  String get linkSerialUnsupported;

  /// No description provided for @linkConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to this radio?'**
  String get linkConnectTitle;

  /// No description provided for @linkDisconnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Disconnect the radio?'**
  String get linkDisconnectTitle;

  /// No description provided for @linkDisconnectBody.
  ///
  /// In en, this message translates to:
  /// **'A link asked to disconnect the current radio.'**
  String get linkDisconnectBody;

  /// No description provided for @linkTargetBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth radio {address}'**
  String linkTargetBluetooth(String address);

  /// No description provided for @linkTargetNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network radio {address}'**
  String linkTargetNetwork(String address);

  /// No description provided for @linkPinBody.
  ///
  /// In en, this message translates to:
  /// **'Its pairing PIN is {pin}. It will be copied so you can paste it when the phone asks.'**
  String linkPinBody(String pin);

  /// No description provided for @linkPinCopied.
  ///
  /// In en, this message translates to:
  /// **'PIN copied. Paste it into the pairing prompt.'**
  String get linkPinCopied;

  /// No description provided for @linkConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get linkConnect;

  /// No description provided for @linkDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get linkDisconnect;

  /// No description provided for @localNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Name on this phone'**
  String get localNameTitle;

  /// No description provided for @localNameNone.
  ///
  /// In en, this message translates to:
  /// **'Not set. Uses the node\'s own name.'**
  String get localNameNone;

  /// No description provided for @localNameOwn.
  ///
  /// In en, this message translates to:
  /// **'Its own name: {name}'**
  String localNameOwn(String name);

  /// No description provided for @localNameHint.
  ///
  /// In en, this message translates to:
  /// **'Shown instead of \"{name}\" everywhere in this app. Only on this phone; nothing is sent to the node.'**
  String localNameHint(String name);

  /// No description provided for @localNameClear.
  ///
  /// In en, this message translates to:
  /// **'Use its own name'**
  String get localNameClear;

  /// No description provided for @cpExactNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'private channels only'**
  String get cpExactNeedsKey;

  /// No description provided for @drvCovTitle.
  ///
  /// In en, this message translates to:
  /// **'Share with the coverage map'**
  String get drvCovTitle;

  /// No description provided for @drvCovSwitch.
  ///
  /// In en, this message translates to:
  /// **'Coverage sharing'**
  String get drvCovSwitch;

  /// No description provided for @drvCovSwitchOff.
  ///
  /// In en, this message translates to:
  /// **'Off. Nothing from your drives is sent.'**
  String get drvCovSwitchOff;

  /// No description provided for @drvCovSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'On. A drive is sent only when you press Upload.'**
  String get drvCovSwitchOn;

  /// No description provided for @drvCovConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on coverage sharing?'**
  String get drvCovConsentTitle;

  /// No description provided for @drvCovConsentSends.
  ///
  /// In en, this message translates to:
  /// **'Sent when you upload a drive: areas about 1 km across where your radio heard a node directly, the quarter hour it happened, the signal strength, and that node\'s number.'**
  String get drvCovConsentSends;

  /// No description provided for @drvCovConsentNever.
  ///
  /// In en, this message translates to:
  /// **'Never sent: your route, exact positions, messages, or your radio\'s identity.'**
  String get drvCovConsentNever;

  /// No description provided for @drvCovConsentEnds.
  ///
  /// In en, this message translates to:
  /// **'The first and last {count} areas of every drive are left out, so where you start and stop stays off the map.'**
  String drvCovConsentEnds(int count);

  /// No description provided for @drvCovConsentPublic.
  ///
  /// In en, this message translates to:
  /// **'The map is public. You can erase everything you uploaded at any time.'**
  String get drvCovConsentPublic;

  /// No description provided for @drvCovTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get drvCovTurnOn;

  /// No description provided for @drvCovNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get drvCovNotNow;

  /// No description provided for @drvCovReady.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 area ready to send.} other{{count} areas ready to send.}}'**
  String drvCovReady(int count);

  /// No description provided for @drvCovNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to send from this drive. It may be too short, too old, or nothing was heard directly.'**
  String get drvCovNothing;

  /// No description provided for @drvCovLeftOut.
  ///
  /// In en, this message translates to:
  /// **'Left out: {ends} readings at the start and end, {relayed} passed on by other nodes.'**
  String drvCovLeftOut(int ends, int relayed);

  /// No description provided for @drvCovUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Coverage areas can\'t be worked out on this device.'**
  String get drvCovUnavailable;

  /// No description provided for @drvCovName.
  ///
  /// In en, this message translates to:
  /// **'Mapper name (optional)'**
  String get drvCovName;

  /// No description provided for @drvCovNameHelp.
  ///
  /// In en, this message translates to:
  /// **'Shown to map members beside your uploads. Leave empty to stay unnamed.'**
  String get drvCovNameHelp;

  /// No description provided for @drvCovUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload this drive'**
  String get drvCovUpload;

  /// No description provided for @drvCovUploaded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Uploaded. The map stored 1 reading.} other{Uploaded. The map stored {count} readings.}}'**
  String drvCovUploaded(int count);

  /// No description provided for @drvCovSent.
  ///
  /// In en, this message translates to:
  /// **'Last uploaded {date}'**
  String drvCovSent(String date);

  /// No description provided for @drvCovOffline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the map. Check your internet connection and try again.'**
  String get drvCovOffline;

  /// No description provided for @drvCovRefused.
  ///
  /// In en, this message translates to:
  /// **'The map didn\'t accept the upload. Try again later.'**
  String get drvCovRefused;

  /// No description provided for @drvCovCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy map address'**
  String get drvCovCopyLink;

  /// No description provided for @drvCovLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Map address copied'**
  String get drvCovLinkCopied;

  /// No description provided for @drvCovErase.
  ///
  /// In en, this message translates to:
  /// **'Erase my uploads'**
  String get drvCovErase;

  /// No description provided for @drvCovEraseQ.
  ///
  /// In en, this message translates to:
  /// **'Erase everything you uploaded?'**
  String get drvCovEraseQ;

  /// No description provided for @drvCovEraseBody.
  ///
  /// In en, this message translates to:
  /// **'This removes every reading this phone sent to the coverage map. It can\'t be undone.'**
  String get drvCovEraseBody;

  /// No description provided for @drvCovErased.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing of yours was on the map.} =1{Erased 1 reading from the map.} other{Erased {count} readings from the map.}}'**
  String drvCovErased(int count);

  /// No description provided for @drvCovEraseFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t erase. Check your internet connection and try again.'**
  String get drvCovEraseFailed;

  /// No description provided for @drvCovSwitchOnAuto.
  ///
  /// In en, this message translates to:
  /// **'On. Every drive is sent when it ends.'**
  String get drvCovSwitchOnAuto;

  /// No description provided for @drvCovAuto.
  ///
  /// In en, this message translates to:
  /// **'Always upload when a drive ends'**
  String get drvCovAuto;

  /// No description provided for @drvCovAutoSub.
  ///
  /// In en, this message translates to:
  /// **'No question after each drive. The start and end are still left out.'**
  String get drvCovAutoSub;

  /// No description provided for @drvCovUploadAll.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Upload 1 unsent drive} other{Upload {count} unsent drives}}'**
  String drvCovUploadAll(int count);

  /// No description provided for @drvCovAllUploaded.
  ///
  /// In en, this message translates to:
  /// **'Done. Drives uploaded: {drives}. Readings stored: {count}.'**
  String drvCovAllUploaded(int drives, int count);

  /// No description provided for @drvCovAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload this drive to the coverage map?'**
  String get drvCovAskTitle;

  /// No description provided for @drvCovAskBody.
  ///
  /// In en, this message translates to:
  /// **'The start and end of the drive are left out.'**
  String get drvCovAskBody;

  /// No description provided for @drvCovAskUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get drvCovAskUpload;

  /// No description provided for @pdCoverage.
  ///
  /// In en, this message translates to:
  /// **'Coverage sharing'**
  String get pdCoverage;

  /// No description provided for @pdCoverageSub.
  ///
  /// In en, this message translates to:
  /// **'When you upload a drive, areas about 1 km across where the mesh was heard go to the NOTORYX coverage map. Your route and exact positions are never sent. Switch it on the Drive screen.'**
  String get pdCoverageSub;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
