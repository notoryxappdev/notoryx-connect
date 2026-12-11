// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get tabHome => 'Accueil';

  @override
  String get tabNodes => 'Nœuds';

  @override
  String get tabChats => 'Messages';

  @override
  String get tabMap => 'Carte';

  @override
  String get tabTools => 'Outils';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get connOffline => 'Hors ligne';

  @override
  String get connScanning => 'Recherche';

  @override
  String get connConnecting => 'Connexion';

  @override
  String get connSyncing => 'Synchronisation';

  @override
  String get connConnected => 'Connecté';

  @override
  String get connError => 'Erreur';

  @override
  String radioStatus(String status) {
    return 'Radio : $status';
  }

  @override
  String radioStatusTip(String status) {
    return 'Radio : $status. Touchez pour gérer.';
  }

  @override
  String get radioStatusHint => 'gérer la radio';

  @override
  String get toolsTitle => 'Outils';

  @override
  String get toolsSubtitle =>
      'Utilitaires pour planifier, tester et mener un déploiement.';

  @override
  String get toolsDoctor => 'Diagnostic de connexion';

  @override
  String get toolsDoctorSub =>
      'Comprendre pourquoi une radio ne se connecte pas ou décroche';

  @override
  String get tlTitle => 'Chronologie';

  @override
  String get tlToolSub =>
      'Messages, nouveaux nœuds, changements de signal et points de passage dans un seul fil';

  @override
  String get tlSubtitle =>
      'Conservée sur ce téléphone pour chaque radio. Un changement de signal est un lien direct qui varie de 6 dB ou plus.';

  @override
  String get tlSearch => 'Rechercher dans la chronologie';

  @override
  String get tlClearSearch => 'Effacer la recherche';

  @override
  String get tlKindMessages => 'Messages';

  @override
  String get tlKindNodes => 'Nouveaux nœuds';

  @override
  String get tlKindSignal => 'Changements de signal';

  @override
  String get tlKindWaypoints => 'Points de passage';

  @override
  String tlShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      one: '$count entrée',
    );
    return '$_temp0';
  }

  @override
  String get tlEmpty =>
      'Rien pour l\'instant. Connectez une radio et la chronologie se remplira au fil de ce qui est entendu sur le maillage.';

  @override
  String get tlNoMatch => 'Rien ne correspond à ces filtres.';

  @override
  String get tlYouSent => 'Vous avez envoyé un message';

  @override
  String tlMessageFrom(String name) {
    return 'Message de $name';
  }

  @override
  String tlNodeJoined(String name) {
    return 'Nouveau nœud : $name';
  }

  @override
  String tlSignalUp(String name, String from, String to) {
    return 'Signal en hausse : $name, $from → $to dB';
  }

  @override
  String tlSignalDown(String name, String from, String to) {
    return 'Signal en baisse : $name, $from → $to dB';
  }

  @override
  String tlWaypoint(String name) {
    return 'Point de passage : $name';
  }

  @override
  String get toolsBeforeYouGo => 'Avant de partir';

  @override
  String get toolsChecklist => 'Liste de contrôle de déploiement';

  @override
  String get toolsBattery => 'Autonomie de la batterie';

  @override
  String get toolsBatterySub =>
      'Estimer les heures à partir de la capacité et de la consommation moyenne';

  @override
  String get toolsCalculate => 'Calculer';

  @override
  String get toolsMeshTools => 'Outils du maillage';

  @override
  String get toolsHealth => 'Santé du maillage et temps d\'antenne';

  @override
  String get toolsHealthSub =>
      'À quel point le canal est occupé et combien votre radio émet';

  @override
  String get toolsLink => 'Planificateur de liaison';

  @override
  String get toolsLinkSub =>
      'Vérifier la ligne de vue entre deux nœuds selon le relief';

  @override
  String get toolsRange => 'Test de portée';

  @override
  String get toolsRangeSub =>
      'Enregistrer les paquets d\'un émetteur de test de portée avec le signal et la distance';

  @override
  String get toolsTraceroute => 'Traceroute';

  @override
  String get toolsStore => 'Stockage et retransmission';

  @override
  String get toolsStoreSub =>
      'Récupérer auprès d\'un routeur les messages manqués';

  @override
  String get toolsBeacons => 'Balises du maillage';

  @override
  String get toolsRecords => 'Registres';

  @override
  String get toolsIncident => 'Journal d\'incidents, modèles et couverture';

  @override
  String get toolsIncidentSub => 'Registres de terrain enregistrés et exports';

  @override
  String get toolsSignal => 'Signal';

  @override
  String get toolsTelemetry => 'Télémétrie en direct';

  @override
  String get toolsNothingYet =>
      'Rien reçu pour l\'instant. Les mesures apparaissent quand les nœuds les envoient.';

  @override
  String get toolsGuide => 'Guide du signal Bluetooth';

  @override
  String get toolsGuideSub => 'Ce que signifient les valeurs de signal (RSSI)';

  @override
  String get toolsScan => 'Rechercher des radios';

  @override
  String get toolsCheck0 => 'Radio chargée';

  @override
  String get toolsCheck1 => 'Antenne branchée';

  @override
  String get toolsCheck2 => 'Région configurée';

  @override
  String get toolsCheck3 => 'Canal principal vérifié';

  @override
  String get toolsCheck4 => 'GPS / règles de position vérifiés';

  @override
  String toolsReady(int done, int total) {
    return '$done sur $total prêts';
  }

  @override
  String get toolsBatteryField => 'Batterie (mAh)';

  @override
  String get toolsDrawField => 'Consommation moyenne (mA)';

  @override
  String toolsAboutHours(String hours) {
    return 'Environ $hours heures';
  }

  @override
  String get toolsTraceReady =>
      'Afficher le chemin des relais vers un nœud et retour';

  @override
  String get toolsTraceOff => 'Connectez une radio pour tracer des routes';

  @override
  String get tcOpen => 'Carte du tracé';

  @override
  String get tcTitle => 'Carte du tracé';

  @override
  String tcFrom(String name) {
    return 'De $name';
  }

  @override
  String tcTo(String name) {
    return 'Vers $name';
  }

  @override
  String tcSentAt(String time) {
    return 'Envoyée le $time';
  }

  @override
  String tcRoundTrip(String seconds) {
    return 'Aller-retour $seconds s';
  }

  @override
  String tcRelays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relais',
      one: '$count relais',
      zero: 'Direct, sans relais',
    );
    return '$_temp0';
  }

  @override
  String tcDistance(String distance) {
    return 'Environ $distance sur le tracé';
  }

  @override
  String tcWeakest(String snr) {
    return 'Lien le plus faible $snr';
  }

  @override
  String get tcThere => 'Aller';

  @override
  String get tcBack => 'Retour';

  @override
  String get tcBackUnknown => 'Non indiqué par ce micrologiciel';

  @override
  String get tcStart => 'Départ';

  @override
  String get tcSnrUnknown => 'SNR inconnu';

  @override
  String get tcNoMap =>
      'Pas assez de positions pour dessiner l\'itinéraire. Au moins deux nœuds doivent avoir une position connue.';

  @override
  String tcMapLabel(String sender, String stops) {
    return 'Croquis de l\'aller-retour depuis $sender via $stops';
  }

  @override
  String tcUnplaced(String names) {
    return 'Pas de position pour $names, la ligne passe donc tout droit.';
  }

  @override
  String get tcShareImage => 'Partager l\'image';

  @override
  String get tcShareText => 'Partager le texte';

  @override
  String get tcShareFailed => 'Impossible d\'ouvrir le menu de partage.';

  @override
  String get toolsBeaconsSub =>
      'Entendre les invitations du maillage à proximité et envoyer la vôtre';

  @override
  String toolsBeaconsHeard(int count) {
    return '$count entendues • envoyer la vôtre';
  }

  @override
  String toolsReporting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds envoient des mesures d\'appareil',
      one: '$count nœud envoie des mesures d\'appareil',
    );
    return '$_temp0';
  }

  @override
  String get toolsTelemetryOff =>
      'Connectez une radio pour recevoir la télémétrie';

  @override
  String toolsBatteryPct(int pct) {
    return 'Batterie $pct %';
  }

  @override
  String toolsChannelBusy(String pct) {
    return 'Canal occupé $pct %';
  }

  @override
  String toolsTransmitting(String pct) {
    return 'Émission $pct %';
  }

  @override
  String get toolsSigExcellent => 'Excellent, très proche';

  @override
  String get toolsSigStrong => 'Fort';

  @override
  String get toolsSigUsable => 'Utilisable';

  @override
  String get toolsSigWeak => 'Faible';

  @override
  String get toolsSigVeryWeak => 'Très faible, peut décrocher';

  @override
  String get toolsScanning => 'Recherche…';

  @override
  String toolsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appareils Bluetooth trouvés',
      one: '$count appareil Bluetooth trouvé',
    );
    return '$_temp0';
  }

  @override
  String get deliveryReceived => 'Reçu';

  @override
  String get deliveryQueued => 'En attente';

  @override
  String get deliverySent => 'Envoyé';

  @override
  String get deliveryHeardByMesh => 'Entendu par le maillage';

  @override
  String get deliveryWhyNoRelay =>
      'Aucune autre radio ne l\'a répété. Personne n\'est peut-être à portée : montez plus haut ou rapprochez-vous d\'un relais, puis renvoyez.';

  @override
  String get deliveryAskingForKey =>
      'Clé demandée. Nouvel envoi dans un instant.';

  @override
  String get deliveryWhyDisconnected =>
      'Non confirmé : la radio s\'est déconnectée avant l\'accusé de réception. Le message est peut-être quand même arrivé.';

  @override
  String get whyTitle => 'Pourquoi n\'est-il pas arrivé ?';

  @override
  String get whyTryThis => 'Essayez ceci';

  @override
  String get whyNeverHeard => 'Votre radio ne l\'a jamais entendu.';

  @override
  String get whyDirect => 'Entendu directement, sans relais.';

  @override
  String get whyKeyKnown => 'Votre radio a sa clé.';

  @override
  String get whyKeyUnknown => 'Votre radio n\'a pas encore sa clé.';

  @override
  String get whyTipKey =>
      'Attendez que sa radio réapparaisse dans Nœuds pour que votre radio apprenne sa clé, puis renvoyez.';

  @override
  String get whyTipTheirKey =>
      'Sa radio ne connaît pas encore la vôtre. Envoyez un message sur le canal pour que votre radio soit entendue, puis réessayez.';

  @override
  String get whyTipAway =>
      'Il n\'a pas été entendu récemment. Sa radio est peut-être éteinte ou hors de portée ; réessayez plus tard.';

  @override
  String get whyTipFar =>
      'Il est à plusieurs relais. Montez plus haut ou rapprochez-vous d\'un relais.';

  @override
  String get whyTipWeak =>
      'Son signal est faible. Montez plus haut, sortez ou mettez l\'antenne bien verticale.';

  @override
  String get whyTipWait =>
      'Votre radio a atteint sa limite d\'émission. Attendez quelques minutes, puis renvoyez.';

  @override
  String get whyTipDisconnected =>
      'Reconnectez la radio. Si un accusé arrive, le message passe tout seul à Remis.';

  @override
  String get whyTipRetry =>
      'Renvoyez-le. Les messages entrent parfois en collision avec d\'autres.';

  @override
  String whyLastHeard(String ago) {
    return 'Entendu pour la dernière fois $ago.';
  }

  @override
  String whyHops(int hops) {
    return 'À $hops relais.';
  }

  @override
  String whySnr(String snr) {
    return 'Rapport signal/bruit $snr dB.';
  }

  @override
  String get deliveryDelivered => 'Remis';

  @override
  String get deliveryFailed => 'Non remis';

  @override
  String get hopsDirect => 'Direct';

  @override
  String hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '$count saut',
    );
    return '$_temp0';
  }

  @override
  String get chatsNoMention =>
      'Aucun nœud entendu à mentionner pour l\'instant.';

  @override
  String get chatsMentionNode => 'Mentionner un nœud';

  @override
  String get chatsViaMqttFull =>
      'Arrivé par MQTT (internet), pas par les ondes';

  @override
  String get chatsPathUnknown =>
      'Chemin non indiqué par le firmware de l\'expéditeur';

  @override
  String get chatsHeardDirect => 'Entendu directement, sans relais';

  @override
  String chatsLastThrough(String name) {
    return ', en dernier par $name';
  }

  @override
  String chatsLastThroughEnding(String hex) {
    return ', en dernier par un nœud se terminant par $hex';
  }

  @override
  String chatsCameThrough(int hops, String via) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Passé par $hops relais$via',
      one: 'Passé par $hops relais$via',
    );
    return '$_temp0';
  }

  @override
  String get chatsReply => 'Répondre';

  @override
  String chatsReplyTo(String name) {
    return 'Répondre à $name';
  }

  @override
  String get chatsCancelReply => 'Annuler la réponse';

  @override
  String get chatsReact => 'Réagir';

  @override
  String chatsReactEmoji(String emoji) {
    return 'Réagir $emoji';
  }

  @override
  String get chatsNoSignal => 'Pas de mesure du signal';

  @override
  String get chatsUnpin => 'Désépingler';

  @override
  String get chatsPin => 'Épingler';

  @override
  String get chatsCopyText => 'Copier le texte';

  @override
  String get chatsCopied => 'Message copié';

  @override
  String chatsReactionFailed(String error) {
    return 'Réaction non envoyée : $error';
  }

  @override
  String chatsSendFailed(String error) {
    return 'Message non envoyé : $error';
  }

  @override
  String get chatsYou => 'Vous';

  @override
  String get chatsYouLower => 'vous';

  @override
  String chatsChannelN(int n) {
    return 'Canal $n';
  }

  @override
  String get chatsReactHint => 'réagir à ce message';

  @override
  String get chatsViaMqtt => 'via MQTT';

  @override
  String get chatsPinned => 'Épinglé';

  @override
  String get chatsMentionsYou => 'Vous mentionne';

  @override
  String chatsReactions(String list) {
    return 'Réactions : $list';
  }

  @override
  String chatsReactionFrom(String emoji, String name) {
    return '$emoji de $name';
  }

  @override
  String get chatsConnectedSub =>
      'Connecté. Les messages partent tout de suite.';

  @override
  String get chatsOfflineSub =>
      'Hors ligne. Les messages attendent dans une file et partent quand votre radio se connecte.';

  @override
  String get chatsStorageProblem => 'Problème de stockage des messages';

  @override
  String get chatsFilterShowing =>
      'Affichage des messages qui correspondent à vos filtres de mots';

  @override
  String chatsFilterHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages masqués par vos filtres de mots',
      one: '$count message masqué par vos filtres de mots',
    );
    return '$_temp0';
  }

  @override
  String get chatsHide => 'Masquer';

  @override
  String get chatsShow => 'Afficher';

  @override
  String get chatsStatLink => 'Liaison';

  @override
  String get chatsOnline => 'En ligne';

  @override
  String get chatsStatMessages => 'Messages';

  @override
  String get chatsStatQueued => 'En attente';

  @override
  String get chatsNewMessage => 'Nouveau message';

  @override
  String get chatsKeyChanged => 'Clé de sécurité modifiée';

  @override
  String chatsKeyChangedBody(String name) {
    return '$name affiche maintenant une autre clé. Vérifiez auprès de son propriétaire avant d\'envoyer quoi que ce soit de privé. Ouvrez le nœud pour examiner ou approuver la nouvelle clé.';
  }

  @override
  String get chatsTo => 'À';

  @override
  String get chatsEveryone => 'Tout le monde sur le canal';

  @override
  String chatsDirect(String name) {
    return 'Direct • $name';
  }

  @override
  String get chatsChannelLabel => 'Canal';

  @override
  String get chatsChannelBroadcast => 'Canal 0 • Diffusion';

  @override
  String chatsChannelOffline(int n) {
    return 'Canal $n • Hors ligne';
  }

  @override
  String chatsChannelNamed(int n, String name) {
    return 'Canal $n • $name';
  }

  @override
  String get chatsDefault => 'Par défaut';

  @override
  String chatsMessageChannel(int n) {
    return 'Écrire sur le canal $n';
  }

  @override
  String chatsMessageNode(String name) {
    return 'Écrire à $name';
  }

  @override
  String get chatsSend => 'Envoyer';

  @override
  String chatsAirtime(int used, int max, String seconds) {
    return '$used/$max · ≈$seconds s d\'émission';
  }

  @override
  String get chatsQuickReplies => 'Réponses rapides';

  @override
  String get chatsMessages => 'Messages';

  @override
  String get chatsHoldHint => 'Maintenez un message pour plus d\'options';

  @override
  String get chatsSearch => 'Rechercher dans l\'historique';

  @override
  String get chatsClearSearch => 'Effacer la recherche';

  @override
  String get chatsNoMatches => 'Aucun résultat';

  @override
  String get chatsNoMatchesBody =>
      'Aucun message ne correspond à votre recherche.';

  @override
  String get chatsEmpty => 'Aucun message du maillage pour l\'instant';

  @override
  String get chatsEmptyBody =>
      'Les messages de canal et directs apparaissent ici dès que votre radio les entend.';

  @override
  String get chatsNewAbove => 'Nouveaux messages au-dessus';

  @override
  String get chatsAutoReplies => 'Réponses automatiques';

  @override
  String get chatsBot => 'Mode bot';

  @override
  String get chatsBotOn =>
      'Activé. Répond aux messages directs ainsi qu\'à !help et !status, en respectant les heures calmes et les limites de temps d\'antenne.';

  @override
  String get chatsBotOff =>
      'Désactivé. Aucune réponse automatique n\'est envoyée.';

  @override
  String get chatsBotReply => 'Message de réponse du bot';

  @override
  String get chatsBotReplyField =>
      'Message à envoyer quand le mode bot est activé';

  @override
  String chatsBotReplyHint(String hops, String hopsEmoji, String snr) {
    return 'Vous pouvez utiliser $hops pour le nombre de sauts du message, $hopsEmoji pour la même chose en emoji et $snr pour son signal en dB.';
  }

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonConnect => 'Connecter';

  @override
  String get commonDisconnect => 'Déconnecter';

  @override
  String get agoNow => 'à l\'instant';

  @override
  String agoMin(int n) {
    return 'il y a $n min';
  }

  @override
  String agoHours(int n) {
    return 'il y a $n h';
  }

  @override
  String agoDays(int n) {
    return 'il y a $n j';
  }

  @override
  String get rssiStrong => 'Signal Bluetooth fort';

  @override
  String get rssiUsable => 'Signal Bluetooth utilisable';

  @override
  String get rssiWeak => 'Signal Bluetooth faible';

  @override
  String get rssiVeryWeak => 'Signal Bluetooth très faible';

  @override
  String get heardAny => 'N\'importe quand';

  @override
  String get heardHour => '1 heure';

  @override
  String get heardDay => '24 heures';

  @override
  String get heardWeek => '7 jours';

  @override
  String nodesConnectFailed(String error) {
    return 'Connexion impossible : $error';
  }

  @override
  String nodesUsbFailed(String error) {
    return 'Connexion USB impossible : $error';
  }

  @override
  String nodesNotesFor(String name) {
    return 'Notes pour $name';
  }

  @override
  String get nodesNotesHint => 'Emplacement, antenne, observations…';

  @override
  String nodesConnectedTo(String name) {
    return 'Connecté à $name.';
  }

  @override
  String get nodesYourRadio => 'votre radio';

  @override
  String get nodesFindRadio =>
      'Trouvez votre radio à proximité et connectez-vous en Bluetooth.';

  @override
  String get nodesRadiosFound => 'Radios trouvées';

  @override
  String get nodesMeshNodes => 'Nœuds du maillage';

  @override
  String get nodesStatus => 'État';

  @override
  String get nodesConnProblem => 'Problème de connexion';

  @override
  String get nodesDiagnose => 'Diagnostiquer';

  @override
  String get nodesNearby => 'Radios à proximité';

  @override
  String get nodesLooking => 'Recherche de radios…';

  @override
  String get nodesStopScan => 'Arrêter la recherche';

  @override
  String get nodesRadio => 'Radio';

  @override
  String get nodesOverUsb => 'Par USB';

  @override
  String get nodesOverWifi => 'Par Wi-Fi';

  @override
  String get nodesOverBluetooth => 'Par Bluetooth';

  @override
  String get nodesConnectWifi => 'Se connecter par Wi-Fi';

  @override
  String get nodesConnectUsb => 'Se connecter par USB';

  @override
  String get nodesNoRadios => 'Aucune radio trouvée pour l\'instant';

  @override
  String get nodesNoRadiosBody =>
      'Allumez votre radio, gardez-la près de vous, puis touchez Rechercher des radios.';

  @override
  String get nodesTryDemo => 'Pas de radio ? Essayez la démo';

  @override
  String get nodesMeshtasticRadio => 'Radio Meshtastic';

  @override
  String get nodesBluetoothDevice => 'Appareil Bluetooth';

  @override
  String nodesCount(int count) {
    return 'Nœuds du maillage ($count)';
  }

  @override
  String nodesCountOf(int shown, int total) {
    return 'Nœuds du maillage ($shown sur $total)';
  }

  @override
  String nodesNoneHeard(String window) {
    return 'Aucun nœud entendu sur $window';
  }

  @override
  String get nodesPickLonger =>
      'Choisissez une durée plus longue pour voir les nœuds plus anciens.';

  @override
  String get nodesShowAll => 'Afficher tous les nœuds';

  @override
  String get nodesHealth => 'Santé du maillage';

  @override
  String get nodesDetails => 'Détails';

  @override
  String get nodesKnown => 'Nœuds connus';

  @override
  String get nodesWaiting => 'En attente d\'envoi';

  @override
  String get nodesSignalQuality => 'Qualité du signal';

  @override
  String nodesSignalSummary(int count, String snr) {
    return '$count messages entendus • dernier rapport signal/bruit $snr';
  }

  @override
  String get nodesNotMeasured => 'pas encore mesuré';

  @override
  String nodesSignalHistory(int count) {
    return 'Historique du signal des $count derniers messages';
  }

  @override
  String get nodesSignalStarts =>
      'L\'historique du signal commence quand un autre nœud envoie un message.';

  @override
  String get nodesMeasuredFrom =>
      'Mesuré uniquement à partir des messages texte reçus.';

  @override
  String get nodesEncounters => 'Rencontres enregistrées';

  @override
  String nodesSeen(int count, String when) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vu $count fois • dernière fois $when',
      one: 'Vu $count fois • dernière fois $when',
    );
    return '$_temp0';
  }

  @override
  String get nodesTapNotes => 'Touchez pour ajouter des notes';

  @override
  String get nodesRemoveFav => 'Retirer des favoris';

  @override
  String get nodesAddFav => 'Ajouter aux favoris';

  @override
  String get nodesMore => 'Plus';

  @override
  String get nodesFieldTools => 'Outils de terrain';

  @override
  String get nodesFieldToolsSub =>
      'Référence du signal, listes de contrôle, sauvegardes et plus';

  @override
  String get nodesReadyBanner =>
      'Votre radio est connectée. Les nœuds se mettent à jour en direct quand ils sont entendus.';

  @override
  String get nodesHelpBanner =>
      'Touchez Rechercher des radios, puis Connecter. L\'application vérifie qu\'il s\'agit d\'une radio Meshtastic et télécharge sa liste de nœuds avant qu\'elle soit prête.';

  @override
  String get nodesHeardWithin => 'Afficher les nœuds entendus dans';

  @override
  String get nodesWifiHelp =>
      'Pour les radios avec le Wi-Fi ou l\'Ethernet activé. Votre téléphone doit être sur le même réseau.';

  @override
  String get nodesAddress => 'Adresse de la radio';

  @override
  String get nodesAddressHint => 'p. ex. 192.168.1.42 ou meshtastic.local';

  @override
  String get nodesPort => 'Port';

  @override
  String get nodesLinkTcp => 'TCP';

  @override
  String get nodesLinkWebSocket => 'WebSocket';

  @override
  String get nodesWebSocketHelp =>
      'Firmware 2.8.3 ou plus récent sur les radios ESP32 et les nœuds Linux. Généralement le port 80.';

  @override
  String get nodesPortHelp => 'Meshtastic utilise le 4403';

  @override
  String get nodesUsbHelp =>
      'Branchez la radio au téléphone avec un câble USB de données (un adaptateur OTG peut être nécessaire). Android demande l\'autorisation la première fois.';

  @override
  String nodesUsbListFailed(String error) {
    return 'Impossible de lister les appareils USB : $error';
  }

  @override
  String get nodesNoUsb => 'Aucun appareil USB trouvé';

  @override
  String get nodesNoUsbBody =>
      'Vérifiez que le câble transporte des données, pas seulement du courant, puis actualisez.';

  @override
  String nodesLikelyRadio(String chip) {
    return 'Probablement une radio • $chip';
  }

  @override
  String get nodesOtherUsb => 'Autre appareil USB';

  @override
  String get nodesRefresh => 'Actualiser';

  @override
  String get setRadioSec => 'Radio';

  @override
  String get setRadioConfig => 'Configuration de la radio';

  @override
  String get setIdentity => 'Identité du nœud';

  @override
  String get setChange => 'Modifier les réglages de la radio';

  @override
  String get setChangeSub =>
      'Propriétaire, LoRa, canaux, rôle de l\'appareil et position';

  @override
  String get setDeviceLora => 'Appareil et LoRa';

  @override
  String get setChannels => 'Canaux';

  @override
  String get setModules => 'Modules';

  @override
  String get setShareLoc =>
      'Partager la position du téléphone avec le maillage';

  @override
  String get setPrecision => 'Précision de la position';

  @override
  String get setPrecisionSub => 'Arrondie sur ce téléphone avant l\'envoi';

  @override
  String get setLowPower => 'Mode terrain basse consommation';

  @override
  String get setApp => 'Application';

  @override
  String get setWidget =>
      'Afficher les messages dans le widget de l\'écran d\'accueil';

  @override
  String get setYourData => 'Vos données';

  @override
  String get setRadioBackup => 'Sauvegarde chiffrée de la radio';

  @override
  String get setRadioBackupSub =>
      'Enregistrer ou restaurer les réglages et les clés de canal, protégés par un mot de passe';

  @override
  String get setPhoneBackup => 'Sauvegarde des données du téléphone';

  @override
  String get setPhoneBackupSub =>
      'Discussions, nœuds, points de passage, registres et réglages, pour passer à un nouveau téléphone';

  @override
  String get setPrivacy => 'Confidentialité et données';

  @override
  String get setPrivacySub =>
      'Ce qui est stocké et envoyé ; supprimer l\'historique des discussions ou toutes les données du téléphone';

  @override
  String get setDemo => 'Mode démo';

  @override
  String get setAbout => 'À propos';

  @override
  String get setLicenses => 'Licences tierces';

  @override
  String get supportReportTitle => 'Rapport d’assistance';

  @override
  String get supportReportSettingsSub =>
      'Un rapport texte à envoyer pour demander de l’aide';

  @override
  String get supportReportIntro =>
      'Ce rapport aide à comprendre ce qui n’a pas marché. Il contient les versions de l’app et de la radio, vos réglages activé/désactivé, les erreurs récentes de l’app et le journal de connexion. L’app ne l’envoie jamais : vous choisissez où il va.';

  @override
  String get supportReportLeftOut =>
      'Exclus : clés, messages, positions, noms et ID de nœuds, adresses e-mail et le nom de votre radio.';

  @override
  String get supportReportCopy => 'Copier';

  @override
  String get supportReportCopied => 'Rapport d’assistance copié.';

  @override
  String get supportReportShare => 'Partager';

  @override
  String get supportReportPreview => 'Ce qui sera partagé';

  @override
  String get setReadAloud => 'Lire les messages à voix haute';

  @override
  String get setReadSub =>
      'Utilise la synthèse vocale du téléphone, même écran éteint';

  @override
  String get setMqttTitle => 'Faire passer MQTT par ce téléphone';

  @override
  String get setBackground => 'Connexion en arrière-plan';

  @override
  String get setOpenSettings => 'Ouvrir les réglages';

  @override
  String get setOfflineTiles => 'Tuiles de carte hors ligne';

  @override
  String get setClear => 'Effacer';

  @override
  String get setAlerts => 'Alertes de terrain';

  @override
  String get setAlertsSub =>
      'Notifications du téléphone uniquement ; rien n\'est envoyé sur le maillage';

  @override
  String get setLowBattery => 'Batterie faible';

  @override
  String get setThreshold => 'Seuil de batterie';

  @override
  String get setNewNode => 'Nouveau nœud';

  @override
  String get setNewNodeSub =>
      'Votre radio entend un nœud pour la première fois';

  @override
  String get setFavQuiet => 'Un favori devient silencieux';

  @override
  String get setMeshQuiet => 'Le maillage devient silencieux';

  @override
  String get setMeshQuietSub =>
      'La moitié ou plus des nœuds que vous entendiez ne sont plus entendus';

  @override
  String get setQuietAfter => 'Silencieux après';

  @override
  String get setRadioData => 'Données de la radio';

  @override
  String get setRadioDataSub =>
      'Radio perdue ou remplacée ? Transférez ses messages, nœuds et historique vers la nouvelle';

  @override
  String get setMoveToConnected => 'Transférer vers la radio connectée';

  @override
  String get setDataUnreadable =>
      'Les données de la radio n\'ont pas pu être lues.';

  @override
  String get setNoData =>
      'Aucune donnée de radio sur ce téléphone pour l\'instant.';

  @override
  String get setFilters => 'Filtres';

  @override
  String get setFilterHelp =>
      'Les messages entrants contenant ces mots sont masqués, pas supprimés.';

  @override
  String get setShowFiltered => 'Afficher les messages filtrés';

  @override
  String get setIgnored => 'Ignorés';

  @override
  String get setUnignore => 'Ne plus ignorer';

  @override
  String get setMuted => 'En sourdine';

  @override
  String get setUnmute => 'Réactiver le son';

  @override
  String get setOffLoc =>
      'Désactivé. La position de votre téléphone n\'est jamais envoyée.';

  @override
  String get setOnNoRadio => 'Activé. Démarre quand une radio est connectée.';

  @override
  String get setOnNoFix => 'Activé. En attente d\'une position GPS.';

  @override
  String setOnSent(String time) {
    return 'Activé. Dernier envoi à $time.';
  }

  @override
  String get setSubtitle =>
      'Votre radio, le comportement de l\'application et vos données.';

  @override
  String get setCanChange => 'Connecté • les réglages peuvent être modifiés';

  @override
  String setReadOnly(String version, String minimum, String url) {
    return 'Lecture seule : le firmware $version est plus ancien que $minimum. Mettez-le à jour sur $url.';
  }

  @override
  String get setConnectToView =>
      'Connectez une radio pour voir et modifier ses réglages';

  @override
  String get setWaitingNode =>
      'En attente des informations de nœud de cette radio';

  @override
  String get setNoLong => 'Pas de nom long';

  @override
  String get setNoShort => 'Pas de nom court';

  @override
  String get setNoId => 'ID non indiqué';

  @override
  String setConfigWait(int count) {
    return 'Pas encore reçu ($count messages de configuration)';
  }

  @override
  String setChannelWait(int count) {
    return 'Pas encore reçu ($count messages de canal)';
  }

  @override
  String setModulesSub(int count) {
    return '$count messages de module reçus. Modifiez-les dans les réglages de la radio.';
  }

  @override
  String setShareLocSub(String status) {
    return '$status\nUtilisé quand la radio n\'a pas son propre GPS. Mise à jour toutes les 5 min, ou plus tôt quand vous bougez.';
  }

  @override
  String get setPrecise => 'Précise';

  @override
  String setAbout2(String distance) {
    return 'Environ $distance';
  }

  @override
  String get setLowPowerSub =>
      'La position partagée utilise un GPS équilibré et se met à jour toutes les 15 min, ou après 200 m de déplacement. La liaison radio et l\'enregistrement de couverture ne changent pas.';

  @override
  String get setWidgetSub =>
      'Désactivé : le widget n\'affiche que le nombre de messages non lus. Activé : il affiche aussi l\'expéditeur et le texte, visibles par quiconque tient le téléphone.';

  @override
  String get setWidgetTrack => 'Suivre un nœud';

  @override
  String get setWidgetTrackSub =>
      'Afficher l\'état d\'un nœud en un coup d\'œil sur le widget.';

  @override
  String get setWidgetTrackNone => 'Aucun nœud sélectionné';

  @override
  String get setWidgetTrackTitle => 'Suivre un nœud sur le widget';

  @override
  String get setWidgetTrackClear => 'Pas de suivi';

  @override
  String get setDemoSub =>
      'Découvrez l\'application avec une radio et un maillage fictifs. Rien n\'est envoyé, et vos propres messages et réglages ne sont pas touchés.';

  @override
  String get setDevBuild =>
      'Version de développement • Compagnon de maillage indépendant';

  @override
  String get setConnection => 'Connexion';

  @override
  String get setConnectionSub =>
      'Bluetooth LE • Mode sécurité activé : aucun appareil non vérifié n\'est traité comme un nœud du maillage';

  @override
  String get setTrademark => 'Marques et compatibilité';

  @override
  String get setDevWarning =>
      'Ne comptez pas sur cette version de développement comme seul moyen d\'appeler à l\'aide.';

  @override
  String get setChannelsKept => 'Messages de canal conservés';

  @override
  String setChannelsDeleted(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Messages de canal supprimés après $days jours',
      one: 'Messages de canal supprimés après $days jour',
    );
    return '$_temp0';
  }

  @override
  String setNewestPer(String count) {
    return 'les $count plus récents par conversation';
  }

  @override
  String get setReadOn => 'lecture à voix haute activée';

  @override
  String get setDeleteOld => 'Supprimer les anciens messages de canal';

  @override
  String get setDirectKept => 'Les messages directs sont toujours conservés';

  @override
  String get setNever => 'Jamais';

  @override
  String setAfterDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Après $days jours',
      one: 'Après $days jour',
    );
    return '$_temp0';
  }

  @override
  String get setHistory => 'Historique des messages';

  @override
  String get setHistoryHelp =>
      'Par canal ou conversation directe. Une limite plus basse supprime les messages plus anciens.';

  @override
  String setKeepNewest(String count) {
    return 'Garder les $count plus récents';
  }

  @override
  String get setMqttOff =>
      'Désactivé. Utilise les données de votre téléphone une fois activé.';

  @override
  String get setMqttWait => 'Activé. Attend votre radio.';

  @override
  String get setMqttNoConfig =>
      'Votre radio n\'est pas configurée pour cela. Activez MQTT et « Proxy to client » dans ses réglages.';

  @override
  String setMqttConnected(String host, int up, int down, String kb) {
    return 'Connecté à $host. $up envoyés, $down reçus, environ $kb Ko de données.';
  }

  @override
  String setMqttConnecting(String host) {
    return 'Connexion à $host…';
  }

  @override
  String get setMqttFailed => 'Connexion impossible.';

  @override
  String get setMqttStarting => 'Démarrage…';

  @override
  String get setBgOptimized =>
      'L\'optimisation de la batterie peut mettre NOTORYX Connect en pause lorsqu\'il n\'est pas à l\'écran et couper la liaison radio. Réglez son utilisation de la batterie sur Sans restriction pour rester connecté.';

  @override
  String get setBgAllowed =>
      'Autorisé à fonctionner en arrière-plan. Une notification s\'affiche tant qu\'une radio est connectée.';

  @override
  String get setSizeUnknown => 'Taille inconnue';

  @override
  String setMbSaved(String mb) {
    return '$mb Mo enregistrés';
  }

  @override
  String get setTilesHelp =>
      'Les zones de carte consultées en ligne restent disponibles hors ligne pendant un an (jusqu\'à 500 Mo).';

  @override
  String get setAlertSaveFailed =>
      'Les réglages d\'alerte s\'appliquent maintenant, mais n\'ont pas pu être enregistrés.';

  @override
  String setLowBatterySub(int pct) {
    return 'Votre radio ou un favori indique $pct % ou moins';
  }

  @override
  String setFavQuietSub(String time) {
    return 'Un favori n\'est pas entendu pendant $time alors que vous êtes connecté';
  }

  @override
  String get setTheConnected => 'la radio connectée';

  @override
  String setMoveTitle(String label) {
    return 'Transférer $label ?';
  }

  @override
  String setMoveBody(String to, String id) {
    return 'Ses messages, sa file hors ligne, son historique NodeVault, ses traces et son historique de télémétrie passent à $to. Ce que $to possède déjà est conservé, donc rien n\'est écrasé. $id n\'a ensuite plus d\'entrée propre.\n\nPar précaution, faites d\'abord une sauvegarde des données du téléphone.';
  }

  @override
  String get setMove => 'Transférer';

  @override
  String setMoved(String label, String to) {
    return '$label transféré vers $to.';
  }

  @override
  String setDataCounts(int messages, int nodes, int trails) {
    return '$messages messages • $nodes nœuds • $trails traces';
  }

  @override
  String get setConnectNew =>
      'Connectez la nouvelle radio pour y transférer les données d\'une ancienne radio.';

  @override
  String setFilterCounts(int ignored, int muted, int words) {
    return '$ignored ignorés • $muted en sourdine • $words mots filtrés';
  }

  @override
  String get setFilteredWords => 'Mots filtrés';

  @override
  String get setWordField => 'Mot ou expression';

  @override
  String get setAddWord => 'Ajouter un mot filtré';

  @override
  String setRemoveWord(String word) {
    return 'Retirer $word';
  }

  @override
  String get setIgnoredMuted => 'Nœuds ignorés et en sourdine';

  @override
  String get setNoneIgnored =>
      'Aucun. Ouvrez un nœud pour l\'ignorer ou le mettre en sourdine.';

  @override
  String get chatsForward => 'Transférer';

  @override
  String get chatsForwardTo => 'Transférer à';

  @override
  String get chatsForwardReview => 'Vérifiez le message, puis touchez Envoyer.';

  @override
  String chatsChannelNumbered(int index, String name) {
    return 'Canal $index : $name';
  }

  @override
  String get chatsSchedule => 'Envoyer plus tard';

  @override
  String get chatsSchedule15 => 'Dans 15 minutes';

  @override
  String get chatsSchedule60 => 'Dans 1 heure';

  @override
  String get chatsSchedule240 => 'Dans 4 heures';

  @override
  String get chatsScheduleTomorrow => 'Demain à 8 h 00';

  @override
  String get chatsSchedulePick => 'Choisir une date et une heure';

  @override
  String get chatsScheduleNote =>
      'Ne part que si l\'application est ouverte et la radio connectée.';

  @override
  String chatsScheduleFull(int max) {
    return 'Vous pouvez programmer jusqu\'à $max messages.';
  }

  @override
  String get chatsScheduled => 'Programmé';

  @override
  String chatsScheduledFor(String day, String time) {
    return '$day à $time';
  }

  @override
  String get chatsScheduleMissed =>
      'Non envoyé : la radio n\'était pas connectée à temps';

  @override
  String get chatsScheduleCancel => 'Annuler le message programmé';

  @override
  String get mapNoPositions => 'Aucun nœud n\'a encore indiqué de position';

  @override
  String get mapConnectForPositions =>
      'Connectez une radio pour afficher la position des nœuds';

  @override
  String mapPlaced(int placed, int total) {
    return '$placed nœuds placés sur $total';
  }

  @override
  String mapWaypointCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points de passage',
      one: '$count point de passage',
    );
    return '$_temp0';
  }

  @override
  String get mapLongPressHint =>
      'Appuyez longuement sur la carte pour poser un point de passage';

  @override
  String get mapHeardWithin => 'Afficher les nœuds entendus dans';

  @override
  String get mapHeardAny => 'Entendus n\'importe quand';

  @override
  String get mapHeardHour => 'Entendus dans la dernière heure';

  @override
  String get mapHeardDay => 'Entendus dans les dernières 24 heures';

  @override
  String get mapHeardWeek => 'Entendus dans les 7 derniers jours';

  @override
  String get mapShowStreet => 'Afficher le plan des rues';

  @override
  String get mapShowTopo => 'Afficher la carte topographique';

  @override
  String get mapLinkPlanner => 'Planificateur de liaison';

  @override
  String get mapRallyRoutes => 'Points de ralliement et itinéraires';

  @override
  String get mapTeam => 'Équipe';

  @override
  String get mapZones => 'Zones';

  @override
  String get mapLayers => 'Calques';

  @override
  String get mapLayersHelp =>
      'Itinéraires, traces et lieux issus de fichiers GPX, KML ou GeoJSON. Ils restent sur ce téléphone et ne sont jamais envoyés sur le maillage.';

  @override
  String get mapLayersEmpty => 'Aucun fichier carte importé.';

  @override
  String get mapLayerImport => 'Importer GPX, KML ou GeoJSON';

  @override
  String get mapLayerUnreadable =>
      'Ce fichier ne contient aucun point ni ligne lisible.';

  @override
  String mapLayerCounts(int points, int lines) {
    return '$points lieux, $lines lignes';
  }

  @override
  String mapLayerRemove(String name) {
    return 'Supprimer $name';
  }

  @override
  String mapLayerAdded(String name, int points, int lines) {
    return '$name ajouté : $points lieux, $lines lignes';
  }

  @override
  String mapLayerTooMany(int max) {
    return 'Vous pouvez garder jusqu\'à $max calques. Supprimez-en un d\'abord.';
  }

  @override
  String mapLayerFrom(String name) {
    return 'Depuis $name';
  }

  @override
  String get mapExportGpx => 'Exporter en GPX';

  @override
  String get mapHideTrails => 'Masquer les traces';

  @override
  String get mapShowTrails => 'Afficher les traces';

  @override
  String get mapHideLinks => 'Masquer les liaisons radio';

  @override
  String get mapShowLinks => 'Afficher les liaisons radio';

  @override
  String get mapShowAll => 'Afficher tous les nœuds';

  @override
  String mapPlanHint(int max) {
    return 'Touchez la carte pour ajouter des étapes, dans l\'ordre. Jusqu\'à $max.';
  }

  @override
  String mapPlanProgress(int count, int max, String distance) {
    return '$count étapes sur $max • $distance';
  }

  @override
  String get mapUndo => 'Annuler';

  @override
  String get mapShareRoute => 'Partager l\'itinéraire';

  @override
  String get mapRallyIntro =>
      'Les points de ralliement sont là où tout le monde doit se retrouver. Posez-en un par un appui long et choisissez « Point de ralliement ». Les itinéraires sont partagés comme des points de passage numérotés, donc les autres applications Meshtastic voient aussi les étapes.';

  @override
  String get mapRallyPoints => 'Points de ralliement';

  @override
  String get mapNoneYet => 'Aucun pour l\'instant.';

  @override
  String mapDistanceOfYou(String distance, String direction) {
    return '$distance au $direction de vous';
  }

  @override
  String get mapNoOwnPosition => 'Votre radio n\'a pas encore de position';

  @override
  String get mapShowOnMap => 'Afficher sur la carte';

  @override
  String get mapRoutes => 'Itinéraires';

  @override
  String mapStops(int count) {
    return '$count étapes';
  }

  @override
  String mapStopsHeard(int heard, int count) {
    return '$heard étapes entendues sur $count';
  }

  @override
  String get mapFromYou => 'de vous';

  @override
  String mapFromNode(String name) {
    return 'de $name';
  }

  @override
  String get mapPlanRoute => 'Planifier un itinéraire';

  @override
  String get mapConnectForRoutes =>
      'Connectez une radio pour partager des itinéraires';

  @override
  String mapRouteShared(int count) {
    return 'Itinéraire partagé : $count étapes sur le canal 0.';
  }

  @override
  String mapRouteStopped(int sent, int count, String error) {
    return 'Itinéraire interrompu après $sent étapes sur $count : $error';
  }

  @override
  String mapGpxExported(int waypoints, int trails) {
    return '$waypoints points de passage et $trails traces exportés en GPX.';
  }

  @override
  String mapGpxFailed(String error) {
    return 'Export GPX impossible : $error';
  }

  @override
  String get mapWatchTrip => 'Contacts de sortie';

  @override
  String get mapWatchFavorites => 'Favoris';

  @override
  String get mapWatchAll => 'Tous les nœuds';

  @override
  String get mapAlertArrive => 'arrivent';

  @override
  String get mapAlertLeave => 'partent';

  @override
  String get mapAlertBoth => 'arrivent ou partent';

  @override
  String get mapZonesIntro =>
      'Recevez une alerte sur le téléphone quand quelqu\'un arrive à un lieu ou le quitte, comme le camp ou le départ du sentier. Les alertes nécessitent une radio connectée ; rien n\'est envoyé sur le maillage.';

  @override
  String get mapNoZones => 'Aucune zone pour l\'instant.';

  @override
  String mapZoneSummary(String radius, String watch, String alert) {
    return 'Rayon de $radius • $watch • alerte quand ils $alert';
  }

  @override
  String mapDeleteZone(String name) {
    return 'Supprimer $name';
  }

  @override
  String get mapAddZone => 'Ajouter une zone au centre de la carte';

  @override
  String get mapTeamIntro =>
      'Vos contacts de sortie. Touchez-en un pour le trouver sur la carte.';

  @override
  String get mapNoTeam => 'Aucun contact de sortie pour l\'instant';

  @override
  String get mapNoTeamHint =>
      'Ajoutez jusqu\'à 6 personnes dans ACCUEIL → Sortie. Elles apparaissent ici et ressortent sur la carte.';

  @override
  String get mapFreshOk => 'OK';

  @override
  String get mapFreshQuiet => 'SILENCIEUX';

  @override
  String get mapFreshLost => 'PERDU';

  @override
  String get mapConnectForWaypoints =>
      'Connectez une radio pour partager des points de passage.';

  @override
  String mapWaypointShared(String name) {
    return 'Point de passage « $name » partagé sur le canal 0.';
  }

  @override
  String mapWaypointFailed(String error) {
    return 'Partage du point de passage impossible : $error';
  }

  @override
  String get mapNeverExpires => 'N\'expire jamais';

  @override
  String mapExpires(String time) {
    return 'Expire $time';
  }

  @override
  String mapSharedBy(String name) {
    return 'Partagé par $name';
  }

  @override
  String get mapLocked => 'Verrouillé pour son créateur';

  @override
  String get mapDeleteEveryone => 'Supprimer pour tout le monde';

  @override
  String mapDeleted(String name) {
    return '« $name » supprimé.';
  }

  @override
  String mapDeleteFailed(String error) {
    return 'Suppression impossible : $error';
  }

  @override
  String get mapAddZoneHere => 'Ajouter une zone ici';

  @override
  String get mapUnknown => 'inconnu';

  @override
  String mapFromThisRadio(String distance) {
    return '$distance de cette radio';
  }

  @override
  String mapPositionHeard(String position, String heard) {
    return 'Position : $position • Entendu : $heard';
  }

  @override
  String get mapDirect => 'direct';

  @override
  String get mapBatteryExternal => 'Batterie : alimentation externe';

  @override
  String mapBattery(int level) {
    return 'Batterie : $level %';
  }

  @override
  String get mapOpenDetails => 'Ouvrir les détails';

  @override
  String get mapThisRadioSuffix => ', cette radio';

  @override
  String mapTripContactSuffix(String summary) {
    return ', contact de sortie, $summary';
  }

  @override
  String get mapRallyPoint => 'Point de ralliement';

  @override
  String get mapWaypoint => 'Point de passage';

  @override
  String get mapExpireHour => '1 heure';

  @override
  String get mapExpireDay => '1 jour';

  @override
  String get mapExpireWeek => '1 semaine';

  @override
  String get mapExpireNever => 'Jamais';

  @override
  String get mapNewWaypoint => 'Nouveau point de passage';

  @override
  String get mapName => 'Nom';

  @override
  String get mapDescription => 'Description (facultative)';

  @override
  String get mapRallySub => 'Là où tout le monde doit se retrouver';

  @override
  String get mapExpiresAfter => 'Expire après';

  @override
  String get mapOnlyMe => 'Moi seul peux modifier ou supprimer';

  @override
  String get mapSharedChannel0 => 'Partagé avec tout le monde sur le canal 0.';

  @override
  String get mapShare => 'Partager';

  @override
  String get mapNewZone => 'Nouvelle zone';

  @override
  String mapCenteredOn(String lat, String lon) {
    return 'Centré sur $lat, $lon';
  }

  @override
  String get mapZoneName => 'Nom, p. ex. Camp';

  @override
  String get mapRadius => 'Rayon';

  @override
  String get mapWatch => 'Surveiller';

  @override
  String get mapAlertWhen => 'Alerter quand ils';

  @override
  String get mapAdd => 'Ajouter';

  @override
  String get mapRouteName => 'Nom de l\'itinéraire';

  @override
  String mapRouteSends(int count) {
    return 'Envoie $count points de passage sur le canal 0, à environ 3 secondes d\'intervalle. Ils expirent au bout d\'un jour.';
  }

  @override
  String get mapShowHeatmap => 'Afficher la carte de couverture';

  @override
  String get mapHideHeatmap => 'Masquer la carte de couverture';

  @override
  String get mapHeatmapEmpty =>
      'Aucune mesure de couverture pour l\'instant. Activez Enregistrer la couverture dans Registres de terrain.';

  @override
  String mapHeatmapSummary(int readings) {
    return 'Couverture : $readings mesures. Les nombres sont le SNR moyen en dB.';
  }

  @override
  String get mapHeatStrong => 'Forte';

  @override
  String get mapHeatFair => 'Moyenne';

  @override
  String get mapHeatWeak => 'Faible';

  @override
  String get mapShowRemembered => 'Afficher les nœuds mémorisés';

  @override
  String get mapHideRemembered => 'Masquer les nœuds mémorisés';

  @override
  String get mapRememberedNone =>
      'Aucun nœud mémorisé avec une position enregistrée.';

  @override
  String mapRememberedPin(String name, String when) {
    return '$name, mémorisé, vu pour la dernière fois $when';
  }

  @override
  String get mapRememberedNote =>
      'Votre radio ne liste plus ce nœud. Voici où il a signalé sa position en dernier.';

  @override
  String mapLastSeen(String when) {
    return 'Vu pour la dernière fois $when';
  }

  @override
  String get lockTitle => 'NOTORYX Connect est verrouillé';

  @override
  String get lockBody =>
      'Votre radio reste connectée pendant que l\'application est verrouillée.';

  @override
  String get lockUnlock => 'Déverrouiller';

  @override
  String get lockReason => 'Déverrouiller NOTORYX Connect';

  @override
  String get takTitle => 'Lien ATAK';

  @override
  String get toolsTakSub => 'Échanger des positions avec ATAK sur ce téléphone';

  @override
  String get takIntro =>
      'Envoie la position de chaque nœud du maillage à ATAK sur ce téléphone, toutes les 30 secondes. Rien ne quitte le téléphone, et rien ne part sur le maillage.';

  @override
  String get takSwitch => 'Envoyer les positions du maillage à ATAK';

  @override
  String get takConsentTitle =>
      'Partager les positions du maillage avec ATAK ?';

  @override
  String takConsentBody(int port) {
    return 'Le nom et la dernière position de chaque nœud du maillage visible sont envoyés au port UDP $port de ce téléphone toutes les 30 secondes, jusqu\'à ce que vous désactiviez ceci. ATAK les reçoit, mais toute autre app de ce téléphone qui écoute ce port peut aussi les lire. Rien n\'est envoyé sur le maillage ni hors du téléphone.';
  }

  @override
  String get takConsentAccept => 'Partager avec ATAK';

  @override
  String get takPort => 'Port UDP';

  @override
  String get takBadPort => 'Utilisez un nombre entre 1024 et 65535.';

  @override
  String takStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoi de $count nœuds',
      one: 'Envoi de $count nœud',
    );
    return '$_temp0';
  }

  @override
  String takProblem(String error) {
    return 'Envoi impossible : $error';
  }

  @override
  String get takHowTo =>
      'Dans ATAK, ouvrez Settings, puis Network Preferences, puis Manage Inputs, et ajoutez une entrée UDP sur ce port. Les nœuds sans position dans la dernière heure sont exclus.';

  @override
  String get takModeLabel => 'Mode d\'envoi';

  @override
  String get takModePhone => 'Ce téléphone';

  @override
  String get takModeNetwork => 'Réseau local';

  @override
  String takLanConsentBody(int port) {
    return 'Le nom et la dernière position de chaque nœud visible sont envoyés toutes les 30 secondes au groupe de multidiffusion UDP 239.2.3.1 port $port sur le réseau Wi-Fi local. Tout appareil sur le même réseau avec ATAK les recevra. Désactivez pour arrêter le partage.';
  }

  @override
  String get takLanHowTo =>
      'Dans ATAK, ouvrez Settings, puis Network Preferences, puis Manage Inputs, et ajoutez une entrée UDP Multicast sur le groupe 239.2.3.1 et ce port. Le port 6969 est le port multicast SA standard d\'ATAK. Les nœuds sans position dans la dernière heure sont exclus.';

  @override
  String ndFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String ndSendFailed(String error) {
    return 'Échec de l\'envoi : $error';
  }

  @override
  String get ndFieldNote => 'Note de terrain';

  @override
  String get ndRemoveFavorite => 'Retirer des favoris';

  @override
  String get ndAddFavorite => 'Ajouter aux favoris';

  @override
  String get ndShortName => 'Nom court';

  @override
  String get ndHardware => 'Matériel';

  @override
  String get ndThisRadio => 'Cette radio';

  @override
  String get ndYes => 'Oui';

  @override
  String get ndLastHeard => 'Dernière écoute';

  @override
  String get ndSignal => 'Signal';

  @override
  String get ndHopsAway => 'Sauts';

  @override
  String get ndDirect => 'Direct';

  @override
  String get ndBattery => 'Batterie';

  @override
  String get ndExternalPower => 'Alimentation externe';

  @override
  String get ndVoltage => 'Tension';

  @override
  String get ndChannelUse => 'Utilisation du canal';

  @override
  String get ndPosition => 'Position';

  @override
  String get ndAltitude => 'Altitude';

  @override
  String get ndPositionAge => 'Âge de la position';

  @override
  String get ndDistance => 'Distance';

  @override
  String get ndEncounters => 'Rencontres';

  @override
  String get ndTraceroute => 'Traceroute';

  @override
  String get ndRequestPosition => 'Demander la position';

  @override
  String get ndPositionRequested =>
      'Position demandée. Elle se met à jour quand le nœud répond.';

  @override
  String get ndRequestTelemetry => 'Demander la télémétrie';

  @override
  String get ndTelemetryRequested =>
      'Télémétrie demandée. Elle se met à jour quand le nœud répond.';

  @override
  String get ndRemoteAdmin => 'Administration à distance';

  @override
  String get ndRequestSensors => 'Demander les capteurs';

  @override
  String get ndSensorsRequested =>
      'Mesures des capteurs demandées. Les nœuds sans capteurs ne répondent pas.';

  @override
  String get ndMute => 'Couper les notifications';

  @override
  String get ndMuteSub =>
      'Les messages s\'affichent toujours ; pas d\'alertes ni de lecture à voix haute';

  @override
  String get ndIgnore => 'Ignorer ce nœud';

  @override
  String get ndIgnoreSub =>
      'Masqué des nœuds, de la carte et des discussions ; ne déclenche jamais de notification ni de réponse du bot. Annulez ici ou dans Réglages.';

  @override
  String get ndAddNote => 'Touchez pour ajouter une note';

  @override
  String get ndDirectMessages => 'Messages directs';

  @override
  String get ndNoDirect => 'Aucun message direct avec ce nœud pour l\'instant.';

  @override
  String get ndDirectMessage => 'Message direct';

  @override
  String get ndSend => 'Envoyer';

  @override
  String get ndRadioLinks => 'Liaisons radio directes';

  @override
  String get ndNoNeighbors =>
      'Aucun rapport de voisins pour l\'instant. Les nœuds les partagent quand le module Neighbor Info est activé (Réglages → Modifier les réglages de la radio → Neighborinfo).';

  @override
  String ndHears(int count) {
    return 'Entend directement ($count) :';
  }

  @override
  String get ndNoneReported => '  Aucun voisin signalé';

  @override
  String ndHeardBy(int count) {
    return 'Entendu directement par ($count) :';
  }

  @override
  String get ndTrustQ => 'Faire confiance à la nouvelle clé ?';

  @override
  String ndTrustBody(String name) {
    return 'Ne le faites que si vous avez vérifié auprès du propriétaire de $name qu\'il a réinitialisé ou remplacé sa radio. Sinon, quelqu\'un d\'autre se fait peut-être passer pour ce nœud.';
  }

  @override
  String get ndTrust => 'Faire confiance à la nouvelle clé';

  @override
  String get ndKeyChanged => 'Clé de sécurité modifiée';

  @override
  String ndKeyChangedBody(String newCode, String oldCode) {
    return 'Ce nœud affiche maintenant une clé ($newCode) différente de celle vue la première fois ($oldCode). Sa radio a peut-être été réinitialisée ou remplacée, ou quelqu\'un se fait passer pour lui. Vérifiez auprès de son propriétaire avant d\'envoyer des messages privés.';
  }

  @override
  String get ndSecurityKey => 'Clé de sécurité';

  @override
  String get ndKeyNotShared =>
      'Pas encore partagée. Les nœuds en firmware 2.5 ou plus récent partagent une clé pour les messages directs privés.';

  @override
  String ndSafetyCode(String code) {
    return 'Code de sécurité $code\nComparez-le avec la radio du propriétaire pour être sûr que c\'est bien lui.';
  }

  @override
  String get homeNodeIdMigrationTitle =>
      'ID de nœud modifié après mise à jour du firmware';

  @override
  String get homeNodeIdMigrationBody =>
      'Le firmware 2.8 attribue les ID de nœud à partir de la clé de chiffrement plutôt qu\'aléatoirement. Vos contacts devront peut-être vous redécouvrir sur le maillage.';

  @override
  String get homeNodeIdMigrationAction => 'Compris';

  @override
  String get homeFirmwareTitle =>
      'Mise à jour du firmware de la radio conseillée';

  @override
  String get homeCheckIn => 'Se signaler';

  @override
  String get homeEmergency => 'Urgence';

  @override
  String get homeSosHint =>
      'Maintenez 2 secondes. Il part vers vos contacts de sortie et se répète toutes les 5 minutes jusqu\'à ce que quelqu\'un réponde.';

  @override
  String homeSosHintChannel(int channel) {
    return 'Maintenez 2 secondes. Il part vers vos contacts de sortie et le canal $channel, et se répète toutes les 5 minutes jusqu\'à ce que quelqu\'un réponde.';
  }

  @override
  String get homeNotReceived =>
      'Envoyé ou en attente ne veut pas dire reçu. Confirmez par une réponse ou un appel.';

  @override
  String get homeConnected => 'Radio connectée';

  @override
  String get homeNotConnected => 'Aucune radio connectée';

  @override
  String get homeYourRadio => 'Votre radio';

  @override
  String get homeConnectHint =>
      'Connectez-vous pour vous signaler, envoyer un SOS et voir le maillage.';

  @override
  String get homeNodes => 'Nœuds';

  @override
  String get homeBattery => 'Batterie';

  @override
  String get homeUnknown => 'Inconnu';

  @override
  String get homePluggedIn => 'Branché';

  @override
  String get homeConnectRadio => 'Connecter une radio';

  @override
  String get homeTryDemo => 'Essayer la démo';

  @override
  String get homeTripRunning => 'Sortie en cours';

  @override
  String get homeTripNotStarted => 'Sortie non commencée';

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
    return 'Sortie : $name';
  }

  @override
  String get homePlanTrip => 'Planifier votre sortie';

  @override
  String homeOverdue(String names) {
    return 'En retard : $names';
  }

  @override
  String homeCheckInLabel(String label) {
    return 'Signalement : $label';
  }

  @override
  String homeDelivered(String label, String time, int delivered, int total) {
    return '$label à $time : remis à $delivered sur $total';
  }

  @override
  String homeNotDelivered(String names) {
    return 'non remis à $names';
  }

  @override
  String homeWaiting(int count) {
    return '$count en attente';
  }

  @override
  String get homeDetails => 'Détails';

  @override
  String get homeResend => 'Renvoyer';

  @override
  String get homeSendSosQ => 'Envoyer un SOS ?';

  @override
  String get homeSosRepeats =>
      'Votre SOS se répète toutes les 5 minutes jusqu\'à ce que quelqu\'un réponde ou que vous l\'arrêtiez.';

  @override
  String get homeSendSos => 'Envoyer le SOS';

  @override
  String get homeHoldSos => 'Maintenir pour SOS';

  @override
  String homeSosReplied(String name) {
    return '$name a répondu. Répétitions arrêtées.';
  }

  @override
  String homeSosNext(int sends, int max, String time) {
    return 'Envoyé $sends fois sur $max. Prochain à $time.';
  }

  @override
  String get homeSosBusy =>
      ' Le canal est occupé, donc les répétitions sont espacées pour passer.';

  @override
  String homeSosDone(int max) {
    return 'Envoyé $max fois. Répétitions terminées ; le SOS reste affiché jusqu\'à ce que vous l\'arrêtiez.';
  }

  @override
  String get homeSosActive => 'SOS actif';

  @override
  String get homeImSafe => 'Je suis en sécurité';

  @override
  String get homeStopNoMessage => 'Arrêter sans message';

  @override
  String get frTitle => 'Registres de terrain';

  @override
  String get frTplAssistance => 'Assistance';

  @override
  String get frTplCheckIn => 'Signalement';

  @override
  String get frTplAllClear => 'Tout va bien';

  @override
  String get frTooLong => 'Saisissez un message de 1 à 220 octets UTF-8.';

  @override
  String frBroadcastQ(int channel) {
    return 'Diffuser sur le canal $channel ?';
  }

  @override
  String get frNoProof =>
      'L\'envoi ne prouve pas la réception. Confirmez par une réponse ou un contact vocal.';

  @override
  String get frSendMessage => 'Envoyer le message';

  @override
  String get frChanged =>
      'La radio ou le canal a changé. Reconnectez-vous et vérifiez le message.';

  @override
  String get frSubmitted =>
      'Transmis à la radio. Consultez Discussions pour l\'état de l\'envoi et les réponses.';

  @override
  String get frIncidentLog => 'Journal d\'incidents';

  @override
  String get frIncidentLogSub => 'Notes privées enregistrées sur ce téléphone';

  @override
  String get frIncidentField => 'Incident ou observation';

  @override
  String get frIncidentSaved => 'Incident enregistré.';

  @override
  String get frSaveIncident => 'Enregistrer l\'incident';

  @override
  String get frIncidentCopied =>
      'CSV de l\'incident copié. Collez-le dans un fichier ou un tableur.';

  @override
  String get frCopyIncident => 'Copier le CSV de l\'incident';

  @override
  String frRadioOf(String time, String radio) {
    return '$time • Radio $radio';
  }

  @override
  String get frUnassigned => 'non attribué';

  @override
  String get frRemoveIncident => 'Retirer l\'incident';

  @override
  String get frRemoveIncidentQ => 'Retirer cet incident ?';

  @override
  String get frKeep => 'Garder';

  @override
  String get frRemove => 'Retirer';

  @override
  String get frIncidentRemoved => 'Incident retiré.';

  @override
  String get frTemplates => 'Modèles d\'urgence et de signalement';

  @override
  String get frTemplatesSub =>
      'Modifiez les détails, choisissez un canal, puis vérifiez avant d\'envoyer';

  @override
  String get frMessageField => 'Message — remplacez les détails vides';

  @override
  String get frBroadcastChannel => 'Canal de diffusion';

  @override
  String frChannelItem(int index, String name) {
    return 'Canal $index • $name';
  }

  @override
  String get frReview => 'Vérifier le message';

  @override
  String get frNotEmergency =>
      'Un modèle est un texte ordinaire du maillage. Il ne contacte pas les services d\'urgence.';

  @override
  String get frCoverage => 'Historique de couverture';

  @override
  String get frCoverageSub =>
      'Position du récepteur avec le signal RF reçu • enregistrement local uniquement';

  @override
  String get frRecord => 'Enregistrer la couverture';

  @override
  String get frRecordSub =>
      'Demande le GPS du téléphone. Continue l\'enregistrement écran éteint tant qu\'une notification est affichée. S\'arrête à la déconnexion. N\'envoie pas votre position.';

  @override
  String get frRecordOn =>
      'Enregistreur de couverture activé ; en attente d\'une position GPS récente et précise et de paquets RF.';

  @override
  String get frRecordOff => 'Enregistreur de couverture arrêté.';

  @override
  String frReadings(int count) {
    return '$count mesures • jusqu’à 100 000 conservées ; les trajets les plus anciens sont supprimés en premier';
  }

  @override
  String get frCoverageCopied =>
      'CSV de couverture copié. Collez-le dans un fichier ou un tableur.';

  @override
  String get frCopyCoverage => 'Copier le CSV de couverture';

  @override
  String get frBot => 'Garde-fous du bot et heures calmes';

  @override
  String get frBotSub =>
      '6 réponses/heure • 30 secondes d\'écart • 5 minutes d\'attente par nœud';

  @override
  String get frBotEnable =>
      'Activez le mode bot dans Discussions pour cette session.';

  @override
  String get frBotRules =>
      'Seuls les messages récents du canal choisi comptent. Les rediffusions et les réponses de bot (NOTORYX: ou Bastion:) sont ignorées. Les heures calmes suivent l\'heure locale de ce téléphone.';

  @override
  String get frQuiet => 'Heures calmes';

  @override
  String get frQuietStart => 'Début des heures calmes';

  @override
  String get frQuietEnd => 'Fin des heures calmes';

  @override
  String get frBotChannel => 'Emplacement du canal du bot';

  @override
  String frChannelN(int index) {
    return 'Canal $index';
  }

  @override
  String frBytes(int bytes, int max) {
    return '$bytes octets sur $max. Les lignes vides sont omises.';
  }

  @override
  String frBytesOver(int bytes, int max) {
    return '$bytes octets sur $max. Trop long pour l\'envoi : raccourcissez un champ.';
  }

  @override
  String get frUseReport => 'Utiliser le rapport';

  @override
  String get rsTitle => 'Réglages de la radio';

  @override
  String get rsNotReady => 'Radio pas prête';

  @override
  String get rsNotReadySub =>
      'Connectez une radio et attendez PRÊT pour modifier les réglages.';

  @override
  String get rsAvailability => 'Disponibilité des réglages';

  @override
  String get rsAvailabilitySub =>
      'Vérifiez les lectures avant de modifier. Des réglages absents au démarrage ne prouvent pas qu\'un module n\'est pas pris en charge. Les résultats sont réinitialisés à la reconnexion.';

  @override
  String get rsStopChecking => 'Arrêter la vérification';

  @override
  String get rsOwner => 'Propriétaire';

  @override
  String get rsOwnerSub => 'Noms longs et courts du nœud';

  @override
  String get rsLoraSub =>
      'Région, préréglage du modem, limite de sauts, émission';

  @override
  String get rsChannels => 'Canaux';

  @override
  String get rsChannelsSub => 'Noms, rôles et clés de chiffrement';

  @override
  String get rsDevice => 'Appareil';

  @override
  String get rsDeviceSub => 'Rôle de l\'appareil et mode de rediffusion';

  @override
  String get rsPosition => 'Position';

  @override
  String get rsPositionSub =>
      'Intervalle de diffusion, mode GPS, position intelligente';

  @override
  String get rsAllSettings => 'Tous les réglages de la radio';

  @override
  String get rsModules => 'Modules';

  @override
  String get rsRadioChanged =>
      'La radio connectée a changé pendant le chargement. Relancez la lecture.';

  @override
  String rsSaveQ(String section) {
    return 'Enregistrer $section ?';
  }

  @override
  String get rsSaveWarning =>
      'Cela écrit la modification sur la radio connectée. La radio peut redémarrer et se reconnecter.';

  @override
  String get rsIdentityChanged =>
      'L\'identité de la radio a changé ou est indisponible. Rechargez avant d\'enregistrer.';

  @override
  String rsSaved(String section) {
    return '$section enregistré et vérifié sur la radio.';
  }

  @override
  String rsNotVerified(String error) {
    return 'Enregistrement non vérifié : $error\nLa radio a peut-être appliqué la modification. Rechargez pour voir sa valeur actuelle ; rien ne sera renvoyé automatiquement.';
  }

  @override
  String get rsSaveButton => 'ENREGISTRER';

  @override
  String rsUnavailable(String section) {
    return 'Les réglages $section ne sont pas disponibles via l\'API du firmware de cette radio.';
  }

  @override
  String rsReadFailed(String error) {
    return 'Lecture impossible depuis la radio : $error';
  }

  @override
  String get rsRetry => 'Réessayer';

  @override
  String get rsWaitingReconnect =>
      'En attente de la reconnexion et d\'une nouvelle lecture des réglages…';

  @override
  String get rsReload => 'Recharger depuis la radio';

  @override
  String get rsLongName => 'Nom long';

  @override
  String get rsShortName => 'Nom court';

  @override
  String get rsChooseRegion =>
      'Choisissez une région avant d\'enregistrer ; la radio n\'émettra pas sans région.';

  @override
  String get rsCustomInvalid =>
      'Les réglages personnalisés exigent une bande passante positive, un facteur d\'étalement de 5 à 12 et un dénominateur de taux de codage de 5 à 8. Vérifiez les valeurs prises en charge par votre radio.';

  @override
  String get rsRegionWarning =>
      'Changer de région ou de préréglage du modem déconnecte cette radio des nœuds qui gardent les anciens réglages.';

  @override
  String get rsRegion => 'Région';

  @override
  String get rsUsePreset => 'Utiliser un préréglage du modem';

  @override
  String get rsModemPreset => 'Préréglage du modem';

  @override
  String get rsBandwidth => 'Bande passante (kHz)';

  @override
  String get rsSpreadFactor => 'Facteur d\'étalement';

  @override
  String get rsCodingRate => 'Dénominateur du taux de codage (5–8)';

  @override
  String get rsRxBoost => 'Gain de réception renforcé';

  @override
  String get rsRxBoostSub =>
      'Gain du récepteur SX126x interne ; distinct du LNA externe';

  @override
  String get rsLna => 'LNA externe';

  @override
  String get rsLnaReported =>
      'Amplificateur de réception externe signalé par cette radio';

  @override
  String get rsLnaNone =>
      'Cette radio n\'a pas signalé de LNA externe pilotable';

  @override
  String rsHopLimit(int hops) {
    return 'Limite de sauts : $hops';
  }

  @override
  String get rsTransmit => 'Émission activée';

  @override
  String get rsTransmitSub => 'Désactivé, la radio ne fait que recevoir';

  @override
  String rsInfraWarning(String role) {
    return '$role est destiné aux infrastructures fixes avec une bonne couverture. Sur un appareil portatif, il gaspille du temps d\'antenne et de la batterie.';
  }

  @override
  String get rsRole => 'Rôle';

  @override
  String get rsRebroadcast => 'Mode de rediffusion';

  @override
  String get rsIntervalInvalid =>
      'L\'intervalle de diffusion doit être 0 (valeur par défaut du firmware) ou au moins 30 secondes.';

  @override
  String get rsGpsMode => 'Mode GPS';

  @override
  String get rsInterval => 'Intervalle de diffusion (secondes, 0 = par défaut)';

  @override
  String get rsSmart => 'Diffusion de position intelligente';

  @override
  String get rsSmartSub =>
      'Envoyer des mises à jour supplémentaires quand le nœud se déplace';

  @override
  String get rsFixed => 'Position fixe';

  @override
  String get rsFixedSub =>
      'Indiquer la dernière position connue au lieu du GPS';

  @override
  String get rsShareQr => 'Partager en QR code';

  @override
  String get rsImportLink => 'Importer un lien de canal';

  @override
  String get rsDisabled => 'Désactivé';

  @override
  String get rsDefaultName => '(nom par défaut)';

  @override
  String rsChannelsFailed(String error) {
    return 'Lecture des canaux impossible : $error';
  }

  @override
  String get rsNoEncryption => 'Pas de chiffrement';

  @override
  String get rsDefaultKey => 'Clé par défaut';

  @override
  String get rsAes128 => 'Clé AES-128';

  @override
  String get rsAes256 => 'Clé AES-256';

  @override
  String get rsUnknownKey => 'Clé non reconnue';

  @override
  String rsChannelN(int index) {
    return 'Canal $index';
  }

  @override
  String get rsKeyWarning =>
      'La clé de chiffrement change. Les nœuds sans la nouvelle clé ne peuvent plus lire ce canal. Partagez-la depuis le QR code du canal.';

  @override
  String get rsChannelName => 'Nom (vide = nom du préréglage)';

  @override
  String rsEncryption(String key) {
    return 'Chiffrement : $key';
  }

  @override
  String get rsNewAes256 => 'Nouvelle clé AES-256 aléatoire';

  @override
  String rsGpsHidden(String model) {
    return 'Les broches GPS sont masquées : le GPS du $model est câblé par le fabricant, elles n\'ont donc aucun effet.';
  }

  @override
  String get bcShareQ => 'Partager votre canal principal ?';

  @override
  String get bcShareBody =>
      'La balise inclura le nom et la clé de votre canal principal. Toute personne à portée pourra alors le rejoindre et lire ses messages.';

  @override
  String get bcShare => 'Partager';

  @override
  String get bcSent => 'Balise envoyée.';

  @override
  String bcNotSent(String error) {
    return 'Balise non envoyée : $error';
  }

  @override
  String get bcTitle => 'Balises du maillage';

  @override
  String get bcClear => 'Effacer les balises entendues';

  @override
  String get bcIntro =>
      'Une balise est une courte diffusion qui indique aux radios proches qu\'un maillage est là, et peut les inviter sur un canal. Les radios avec le firmware Meshtastic récent l\'affichent ; NOTORYX Connect affiche les balises qu\'il entend, quel que soit le firmware.';

  @override
  String get bcSendTitle => 'Envoyer une balise';

  @override
  String get bcMessage => 'Message de la balise';

  @override
  String get bcMessageHelp =>
      'Envoyé sur votre canal principal. Une balise par heure au plus.';

  @override
  String bcBytes(int used, int max) {
    return '$used/$max octets';
  }

  @override
  String get bcTooLong => 'Trop long';

  @override
  String get bcAddLocationNone =>
      'Ajouter ma position (pas encore de position)';

  @override
  String get bcAddLocation => 'Ajouter ma position en Plus Code';

  @override
  String get bcInvite => 'Inviter sur mon canal principal';

  @override
  String get bcInviteSub =>
      'Inclut le nom et la clé du canal, ainsi que votre région et votre préréglage';

  @override
  String get bcSending => 'Envoi…';

  @override
  String get bcSend => 'Envoyer la balise';

  @override
  String get bcConnect => 'Connectez une radio pour envoyer une balise.';

  @override
  String bcNext(String time) {
    return 'La prochaine balise pourra être envoyée à $time.';
  }

  @override
  String get bcHeard => 'Balises entendues';

  @override
  String get bcNoneHeard => 'Aucune balise entendue pour l\'instant';

  @override
  String get bcNoneHeardSub =>
      'Les balises des radios à portée sur vos canaux apparaissent ici.';

  @override
  String bcFrom(String name) {
    return 'De $name';
  }

  @override
  String bcHeardAt(String time) {
    return 'entendue à $time';
  }

  @override
  String bcChannel(String name) {
    return 'Canal « $name »';
  }

  @override
  String get bcDefault => 'Par défaut';

  @override
  String bcRegion(String name) {
    return 'région $name';
  }

  @override
  String bcPreset(String name) {
    return 'préréglage $name';
  }

  @override
  String bcSlot(int slot) {
    return 'emplacement $slot';
  }

  @override
  String get bcNoMessage => '(pas de message)';

  @override
  String bcInvitesTo(String offer) {
    return 'Invite sur : $offer';
  }

  @override
  String get bcJoin => 'Vérifier et rejoindre le canal';

  @override
  String get csShareTitle => 'Partager les canaux';

  @override
  String csReadFailed(String error) {
    return 'Lecture des canaux impossible : $error';
  }

  @override
  String get csRetry => 'Réessayer';

  @override
  String csPrimary(String name) {
    return 'Principal : $name';
  }

  @override
  String csSecondary(String name) {
    return 'Secondaire : $name';
  }

  @override
  String get csDefaultName => '(nom par défaut)';

  @override
  String get csCopyLink => 'Copier le lien';

  @override
  String get csCopied => 'Lien du canal copié.';

  @override
  String get csNfcWrite => 'Écrire une étiquette NFC';

  @override
  String get csNfcTitle => 'Écrire sur une étiquette NFC';

  @override
  String get csNfcWaiting =>
      'Approchez une étiquette NFC de l\'arrière de votre téléphone.';

  @override
  String get csNfcDone => 'Étiquette NFC écrite.';

  @override
  String csNfcError(String reason) {
    return 'Échec de l\'écriture NFC : $reason';
  }

  @override
  String get csKeysWarning =>
      'Ce code contient les clés de chiffrement de vos canaux. Quiconque le scanne peut lire et envoyer sur ces canaux.';

  @override
  String get csReplaceQ => 'Remplacer tous les canaux ?';

  @override
  String get csAddQ => 'Ajouter des canaux ?';

  @override
  String get csReplaceBody =>
      'Les 8 emplacements de canal seront écrasés. Vous perdrez l\'accès aux canaux actuels si vous n\'avez pas leur lien. La radio va redémarrer.';

  @override
  String get csReplaceLoraBody =>
      'Les 8 emplacements de canal et les réglages LoRa seront écrasés. Vous perdrez l\'accès aux canaux actuels si vous n\'avez pas leur lien. La radio va redémarrer.';

  @override
  String get csAddBody =>
      'Les nouveaux canaux du lien vont dans les emplacements libres. Les canaux existants et les réglages LoRa ne changent pas.';

  @override
  String get csApply => 'Appliquer';

  @override
  String get csAlreadyThere =>
      'Tous les canaux du lien sont déjà sur la radio.';

  @override
  String csWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canaux écrits et vérifiés sur la radio.',
      one: '$count canal écrit et vérifié sur la radio.',
    );
    return '$_temp0';
  }

  @override
  String csNotVerified(String error) {
    return 'Importation non vérifiée : $error\nRien ne sera renvoyé automatiquement.';
  }

  @override
  String csRefused(String error) {
    return 'Importation refusée : $error';
  }

  @override
  String csFailed(String error) {
    return 'Échec de l\'importation : $error';
  }

  @override
  String get csImportTitle => 'Importer des canaux';

  @override
  String get csScan => 'Scanner le QR code du canal';

  @override
  String get csScanTitle => 'Scanner le QR du canal';

  @override
  String get csLinkLabel => 'Lien de canal Meshtastic';

  @override
  String get csPaste => 'Coller';

  @override
  String csLora(String region, String modem) {
    return 'LoRa : $region, $modem';
  }

  @override
  String get csCustomModem => 'modem personnalisé';

  @override
  String get csAdd => 'Ajouter à la radio';

  @override
  String get csReplaceAll => 'Tout remplacer';

  @override
  String get csApplyRadio => 'Appliquer à la radio';

  @override
  String get trTitle => 'Planifier votre sortie';

  @override
  String get trName => 'Nom de la sortie';

  @override
  String trContacts(int count, int max) {
    return 'CONTACTS DE SORTIE ($count/$max)';
  }

  @override
  String get trContactsSub =>
      'Les signalements et le SOS partent vers chacun d\'eux en message direct.';

  @override
  String get trNoNodes => 'Aucun nœud pour l\'instant';

  @override
  String get trNoNodesSub =>
      'Connectez votre radio pour que les nœuds proches et les favoris apparaissent ici.';

  @override
  String get trOverdue => 'Alerte de retard';

  @override
  String get trOverdueHelp =>
      'Vous prévient quand un contact de sortie n\'a pas été entendu depuis ce délai';

  @override
  String get trOff => 'Désactivé';

  @override
  String trMinutes(int count) {
    return '$count min';
  }

  @override
  String trHours(int count) {
    return '$count h';
  }

  @override
  String get trReminder => 'Rappel de signalement';

  @override
  String get trReminderHelp =>
      'Vous rappelle de vous signaler ce délai après votre dernier signalement';

  @override
  String trEvery(String time) {
    return 'Toutes les $time';
  }

  @override
  String get trSosChannel => 'Envoyer aussi le SOS sur un canal';

  @override
  String get trSosChannelHelp =>
      'Tout le monde sur ce canal voit votre SOS, pas seulement les contacts de sortie';

  @override
  String get trContactsOnly => 'Non, contacts de sortie uniquement';

  @override
  String trChannelItem(int index, String name) {
    return 'Canal $index • $name';
  }

  @override
  String get trDefault => 'Par défaut';

  @override
  String get trReadiness => 'Vérification avant départ';

  @override
  String get trEnd => 'Terminer la sortie';

  @override
  String get trStart => 'Commencer la sortie';

  @override
  String trRunning(String time) {
    return 'Sortie en cours depuis $time. Les alertes de retard et les rappels sont activés.';
  }

  @override
  String get trNotRunning =>
      'Commencer la sortie active les alertes de retard et les rappels de signalement. Les signalements et le SOS fonctionnent à tout moment.';

  @override
  String get pvEncryptedOn =>
      'L\'historique des discussions est maintenant chiffré.';

  @override
  String get pvEncryptedOff =>
      'L\'historique des discussions n\'est plus chiffré.';

  @override
  String get pvLockOnReason => 'Activer le verrouillage de l\'application';

  @override
  String get pvLockOffReason => 'Désactiver le verrouillage de l\'application';

  @override
  String get pvLockUnchanged =>
      'Le verrouillage de l\'application n\'a pas été modifié.';

  @override
  String get pvStored1 =>
      'Historique des discussions et files hors ligne de chaque radio (les 500 messages les plus récents par radio)';

  @override
  String get pvStored2 =>
      'NodeVault : les nœuds que vos radios ont entendus, ainsi que vos favoris et notes';

  @override
  String get pvStored3 => 'Points de passage reçus du maillage';

  @override
  String get pvStored4 =>
      'Journal d\'incidents et registres de couverture, seulement si vous les créez';

  @override
  String get pvStored5 =>
      'Réglages des alertes de terrain, du bot, de la position et de l\'apparence';

  @override
  String get pvStored6 => 'Tuiles de carte des zones que vous avez consultées';

  @override
  String get pvSent1 =>
      'Les messages que vous envoyez vont à votre radio, qui les transmet sur le maillage avec la clé de chiffrement du canal';

  @override
  String get pvSent2 =>
      'La position de votre téléphone, seulement quand « Partager la position du téléphone » est activé, à la précision choisie';

  @override
  String get pvSent3 =>
      'Les demandes de position, de télémétrie et de traceroute que vous lancez';

  @override
  String get pvSent4 =>
      'Les demandes de tuiles de carte aux serveurs OpenStreetMap quand vous consultez la carte ; ils voient votre adresse IP';

  @override
  String get pvSent5 =>
      'Les demandes de tuiles topographiques aux serveurs OpenTopoMap, seulement quand la carte topo est affichée ; ils voient votre adresse IP';

  @override
  String get pvSent6 =>
      'Des points le long d\'une liaison au service d\'altitude Open-Meteo, seulement quand vous vérifiez une liaison dans le planificateur';

  @override
  String get pvDisconnectFirst =>
      'Déconnectez la radio avant de supprimer les données du téléphone.';

  @override
  String get pvDeleteAllQ => 'Supprimer toutes les données du téléphone ?';

  @override
  String get pvDeleteChatsQ => 'Supprimer l\'historique des discussions ?';

  @override
  String get pvDeleteAllBody =>
      'Supprime de ce téléphone les discussions et files hors ligne de chaque radio, NodeVault, favoris et notes, points de passage, registres de terrain, tuiles de carte en cache et tous les réglages de l\'application. Les réglages de la radio ne changent pas. Cette action est irréversible ; faites d\'abord une sauvegarde des données du téléphone si vous pourriez en avoir besoin.\n\nL\'application se ferme ensuite.';

  @override
  String get pvDeleteChatsBody =>
      'Supprime de ce téléphone l\'historique des discussions et les messages en attente de chaque radio. Les messages déjà envoyés sur le maillage ne sont pas concernés. Cette action est irréversible.\n\nL\'application se ferme ensuite.';

  @override
  String get pvDelete => 'Supprimer';

  @override
  String pvDeleteFailed(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String get pvDeleted => 'Supprimé';

  @override
  String get pvDeletedBody =>
      'NOTORYX Connect va se fermer pour que rien de ce qui reste en mémoire ne soit réenregistré.';

  @override
  String get pvCloseApp => 'Fermer l\'application';

  @override
  String get pvTitle => 'Confidentialité et données';

  @override
  String get pdTitle => 'Ce qui quitte ce téléphone';

  @override
  String get pdEntrySub =>
      'Tout ce que l’app peut envoyer, où ça va et ce qui est activé';

  @override
  String get pdIntro =>
      'Tout ce que NOTORYX Connect peut envoyer hors de ce téléphone, où ça va et si c’est activé maintenant. Désactivez-le ici ou gardez-le pour quand vous en avez besoin.';

  @override
  String pdSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments sont activés pour l’envoi.',
      one: '1 élément est activé pour l’envoi.',
      zero: 'Rien n’est activé pour l’envoi.',
    );
    return '$_temp0';
  }

  @override
  String get pdInternet => 'Par Internet';

  @override
  String get pdMesh => 'Par le maillage';

  @override
  String get pdOtherApps => 'Vers d’autres apps de ce téléphone';

  @override
  String get pdOn => 'Activé';

  @override
  String get pdOff => 'Désactivé';

  @override
  String get pdWhenAsked => 'Seulement quand vous l’utilisez';

  @override
  String get pdMapTiles => 'Images de carte';

  @override
  String get pdMapTilesSub =>
      'Téléchargées depuis OpenStreetMap ou OpenTopoMap quand vous regardez une nouvelle zone. Ils voient cette zone et votre adresse IP. Les zones vues restent sur le téléphone pour un usage hors ligne.';

  @override
  String get pdPlaceSearch => 'Recherche en ligne';

  @override
  String get pdPlaceSearchSub =>
      'Quand vous appuyez sur Recherche en ligne sur la carte, le texte recherché va à Nominatim d’OpenStreetMap.';

  @override
  String get pdTerrain => 'Vérifier le relief';

  @override
  String get pdTerrainSub =>
      'Quand vous vérifiez la ligne de vue, les deux positions vont au service d’altitude Open-Meteo.';

  @override
  String get pdTrails => 'Téléchargement de sentiers';

  @override
  String get pdTrailsSub =>
      'Quand vous téléchargez des sentiers, la zone de la carte va au service Overpass.';

  @override
  String get pdLinkPreviewsSub =>
      'Ouvre les liens des messages pour afficher un titre. Le site voit votre adresse IP.';

  @override
  String get pdMqtt => 'Proxy MQTT';

  @override
  String get pdMqttSub =>
      'Fait passer le trafic MQTT de votre radio par la connexion Internet de ce téléphone, vers le serveur réglé sur la radio.';

  @override
  String get pdModeration => 'Modération';

  @override
  String get pdModerationSub =>
      'Télécharge la liste des expéditeurs signalés. Un signalement n’est envoyé que si vous en déposez un.';

  @override
  String get pdWebhooks => 'Adresses web des automatisations';

  @override
  String get pdWebhooksSub =>
      'Les automatisations que vous créez avec une adresse web y envoient leurs détails quand elles s’exécutent.';

  @override
  String get pdLocation => 'Partager ma position';

  @override
  String get pdLocationSub =>
      'La position de votre téléphone va à votre radio, qui la partage sur le maillage.';

  @override
  String get pdTak => 'Pont ATAK';

  @override
  String get pdTakSub =>
      'Envoie les positions et messages du maillage à ATAK sur ce téléphone. Rien ne va sur Internet.';

  @override
  String get pdSms => 'Relais SMS';

  @override
  String get pdSmsSub =>
      'Transfère les messages du maillage par SMS aux contacts que vous autorisez.';

  @override
  String get pdNeverSent =>
      'Jamais envoyés par l’app : historique des discussions, clés, sauvegardes et rapport d’assistance. Ils ne sortent que si vous les partagez vous-même.';

  @override
  String get pvIntro =>
      'NOTORYX Connect n\'a ni compte, ni statistiques, ni publicités, ni serveurs propres. Tout ce qu\'il conserve reste dans le stockage privé de l\'application sur votre téléphone et est supprimé si vous la désinstallez.';

  @override
  String get pvAppLock => 'Verrouillage de l\'application';

  @override
  String get pvAppLockSub =>
      'Demander votre empreinte, votre visage ou le verrouillage de l\'écran à l\'ouverture de l\'application, et après une minute d\'absence. Il sera aussi nécessaire pour accéder au SOS. La radio reste connectée.';

  @override
  String get pvAppLockNone =>
      'Définissez un verrouillage de l\'écran sur ce téléphone pour utiliser le verrouillage de l\'application.';

  @override
  String get pvEncrypt => 'Chiffrer l\'historique des discussions';

  @override
  String get pvEncryptSub =>
      'Brouille les messages enregistrés avec une clé conservée dans le stockage sécurisé de ce téléphone. Si cette clé est perdue, par exemple après un passage à un nouveau téléphone, l\'historique enregistré devient illisible. Exportez d\'abord ce dont vous avez besoin.';

  @override
  String get pvStored => 'Stocké sur ce téléphone';

  @override
  String get pvSent => 'Envoyé hors de ce téléphone';

  @override
  String get pvDeleteChats => 'Supprimer l\'historique des discussions';

  @override
  String get pvDeleteAll => 'Supprimer toutes les données du téléphone';

  @override
  String pbFailed(String error) {
    return 'Échec de l\'opération : $error';
  }

  @override
  String get pbShortPassword =>
      'Utilisez au moins 12 caractères pour le mot de passe de sauvegarde.';

  @override
  String get pbCreated =>
      'Sauvegarde créée. Enregistrez le fichier ailleurs que sur ce téléphone. Gardez le mot de passe à part ; il ne peut pas être récupéré.';

  @override
  String get pbDisconnectFirst =>
      'Déconnectez la radio avant de restaurer les données du téléphone.';

  @override
  String get pbReplaceQ => 'Remplacer toutes les données du téléphone ?';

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
    return 'Sauvegarde créée le $date par la version $version.\n\nElle contient l\'historique des discussions de $_temp0 ($messages messages) et $items éléments enregistrés au total.\n\nTout ce que NOTORYX Connect stocke sur ce téléphone (discussions, files hors ligne, NodeVault, points de passage, registres de terrain et réglages) est remplacé. Les réglages de la radio ne changent pas. L\'application se ferme à la fin de la restauration ; rouvrez-la pour continuer.';
  }

  @override
  String get pbReplace => 'Remplacer les données du téléphone';

  @override
  String get pbRestored => 'Restauration terminée';

  @override
  String get pbRestoredBody =>
      'NOTORYX Connect va se fermer pour que rien de ce qui reste en mémoire n\'écrase les données restaurées. Rouvrez-le pour continuer.';

  @override
  String get pbTitle => 'Sauvegarde des données du téléphone';

  @override
  String get pbIntro =>
      'Sauvegarde tout ce que NOTORYX Connect stocke sur ce téléphone : historique des discussions et files hors ligne de chaque radio, favoris et notes NodeVault, points de passage, registres de terrain et réglages de l\'application. Utilisez-la pour passer à un nouveau téléphone. Le fichier est chiffré avec votre mot de passe. Les réglages de la radio ont leur propre sauvegarde.';

  @override
  String get pbPassword =>
      'Mot de passe de sauvegarde (au moins 12 caractères)';

  @override
  String get pbCreate => 'Créer un fichier de sauvegarde';

  @override
  String get pbSaveToPhone => 'Enregistrer la sauvegarde sur le téléphone';

  @override
  String get pbShareBackup => 'Partager le fichier de sauvegarde';

  @override
  String get pbSaved =>
      'Sauvegarde enregistrée. Pour passer à un nouveau téléphone, copiez aussi le fichier ailleurs. Gardez le mot de passe à part ; il ne peut pas être récupéré.';

  @override
  String get rbPasteFirst =>
      'Collez d\'abord la sauvegarde chiffrée enregistrée dans le champ.';

  @override
  String get pbShowPassword => 'Afficher le mot de passe';

  @override
  String get pbHidePassword => 'Masquer le mot de passe';

  @override
  String get pbConfirmPassword =>
      'Retapez le mot de passe (nouvelles sauvegardes seulement)';

  @override
  String get pbMismatch =>
      'Les deux mots de passe ne correspondent pas. Retapez-les ; la sauvegarde ne s\'ouvre qu\'avec le mot de passe exact.';

  @override
  String get pbVerifyFailed =>
      'La nouvelle sauvegarde ne s\'est pas ouverte avec ce mot de passe, elle n\'a donc pas été enregistrée. Réessayez.';

  @override
  String get pbVerified =>
      'Vérifié : ce fichier s\'ouvre avec votre mot de passe.';

  @override
  String get pbWrongPassword =>
      'Ce mot de passe n\'ouvre pas cette sauvegarde. Vérifiez les majuscules, les espaces et les caractères semblables (0 et O, 1 et l), puis réessayez. Le fichier de sauvegarde n\'a pas changé.';

  @override
  String get pbRestore => 'Restaurer depuis un fichier';

  @override
  String get rbFailed =>
      'Échec de l\'opération. Si une restauration avait commencé, les réglages peuvent être partiellement modifiés. Reconnectez-vous et vérifiez la radio avant de réessayer.';

  @override
  String get rbReady =>
      'Sauvegarde chiffrée prête. Copiez-la et enregistrez-la dans un fichier texte. Gardez le mot de passe à part ; il ne peut pas être récupéré.';

  @override
  String get rbReplaceQ => 'Remplacer les réglages de la radio ?';

  @override
  String rbSummary(
    String source,
    String firmware,
    String date,
    String target,
    int configs,
    int modules,
  ) {
    return 'Sauvegarde de la radio $source (firmware $firmware), créée le $date.\n\nCible : $target. Remplace les noms du propriétaire, les 8 emplacements de canal avec leurs clés secrètes, $configs sections de configuration et $modules modules. Les clés d\'identité/sécurité de l\'appareil, les identifiants de session, les discussions du téléphone et les cartes ne sont pas restaurés (utilisez la sauvegarde des données du téléphone pour cela).\n\nSauvegardez d\'abord la cible. La radio peut redémarrer ou perdre la connexion au maillage. Une écriture sur la radio ne garantit pas de retour en arrière après une coupure de courant ou de connexion.';
  }

  @override
  String get rbReplace => 'Remplacer les réglages';

  @override
  String get rbRadioChanged => 'La radio connectée a changé.';

  @override
  String get rbRestored =>
      'Restauration terminée. La relecture de la radio correspond à la sauvegarde.';

  @override
  String get rbTitle => 'Sauvegarde chiffrée de la radio';

  @override
  String get rbIntro =>
      'Sauvegarde la configuration et les modules actuels signalés par le firmware, tous les emplacements de canal et les noms du propriétaire. Les clés de canal et les identifiants réseau/module sont chiffrés par mot de passe. Les clés d\'identité de l\'appareil et les identifiants de session sont exclus.';

  @override
  String get rbCreate => 'Créer une sauvegarde chiffrée';

  @override
  String get rbText => 'Texte de la sauvegarde chiffrée';

  @override
  String get rbTextHint =>
      'Collez une sauvegarde chiffrée enregistrée pour la restaurer';

  @override
  String get rbCopied =>
      'Sauvegarde chiffrée copiée. Enregistrez-la dans un fichier texte.';

  @override
  String get rbCopy => 'Copier la sauvegarde chiffrée';

  @override
  String get rbReview => 'Vérifier et restaurer';

  @override
  String get raPower => 'Alimentation';

  @override
  String get raDisplay => 'Affichage';

  @override
  String get raLoraQ => 'Modifier les réglages LoRa à distance ?';

  @override
  String get raLoraBody =>
      'Si le nœud se retrouve sur une région, un préréglage ou une fréquence différents du reste du maillage, il devient injoignable et quelqu\'un devra le réparer sur place.';

  @override
  String get raSaveAnyway => 'Enregistrer quand même';

  @override
  String raSent(String section) {
    return 'Réglages $section envoyés. Le nœud peut redémarrer pour les appliquer.';
  }

  @override
  String get raNameSent => 'Nom envoyé au nœud.';

  @override
  String raRestartQ(String name) {
    return 'Redémarrer $name ?';
  }

  @override
  String get raRestartBody =>
      'Le nœud quitte brièvement le maillage pendant son redémarrage.';

  @override
  String get raRestart => 'Redémarrer';

  @override
  String get raRestartRequested => 'Redémarrage demandé.';

  @override
  String get raDiscardQ => 'Abandonner les modifications ?';

  @override
  String get raDiscardBody =>
      'Vos modifications n\'ont pas été envoyées au nœud.';

  @override
  String get raDiscard => 'Abandonner';

  @override
  String get raTitle => 'Administration à distance';

  @override
  String get raIntro =>
      'Modifiez les réglages de ce nœud par le maillage. Chaque demande utilise du temps d\'antenne et peut prendre jusqu\'à une minute.';

  @override
  String get raUnavailable =>
      'L\'administration à distance n\'est pas disponible';

  @override
  String get raWaiting => 'En attente du nœud';

  @override
  String get raAccess => 'Accès';

  @override
  String get raAccessHint =>
      'Demandez ses informations au nœud. S\'il répond, votre radio a le droit de le gérer.';

  @override
  String get raCheckAccess => 'Vérifier l\'accès';

  @override
  String get raAccessConfirmed => 'Accès confirmé';

  @override
  String raFirmware(String version, String role) {
    return 'Firmware $version · $role';
  }

  @override
  String get raUnknown => 'inconnu';

  @override
  String get raNoName => 'Sans nom';

  @override
  String raShortName(String name) {
    return 'Nom court $name';
  }

  @override
  String get raRename => 'Renommer';

  @override
  String get raRestartNode => 'Redémarrer le nœud';

  @override
  String get raSettings => 'Réglages';

  @override
  String get raLoraWarning =>
      'Un mauvais réglage LoRa peut couper ce nœud du maillage. Ne le modifiez que si vous pouvez accéder au nœud sur place.';

  @override
  String raSend(String section) {
    return 'Envoyer les réglages $section';
  }

  @override
  String get raUndo => 'Annuler';

  @override
  String get raKeyTitle => 'La clé d\'administration de votre radio';

  @override
  String raKeyBody(String name) {
    return 'Avant que $name accepte des modifications, son propriétaire ajoute cette clé dans Réglages de la radio → Sécurité → Clé d\'administration, depuis n\'importe quelle application Meshtastic.';
  }

  @override
  String get raNoKey => 'Votre radio n\'a pas encore indiqué sa clé.';

  @override
  String get raCopyKey => 'Copier la clé d\'administration';

  @override
  String get raKeyCopied => 'Clé d\'administration copiée.';

  @override
  String get raRenameTitle => 'Renommer le nœud';

  @override
  String get raSendButton => 'Envoyer';

  @override
  String get frSaluteTitle => 'Rapport SALUTE';

  @override
  String get frNineTitle => 'Évacuation médicale 9-Line';

  @override
  String get frSaluteS => 'Taille';

  @override
  String get frSaluteSHint => 'Combien de personnes ou de véhicules';

  @override
  String get frSaluteA => 'Activité';

  @override
  String get frSaluteAHint => 'Ce qu\'ils font';

  @override
  String get frSaluteL => 'Lieu';

  @override
  String get frSaluteLHint => 'Où ils se trouvent';

  @override
  String get frSaluteU => 'Unité';

  @override
  String get frSaluteUHint => 'Qui ils sont, tenue ou insignes';

  @override
  String get frSaluteT => 'Heure';

  @override
  String get frSaluteTHint => 'Quand vous les avez vus';

  @override
  String get frSaluteE => 'Équipement';

  @override
  String get frSaluteEHint => 'Ce qu\'ils ont avec eux';

  @override
  String get frNine1 => 'Lieu de récupération';

  @override
  String get frNine1Hint => 'Coordonnées ou point de repère';

  @override
  String get frNine2 => 'Fréquence radio et indicatif';

  @override
  String get frNine2Hint => 'Comment vous joindre';

  @override
  String get frNine3 => 'Patients par urgence';

  @override
  String get frNine3Hint => 'Par exemple 1 urgent, 2 routine';

  @override
  String get frNine4 => 'Équipement spécial';

  @override
  String get frNine4Hint => 'Aucun, treuil, désincarcération, respirateur';

  @override
  String get frNine5 => 'Patients par type';

  @override
  String get frNine5Hint => 'Brancard ou valide';

  @override
  String get frNine6 => 'Sécurité au point de récupération';

  @override
  String get frNine6Hint => 'Aucune menace, possible, ou escorte armée';

  @override
  String get frNine7 => 'Comment le site est balisé';

  @override
  String get frNine7Hint => 'Panneau, fumée, lumière ou rien';

  @override
  String get frNine8 => 'État des patients';

  @override
  String get frNine8Hint => 'Qui sont les patients';

  @override
  String get frNine9 => 'Dangers et terrain';

  @override
  String get frNine9Hint => 'Pente, câbles, contamination';

  @override
  String get svcConnectToCheckIn => 'Connectez une radio pour vous signaler.';

  @override
  String get svcChooseContacts => 'Choisissez d\'abord des contacts de sortie.';

  @override
  String get svcConnectToSos => 'Connectez une radio pour envoyer un SOS.';

  @override
  String get svcChooseSosTargets =>
      'Choisissez d\'abord des contacts de sortie ou un canal SOS.';

  @override
  String svcFirmwareUnsupported(String version, String minimum, String url) {
    return 'Votre radio utilise le firmware $version. NOTORYX Connect a besoin de la version $minimum ou plus récente pour modifier les réglages de la radio, donc les réglages sont en lecture seule. Les messages fonctionnent toujours. Mettez à jour sur $url.';
  }

  @override
  String svcFirmwareOutdated(String version, String recommended, String url) {
    return 'Votre radio utilise le firmware $version. Passer à la version $recommended ou plus récente sur $url active de nouvelles fonctions comme les mesures de capteurs et la vérification des clés de sécurité.';
  }

  @override
  String get svcToday => 'Aujourd\'hui';

  @override
  String get svcYesterday => 'Hier';

  @override
  String get svcLowBatteryOwn => 'La batterie de votre radio est faible';

  @override
  String svcLowBattery(String name) {
    return 'Batterie faible pour $name';
  }

  @override
  String svcLowBatteryOwnBody(int level) {
    return 'Votre radio indique $level % de batterie.';
  }

  @override
  String svcLowBatteryBody(String name, int level) {
    return '$name indique $level % de batterie.';
  }

  @override
  String svcNewNode(String name) {
    return 'Nouveau nœud : $name';
  }

  @override
  String svcNewNodeBody(String name) {
    return 'Votre radio a entendu $name pour la première fois.';
  }

  @override
  String get svcMeshQuieter => 'Le maillage est devenu plus calme';

  @override
  String svcMeshQuieterBody(int active, int peak) {
    return '$active nœuds entendus dans la dernière heure, contre $peak auparavant. Un relais est peut-être en panne, ou vous êtes peut-être hors de portée.';
  }

  @override
  String svcQuiet(String name) {
    return '$name est devenu silencieux';
  }

  @override
  String svcQuietBody(String time) {
    return 'Pas entendu depuis $time.';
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
  String get svcReply => 'Répondre';

  @override
  String get svcDirectChannel => 'Messages directs';

  @override
  String get svcDirectChannelSub =>
      'Messages qui vous sont envoyés sur le maillage.';

  @override
  String get svcChannelChannel => 'Messages de canal';

  @override
  String get svcChannelChannelSub => 'Messages sur vos canaux du maillage.';

  @override
  String get svcFieldChannel => 'Alertes de terrain';

  @override
  String get svcFieldChannelSub =>
      'Batterie faible, nouveaux nœuds et favoris devenus silencieux.';

  @override
  String svcFromChannel(String sender, int channel) {
    return '$sender • canal $channel';
  }

  @override
  String mapHeatSummary(int strong, int fair, int weak, int readings) {
    return 'Carte de couverture : $strong zones fortes, $fair moyennes, $weak faibles, d\'après $readings mesures.';
  }

  @override
  String get nrTitle => 'Passer à une nouvelle radio';

  @override
  String nrSub(int done, int total) {
    return '$done sur $total terminés';
  }

  @override
  String get nrStep1 =>
      'Avec l\'ancienne radio connectée, créez ici une sauvegarde chiffrée et enregistrez le texte en lieu sûr.';

  @override
  String get nrStep2 =>
      'Notez la région et le préréglage du modem de l\'ancienne radio (Réglages de la radio → LoRa).';

  @override
  String get nrStep3 =>
      'Mettez à jour le firmware de la nouvelle radio vers la même version ou une plus récente.';

  @override
  String get nrStep4 =>
      'Connectez la nouvelle radio et réglez sa région avant tout le reste, pour qu\'elle puisse émettre.';

  @override
  String get nrStep5 =>
      'Collez la sauvegarde, vérifiez-la et restaurez-la. Utilisez le même mot de passe.';

  @override
  String get nrStep6 =>
      'Vérifiez les canaux : les noms et les clés doivent correspondre, et envoyez un message de test à quelqu\'un sur chaque canal.';

  @override
  String get nrStep7 =>
      'La nouvelle radio a son propre ID de nœud et sa propre clé de sécurité. Prévenez vos contacts et ajoutez-la de nouveau comme administrateur sur les nœuds que vous gérez à distance.';

  @override
  String get nrReset => 'Recommencer';

  @override
  String get cpLabel => 'Position partagée sur ce canal';

  @override
  String get cpHelp =>
      'La précision de la position de votre radio quand elle est envoyée sur ce canal. Les autres canaux gardent leur propre réglage.';

  @override
  String get cpNotSet => 'Non défini : le firmware décide';

  @override
  String get cpNone => 'Ne pas partager la position';

  @override
  String get cpExact => 'Position exacte';

  @override
  String cpWithin(String distance) {
    return 'À environ $distance près';
  }

  @override
  String get rdBattery => 'Batterie de la radio';

  @override
  String get rdNotReported => 'Pas encore indiqué.';

  @override
  String get rdExternal => 'Sur alimentation externe.';

  @override
  String rdChargeNow(int level) {
    return '$level %. Chargez la radio avant de partir.';
  }

  @override
  String rdChargeSoon(int level) {
    return '$level %. Pensez à la charger ou à emporter une batterie externe.';
  }

  @override
  String rdLevel(int level) {
    return '$level %.';
  }

  @override
  String get rdFirmware => 'Firmware';

  @override
  String get rdConnectToCheck => 'Connectez votre radio pour vérifier.';

  @override
  String get rdTooOld => 'Trop ancien.';

  @override
  String get rdUpdateRecommended => 'Mise à jour conseillée.';

  @override
  String get rdVersionUnknown => 'Version non indiquée.';

  @override
  String get rdSupported => 'Pris en charge.';

  @override
  String get rdChannels => 'Canaux';

  @override
  String get rdNoChannels => 'Aucun canal sur cette radio.';

  @override
  String rdSosChannelGone(int channel) {
    return 'Le canal SOS $channel n\'existe plus. Choisissez-en un autre dans votre plan de sortie.';
  }

  @override
  String rdChannelsSet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canaux configurés.',
      one: '$count canal configuré.',
    );
    return '$_temp0';
  }

  @override
  String get rdContacts => 'Contacts de sortie';

  @override
  String get rdChooseContacts =>
      'Choisissez qui reçoit vos signalements et votre SOS.';

  @override
  String rdNoRoute(String names) {
    return 'Aucune route vers $names.';
  }

  @override
  String rdNotHeard(String names) {
    return 'Pas entendus depuis 2 heures : $names. Lancez un test de route ou vérifiez qu\'ils sont allumés.';
  }

  @override
  String rdAllHeard(int count) {
    return 'Les $count ont été entendus récemment.';
  }

  @override
  String get rdPosition => 'Position';

  @override
  String get rdRecentPosition => 'Votre radio a une position récente.';

  @override
  String get rdWaitingPhone =>
      'En attente d\'une position de ce téléphone. Vérifiez que la localisation est activée.';

  @override
  String get rdNoPosition =>
      'Pas de position récente, donc les autres ne voient pas où vous êtes. Activez le GPS de la radio ou partagez la position de ce téléphone.';

  @override
  String get rdBackground => 'Arrière-plan';

  @override
  String get rdBackgroundRestricted =>
      'L\'optimisation de la batterie peut couper la liaison écran éteint. Réglez NOTORYX Connect sur « Sans restriction ».';

  @override
  String get rdBackgroundOk =>
      'L\'application peut rester connectée écran éteint.';

  @override
  String get rdCouldntCheck => 'Vérification impossible.';

  @override
  String get rpTitle => 'Vérification avant départ';

  @override
  String get rpReady => 'Prêt à partir';

  @override
  String get rpCheck => 'Vérifiez ces points avant de partir';

  @override
  String get rpNotReady => 'Pas encore prêt';

  @override
  String get rpNeedRadio => 'Certaines vérifications nécessitent votre radio';

  @override
  String get rpNotReceived =>
      'Envoyé ou en attente ne veut pas dire reçu. Convenez d\'un plan de secours.';

  @override
  String get rpTestRoute => 'Tester une route';

  @override
  String get rpTestHint =>
      'Envoie une demande de route à ce contact. À utiliser avec modération sur les maillages chargés.';

  @override
  String get rpRouteFound => 'Route trouvée';

  @override
  String get rpNoRoute => 'Aucune route trouvée';

  @override
  String get rpNotTested => 'Non testé';

  @override
  String get rpTest => 'Tester';

  @override
  String get rpStatusReady => 'Prêt';

  @override
  String get rpStatusCheck => 'À vérifier';

  @override
  String get rpStatusFix => 'À corriger d\'abord';

  @override
  String get rpStatusUnknown => 'Inconnu';

  @override
  String get cdFixBluetooth => 'Activer le Bluetooth';

  @override
  String get cdFixPermission => 'Autoriser l\'accès Bluetooth';

  @override
  String get cdFixBattery => 'Ouvrir les réglages de batterie';

  @override
  String get cdFixRetry => 'Réessayer';

  @override
  String get cdFixScan => 'Rechercher des radios';

  @override
  String get cdFixFirmware => 'Comment mettre à jour';

  @override
  String get cdTheRadio => 'la radio';

  @override
  String get cdYourRadio => 'votre radio';

  @override
  String get cdBluetoothOffDetail =>
      'Le Bluetooth est désactivé. Activez-le et l\'application se reconnecte toute seule.';

  @override
  String get cdPermissionDetail =>
      'L\'application n\'a pas le droit d\'utiliser le Bluetooth. Autorisez « Appareils à proximité » quand on vous le demande, ou dans Paramètres Android → Applications → NOTORYX Connect → Autorisations.';

  @override
  String cdPairedDetail(String name) {
    return '$name est peut-être connectée à un autre téléphone ou une autre application. Une radio ne parle qu\'à un téléphone à la fois : fermez l\'autre application ou désactivez le Bluetooth de l\'autre téléphone, puis réessayez. Si l\'échec persiste, oubliez la radio dans les réglages Bluetooth d\'Android et associez-la de nouveau.';
  }

  @override
  String cdTimeoutDetail(String name) {
    return '$name n\'a pas répondu à temps. Rapprochez-vous, vérifiez qu\'elle est allumée ou redémarrez-la, puis réessayez.';
  }

  @override
  String get cdNetworkDetail =>
      'Impossible de joindre la radio par le réseau. Vérifiez que le téléphone et la radio sont sur le même Wi-Fi, et que l\'adresse et le port (généralement 4403) sont corrects.';

  @override
  String get cdUsbDetail =>
      'La liaison USB a échoué. Débranchez et rebranchez le câble, et autorisez l\'accès USB quand Android le demande.';

  @override
  String cdGaveUpDetail(String name) {
    return 'La liaison a été coupée et la reconnexion n\'a pas fonctionné. Vérifiez que $name est allumée et à portée, puis réessayez.';
  }

  @override
  String get cdNotMeshtasticDetail =>
      'L\'appareil a répondu mais ne ressemble pas à une radio Meshtastic, ou son firmware est trop ancien.';

  @override
  String get cdUnknownProblem => 'Problème inconnu.';

  @override
  String get cdBluetooth => 'Bluetooth';

  @override
  String get cdOn => 'Activé.';

  @override
  String get cdBluetoothOff => 'Le Bluetooth est désactivé.';

  @override
  String get cdCouldntCheck => 'Vérification impossible.';

  @override
  String get cdAccess => 'Accès Bluetooth';

  @override
  String get cdAllowed => 'Autorisé.';

  @override
  String get cdNotAllowed =>
      'L\'application n\'a pas le droit de trouver les radios et de s\'y connecter.';

  @override
  String get cdLink => 'Liaison radio';

  @override
  String cdConnectedTo(String name) {
    return 'Connecté à $name.';
  }

  @override
  String cdConnectingTo(String name) {
    return 'Connexion à $name…';
  }

  @override
  String get cdNoneFound =>
      'Aucune radio trouvée. Vérifiez que la radio est allumée et à quelques mètres, que le Bluetooth est activé dans ses réglages et qu\'elle n\'est pas connectée à un autre téléphone.';

  @override
  String get cdNotConnected => 'Non connecté.';

  @override
  String get cdBackground => 'Arrière-plan';

  @override
  String get cdBatteryOptimised =>
      'L\'optimisation de la batterie peut couper la liaison radio écran éteint. Réglez NOTORYX Connect sur « Sans restriction ».';

  @override
  String get cdBackgroundOk => 'La liaison peut rester ouverte écran éteint.';

  @override
  String get cdFirmware => 'Firmware';

  @override
  String get cdFirmwareTooOld => 'Firmware trop ancien.';

  @override
  String get cdSupported => 'Pris en charge.';

  @override
  String get cpFlasherCopied =>
      'flasher.meshtastic.org copié. Ouvrez-le sur un ordinateur avec la radio branchée.';

  @override
  String cpFixFailed(String error) {
    return 'Cela n\'a pas fonctionné : $error';
  }

  @override
  String get cpReportCopied =>
      'Rapport copié. Il ne contient que des détails de connexion : ni messages, ni clés, ni positions.';

  @override
  String get cpTitle => 'Diagnostic de connexion';

  @override
  String get cpChecking => 'Vérification…';

  @override
  String get cpNoProblems => 'Aucun problème trouvé';

  @override
  String cpProblems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problèmes trouvés',
      one: '1 problème trouvé',
    );
    return '$_temp0';
  }

  @override
  String get cpStillFails =>
      'Si la radio ne se connecte toujours pas, copiez le rapport ci-dessous et partagez-le.';

  @override
  String get cpFixFirst =>
      'Corrigez le premier problème, puis vérifiez à nouveau.';

  @override
  String get cpCheckAgain => 'Vérifier à nouveau';

  @override
  String get cpCopyReport => 'Copier le rapport';

  @override
  String get cpRecentEvents => 'Événements de connexion récents';

  @override
  String get cpNoEvents =>
      'Rien pour l\'instant. Les événements apparaissent ici au fil de la connexion.';

  @override
  String get cpOk => 'OK';

  @override
  String get cpProblem => 'Problème';

  @override
  String get cpUnknown => 'Inconnu';

  @override
  String get sntTitle => 'Modération communautaire';

  @override
  String get sntToolSubtitle =>
      'Signaler le spam aux modérateurs NOTORYX et voir les nœuds signalés';

  @override
  String get sntIntro =>
      'Les signalements vont aux modérateurs NOTORYX, qui les examinent un par un à la main. Les bannissements approuvés reviennent sous forme de liste indicative : les nœuds signalés reçoivent une étiquette, et rien n\'est bloqué sur le maillage.';

  @override
  String get sntEnable => 'Utiliser la modération communautaire';

  @override
  String get sntEnableSub =>
      'Désactivée par défaut. Tant qu\'elle l\'est, NOTORYX ne contacte jamais le service de modération.';

  @override
  String get sntHide => 'Masquer les messages des expéditeurs signalés';

  @override
  String get sntHideSub =>
      'Messages de canal uniquement. Vous pouvez le désactiver à tout moment.';

  @override
  String sntSynced(String time) {
    return 'Liste de bannissement mise à jour $time';
  }

  @override
  String get sntNeverSynced => 'Liste de bannissement pas encore téléchargée';

  @override
  String sntFlaggedCount(int count) {
    return 'Nœuds signalés : $count';
  }

  @override
  String sntQueued(int count) {
    return 'Signalements en attente d\'envoi : $count';
  }

  @override
  String get sntRefresh => 'Mettre à jour maintenant';

  @override
  String get sntYourNode => 'Votre nœud';

  @override
  String get sntYourNodeClear => 'Votre nœud n\'est pas signalé.';

  @override
  String sntYourNodeFlagged(String caseRef) {
    return 'Votre nœud est signalé (dossier $caseRef). S\'il s\'agit d\'une erreur, vous pouvez faire appel.';
  }

  @override
  String get sntYourNodeUnknown =>
      'Connectez une radio pour vérifier votre nœud.';

  @override
  String get sntAppealPending => 'Votre appel est en cours d\'examen.';

  @override
  String get sntAppeal => 'Faire appel';

  @override
  String get sntAppealOther => 'Faire appel d\'un dossier par son numéro';

  @override
  String get sntYourReports => 'Vos signalements récents';

  @override
  String get sntStateReview => 'En cours d\'examen par les modérateurs';

  @override
  String get sntStateClosed => 'Clôturé par les modérateurs';

  @override
  String get sntReport => 'Signaler aux modérateurs';

  @override
  String sntReportTitle(String name) {
    return 'Signaler $name';
  }

  @override
  String get sntReasonSpam => 'Spam ou publicité';

  @override
  String get sntReasonFlooding => 'Saturation du maillage';

  @override
  String get sntReasonAbuse => 'Harcèlement ou abus';

  @override
  String get sntReasonImpersonation => 'Usurpation d\'identité';

  @override
  String get sntReasonOther => 'Autre';

  @override
  String get sntNote => 'Détails (facultatif)';

  @override
  String get sntIncludeMessage => 'Inclure ce message';

  @override
  String get sntSends =>
      'Envoie l\'ID et le nom du nœud, votre motif et, si la case est cochée, ce message. Pas votre nom, votre clé ni votre position.';

  @override
  String get sntSend => 'Envoyer le signalement';

  @override
  String sntSent(String caseRef) {
    return 'Signalement envoyé ($caseRef)';
  }

  @override
  String get sntQueuedOne =>
      'Pas de connexion. Le signalement sera envoyé plus tard.';

  @override
  String sntRejected(String message) {
    return 'Signalement refusé : $message';
  }

  @override
  String get sntOffPrompt => 'Activer la modération communautaire ?';

  @override
  String get sntTurnOn => 'Activer';

  @override
  String get sntFlagged => 'Signalé';

  @override
  String sntFlaggedHint(String caseRef) {
    return 'Signalé par les modérateurs NOTORYX (dossier $caseRef). À titre indicatif seulement.';
  }

  @override
  String get sntCaseRef => 'Numéro de dossier (SNT-1234)';

  @override
  String get sntStatement => 'Pourquoi le bannissement devrait-il être levé ?';

  @override
  String get sntContact =>
      'Contact (facultatif, visible des modérateurs seulement)';

  @override
  String get sntAppealSend => 'Envoyer l\'appel';

  @override
  String get sntAppealReceived => 'Appel envoyé. Un modérateur va l\'examiner.';

  @override
  String get sntAppealUnknown => 'Aucun dossier Meshtastic ne porte ce numéro.';

  @override
  String get sntAppealNotOpen =>
      'Ce dossier n\'a pas de bannissement actif, ou un appel est déjà en attente.';

  @override
  String get sntAppealTooMany => 'Trop d\'appels. Réessayez dans une minute.';

  @override
  String get sntFailed =>
      'Impossible de joindre le service de modération. Réessayez plus tard.';

  @override
  String get pvSent7 =>
      'Signalements, appels et vérifications de la liste de bannissement aux modérateurs NOTORYX via sentinel-relay.meshmayhem.org, seulement si vous activez la modération communautaire';

  @override
  String get psTitle => 'Trouver un lieu';

  @override
  String get psHint => 'Nom d\'un nœud, d\'un point de passage ou d\'un lieu';

  @override
  String get psNoLocal =>
      'Aucun nœud ni point de passage ne correspond. Essayez la recherche en ligne.';

  @override
  String get psOnlineNote =>
      'La recherche en ligne envoie ce que vous avez saisi au service Nominatim d\'OpenStreetMap, qui voit aussi votre adresse IP. Elle nécessite un accès à internet.';

  @override
  String get psSearchOnline => 'Rechercher en ligne';

  @override
  String get psTooSoon =>
      'Attendez une seconde avant de relancer une recherche en ligne.';

  @override
  String get psOnlineFailed =>
      'Recherche en ligne impossible. Vérifiez que le téléphone a accès à internet et réessayez.';

  @override
  String get psNoOnline => 'Aucun lieu trouvé en ligne.';

  @override
  String get psAttribution => 'Données de lieux © contributeurs OpenStreetMap';

  @override
  String get psKindNode => 'Nœud';

  @override
  String get psKindWaypoint => 'Point de passage';

  @override
  String get psKindOnline => 'Lieu';

  @override
  String get mapFindPlace => 'Trouver un lieu';

  @override
  String mapFoundPin(String name) {
    return 'Trouvé : $name';
  }

  @override
  String get pvSent8 =>
      'Ce que vous saisissez dans Trouver un lieu, au service Nominatim d\'OpenStreetMap, seulement quand vous touchez Rechercher en ligne ; il voit votre adresse IP';

  @override
  String get takReceiveTitle => 'Depuis ATAK';

  @override
  String get takReceiveIntro =>
      'Affiche sur la carte de cette application les marqueurs que partage ATAK sur ce téléphone, comme les membres de l\'équipe et les points de la carte. Ils restent sur ce téléphone et ne sont jamais envoyés sur le maillage.';

  @override
  String get takReceiveSwitch => 'Afficher les marqueurs ATAK sur la carte';

  @override
  String get takReceivePort => 'Port UDP d\'écoute';

  @override
  String takReceiveStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count marqueurs affichés',
      one: '$count marqueur affiché',
      zero: 'À l\'écoute. Aucun marqueur pour l\'instant.',
    );
    return '$_temp0';
  }

  @override
  String takReceiveProblem(String error) {
    return 'Écoute impossible : $error';
  }

  @override
  String get takReceiveHowTo =>
      'Dans ATAK, ouvrez Settings, puis Network Preferences, puis Manage Outputs, et ajoutez une sortie UDP vers 127.0.0.1 sur ce port. Les marqueurs disparaissent quand ATAK les indique comme périmés.';

  @override
  String get takLanReceiveIntro =>
      'Affiche les marqueurs qu\'ATAK partage via multicast sur le réseau Wi-Fi local, comme les membres de l\'équipe et les points de carte.';

  @override
  String get takLanReceiveHowTo =>
      'Dans ATAK, ouvrez Settings, puis Network Preferences, puis Manage Outputs, et ajoutez une sortie UDP Multicast vers le groupe 239.2.3.1 sur ce port. Le port 6969 est le port multicast SA standard d\'ATAK. Les marqueurs disparaissent quand ATAK les indique comme périmés.';

  @override
  String get takClear => 'Effacer les marqueurs';

  @override
  String get takFriendly => 'Ami';

  @override
  String get takHostile => 'Hostile';

  @override
  String get takNeutral => 'Neutre';

  @override
  String get takUnknown => 'Inconnu';

  @override
  String get takPoint => 'Point de la carte';

  @override
  String mapTakPin(String kind, String callsign) {
    return 'ATAK $kind : $callsign';
  }

  @override
  String mapTakUpdated(String time, String stale) {
    return 'Depuis ATAK, mis à jour à $time. Affiché jusqu\'à $stale.';
  }

  @override
  String get takSamePort =>
      'Utilisez un port différent de celui où les positions sont envoyées.';

  @override
  String get nodesFavoritesOnly => 'Favoris uniquement';

  @override
  String get nodesNoFavorites => 'Aucun favori pour l\'instant';

  @override
  String get nodesNoFavoritesHint =>
      'Ouvrez un nœud et touchez son étoile pour lui faire confiance. Favoris uniquement n\'affichera alors que les personnes de confiance.';

  @override
  String get mapShowAllNodes => 'Afficher tous les nœuds';

  @override
  String get topologyTitle => 'Schéma du réseau';

  @override
  String get topologyEmpty =>
      'Rien à dessiner pour l\'instant. Les nœuds apparaissent dès que votre radio connaît leur nombre de sauts, ou qu\'un nœud envoie Neighbor Info.';

  @override
  String get topologyHint =>
      'Votre radio est au centre et chaque anneau est un saut de plus. Les lignes sont les liens des rapports Neighbor Info (plus épais = meilleur signal) et les nœuds entendus directement. Touchez un point pour ouvrir le nœud.';

  @override
  String get topologyNoReports =>
      'Pas encore de rapports Neighbor Info : seuls les nœuds entendus directement ont des lignes. Activez le module Neighbor Info sur vos radios pour voir plus de liens.';

  @override
  String topologyRing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'À $count sauts',
      one: 'À 1 saut',
      zero: 'Entendus directement',
    );
    return '$_temp0';
  }

  @override
  String topologyLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liens',
      one: '1 lien',
    );
    return '$_temp0';
  }

  @override
  String topologySemantics(int count, int rings) {
    return 'Schéma du réseau : $count nœuds sur $rings anneaux autour de votre radio.';
  }

  @override
  String get mapRouteWatchTitle => 'Alerte hors itinéraire';

  @override
  String get mapRouteWatchLimit => 'Alerter quand quelqu\'un est à plus de';

  @override
  String get mapRouteWatchWho => 'Surveiller';

  @override
  String get mapRouteWatchHint =>
      'Chaque personne surveillée qui était sur l\'itinéraire alerte une fois en dépassant la limite, puis seulement après y être revenue. L\'alerte continue après l\'expiration des points de l\'itinéraire. Un itinéraire à la fois.';

  @override
  String get mapRouteWatchStart => 'Surveiller';

  @override
  String get mapRouteWatchStop => 'Arrêter';

  @override
  String mapRouteWatching(String name, String distance) {
    return 'Surveillance de $name • alerte au-delà de $distance';
  }

  @override
  String get njTitle => 'Journal des nœuds';

  @override
  String get njToolSub =>
      'Chaque nœud entendu par ce téléphone et son comportement';

  @override
  String get njSubtitle =>
      'Conservé sur ce téléphone pour toutes les radios. Les étiquettes sont des estimations d\'après ce qui a été entendu.';

  @override
  String get njStorageProblem =>
      'Impossible de lire le journal. Les nouvelles entrées sont gardées jusqu\'à la fermeture de l\'app.';

  @override
  String get njEmptyTitle => 'Rien d\'entendu pour l\'instant';

  @override
  String get njEmptyDetail =>
      'Les nœuds apparaissent ici dès qu\'une radio les entend.';

  @override
  String get njSearch => 'Rechercher noms, ID et tags';

  @override
  String get njAll => 'Tous';

  @override
  String njCount(int shown, int total) {
    return '$shown sur $total affichés';
  }

  @override
  String get njNoMatch => 'Aucun nœud ne correspond.';

  @override
  String get njLearning => 'Encore en observation';

  @override
  String njLastHeard(String time) {
    return 'Entendu pour la dernière fois $time';
  }

  @override
  String njFirstHeard(String time) {
    return 'Entendu pour la première fois $time';
  }

  @override
  String njStats(int heard, int days) {
    return 'Entendu $heard fois sur $days jours';
  }

  @override
  String get njSteadyRelay => 'Relais toujours actif';

  @override
  String get njRoamer => 'Itinérant';

  @override
  String get njRegular => 'Visiteur régulier';

  @override
  String get njRarelyHeard => 'Rarement entendu';

  @override
  String get njNewcomer => 'Nouveau venu';

  @override
  String get njGoneQuiet => 'Devenu silencieux';

  @override
  String get njInternetLinked => 'Relié par internet';

  @override
  String get njConfLow => 'Confiance faible';

  @override
  String get njConfMedium => 'Confiance moyenne';

  @override
  String get njConfHigh => 'Confiance élevée';

  @override
  String njEvHoursOnAir(int a, int b) {
    return 'Actif $a des $b dernières heures';
  }

  @override
  String njEvPlacesSpread(int count, String distance) {
    return 'A signalé $count lieux distants jusqu\'à $distance';
  }

  @override
  String njEvStaysPut(String distance) {
    return 'Les positions signalées restent dans un rayon de $distance';
  }

  @override
  String njEvExternalPower(int count) {
    return '$count mises à jour indiquent une alimentation externe';
  }

  @override
  String njEvDaysHeard(int count) {
    return 'Entendu sur $count jours différents';
  }

  @override
  String njEvFewHours(int hours, int days) {
    return 'Entendu seulement $hours heures sur $days jours';
  }

  @override
  String njEvFirstHeard(int hours) {
    return 'Entendu pour la première fois il y a $hours heures';
  }

  @override
  String njEvSilentDays(int days) {
    return 'Silencieux depuis $days jours';
  }

  @override
  String njEvViaInternet(int a, int b) {
    return '$a mises à jour sur $b sont venues par internet';
  }

  @override
  String get njWhy => 'Ce qu\'il fait d\'habitude';

  @override
  String get njNoLabels => 'Pas encore assez d\'écoute pour décrire ce nœud.';

  @override
  String get njTags => 'Tags';

  @override
  String get njAddTag => 'Ajouter un tag';

  @override
  String njAddThisTag(String tag) {
    return 'Ajouter le tag $tag';
  }

  @override
  String njRemoveTag(String tag) {
    return 'Retirer le tag $tag';
  }

  @override
  String get njNotes => 'Notes';

  @override
  String get njNoteHint => 'Tout ce qui mérite d\'être retenu sur ce nœud';

  @override
  String get njSaveNote => 'Enregistrer la note';

  @override
  String get njSaved => 'Enregistré';

  @override
  String get njSaveFailed =>
      'Échec de l\'enregistrement. La modification est gardée jusqu\'à la fermeture de l\'app.';

  @override
  String get drTitle => 'Rejouer la journée';

  @override
  String get drToolSub => 'Revoir où votre équipe est allée un jour donné';

  @override
  String get drSubtitle =>
      'Contacts de sortie et cette radio, conservés 14 jours sur ce téléphone.';

  @override
  String get drEmptyTitle => 'Aucune journée enregistrée';

  @override
  String get drEmptyDetail =>
      'Ajoutez des personnes comme contacts de sortie. Leurs positions seront ensuite gardées par jour.';

  @override
  String get drDay => 'Jour';

  @override
  String get drNoPositions => 'Aucune position ce jour-là.';

  @override
  String get drPlay => 'Lecture';

  @override
  String get drPause => 'Pause';

  @override
  String drAt(String time) {
    return 'À $time';
  }

  @override
  String get drSpeed => 'Vitesse';

  @override
  String drSpeedTimes(int times) {
    return '$times×';
  }

  @override
  String get drWho => 'Équipe à cette heure';

  @override
  String drNotYet(String time) {
    return 'Première position à $time';
  }

  @override
  String drMoving(String time) {
    return 'En déplacement, dernier rapport $time';
  }

  @override
  String drStill(String time) {
    return 'Dernier rapport $time';
  }

  @override
  String drCovered(String distance) {
    return 'Parcouru jusqu\'ici : $distance';
  }

  @override
  String drMapSummary(int count, String time) {
    return 'Carte de $count membres de l\'équipe à $time. Leurs positions sont listées dessous.';
  }

  @override
  String get clTitle => 'Listes de contrôle';

  @override
  String get clToolSub =>
      'Listes réutilisables hors ligne, avec historique enregistré';

  @override
  String get auTitle => 'Automatisations';

  @override
  String get auToolSub =>
      'Des règles qui envoient, alertent ou changent de canal quand quelque chose se produit';

  @override
  String get auSubtitle =>
      'Les règles s\'exécutent sur ce téléphone tant qu\'une radio est connectée. Les messages qu\'elles envoient commencent par [auto] pour que les autres automatisations les ignorent. Chaque règle respecte son délai et, ensemble, elles s\'exécutent au plus 30 fois par heure.';

  @override
  String get auNotReady =>
      'Les règles ne s\'exécutent que lorsqu\'une radio est connectée et prête.';

  @override
  String get auStorageProblem =>
      'Impossible de lire ou d\'enregistrer les automatisations.';

  @override
  String get auWebhooks => 'Autoriser les requêtes web';

  @override
  String get auWebhooksSub =>
      'Nécessite Internet. Les actions webhook envoient ce qui s\'est passé à l\'adresse indiquée. Désactivé tant que vous ne l\'activez pas.';

  @override
  String get auRules => 'Règles';

  @override
  String get auEmpty => 'Aucune automatisation pour l\'instant.';

  @override
  String get auNew => 'Nouvelle automatisation';

  @override
  String get auEdit => 'Modifier l\'automatisation';

  @override
  String auToggle(String name) {
    return '$name activée';
  }

  @override
  String auWhenAny(String list) {
    return 'Quand l\'un se produit : $list';
  }

  @override
  String auWhenAll(String list) {
    return 'Quand tous sont réunis : $list';
  }

  @override
  String auThen(String list) {
    return 'Alors : $list';
  }

  @override
  String get auNeedsInternet => 'Nécessite Internet';

  @override
  String get auWebOffNote =>
      'Nécessite Internet. Les requêtes web sont désactivées : rien ne partira tant que vous ne les autorisez pas.';

  @override
  String get auActivity => 'Activité récente';

  @override
  String get auNoActivity => 'Rien ne s\'est encore exécuté.';

  @override
  String auRunOk(String rule, String action) {
    return '$rule : $action';
  }

  @override
  String auRunFailed(String rule, String action, String problem) {
    return '$rule : $action (non exécuté : $problem)';
  }

  @override
  String get auProblemNotConnected => 'radio non connectée';

  @override
  String get auProblemWebOff => 'requêtes web désactivées';

  @override
  String auProblemHttp(int status) {
    return 'le serveur a répondu $status';
  }

  @override
  String get auProblemFailed => 'échec';

  @override
  String get auName => 'Nom';

  @override
  String get auNeedAll =>
      'Donnez-lui un nom, au moins un déclencheur et au moins une action.';

  @override
  String get auMatch => 'Exécuter quand';

  @override
  String get auMatchAny => 'Un déclencheur (OU)';

  @override
  String get auMatchAll => 'Tous (ET)';

  @override
  String get auTriggers => 'Déclencheurs';

  @override
  String get auActions => 'Actions';

  @override
  String get auAddTrigger => 'Ajouter un déclencheur';

  @override
  String get auAddAction => 'Ajouter une action';

  @override
  String get auRemove => 'Retirer';

  @override
  String get auCooldown => 'Attendre au moins ce délai entre deux exécutions';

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
  String get auSave => 'Enregistrer';

  @override
  String get auDelete => 'Supprimer l\'automatisation';

  @override
  String get auCancel => 'Annuler';

  @override
  String get auAdd => 'Ajouter';

  @override
  String get auKindBattery => 'Batterie faible';

  @override
  String get auKindTime => 'Heure de la journée';

  @override
  String get auKindZone => 'Zone de géorepérage';

  @override
  String get auKindMessage => 'Message reçu';

  @override
  String get auKindPresence => 'Nœud en ligne ou hors ligne';

  @override
  String get auKindSend => 'Envoyer un message';

  @override
  String get auKindAlert => 'Afficher une alerte';

  @override
  String get auKindChannel => 'Changer de canal (ajouter depuis un lien)';

  @override
  String get auKindSound => 'Jouer le son d\'alerte';

  @override
  String get auKindWebhook => 'Webhook (nécessite Internet)';

  @override
  String auTrigBattery(String node, int percent) {
    return 'Batterie de $node sous $percent %';
  }

  @override
  String auTrigTime(String time) {
    return 'Tous les jours à $time';
  }

  @override
  String auTrigTimeDays(String time, String days) {
    return 'À $time le $days';
  }

  @override
  String auTrigZoneEnter(String who, String zone) {
    return '$who entre dans $zone';
  }

  @override
  String auTrigZoneLeave(String who, String zone) {
    return '$who quitte $zone';
  }

  @override
  String get auZoneMissing => 'une zone supprimée';

  @override
  String get auAnyNode => 'N\'importe quel nœud';

  @override
  String get auTrigMessageAny => 'Tout message reçu';

  @override
  String auTrigMessageHas(String text) {
    return 'Message contenant « $text »';
  }

  @override
  String auTrigOnline(String node, int minutes) {
    return '$node revient après $minutes min de silence';
  }

  @override
  String auTrigOffline(String node, int minutes) {
    return '$node silencieux depuis $minutes min';
  }

  @override
  String auActSend(String target, String text) {
    return 'Envoyer à $target : $text';
  }

  @override
  String auActAlert(String text) {
    return 'Alerte : $text';
  }

  @override
  String auActWebhook(String host) {
    return 'Requête web vers $host';
  }

  @override
  String get auNode => 'Nœud';

  @override
  String get auBelow => 'En dessous de';

  @override
  String get auTime => 'Heure';

  @override
  String get auDays => 'Jours (aucun choisi = tous les jours)';

  @override
  String get auZone => 'Zone';

  @override
  String get auNoZones =>
      'Aucune zone pour l\'instant. Ajoutez d\'abord une zone de géorepérage sur la carte.';

  @override
  String get auEnters => 'Entre';

  @override
  String get auLeaves => 'Quitte';

  @override
  String get auContains => 'Contenant (facultatif)';

  @override
  String get auDirect => 'Messages directs uniquement';

  @override
  String get auChannel => 'Canal';

  @override
  String auChannelN(int index) {
    return 'Canal $index';
  }

  @override
  String get auAnywhere => 'N\'importe quel canal';

  @override
  String get auGoesQuiet => 'Devient silencieux';

  @override
  String get auComesBack => 'Revient';

  @override
  String get auAfter => 'Après';

  @override
  String get auEveryone => 'Tout le canal';

  @override
  String get auOneNode => 'Un nœud';

  @override
  String get auMessage => 'Message';

  @override
  String get auAlertText => 'Texte de l\'alerte';

  @override
  String auPlaceholders(String list) {
    return 'Vous pouvez utiliser $list.';
  }

  @override
  String get auLink => 'Lien de partage de canal';

  @override
  String get auLinkHint =>
      'Ajoute les canaux du lien à la radio et garde ceux qui y sont déjà.';

  @override
  String get auBadLink => 'Ce n\'est pas un lien de partage de canal.';

  @override
  String get auUrl => 'Adresse web (https://…)';

  @override
  String get auBadUrl => 'Saisissez une adresse http ou https complète.';

  @override
  String get clSubtitle =>
      'Tout reste sur ce téléphone. Chaque passage terminé est gardé avec ses heures et peut être exporté.';

  @override
  String get clStorageProblem =>
      'Impossible de lire les listes enregistrées. Les changements sont gardés jusqu\'à la fermeture et rien n\'est écrasé.';

  @override
  String get clInProgress => 'En cours';

  @override
  String get clChecklists => 'Listes';

  @override
  String get clCompleted => 'Terminées';

  @override
  String get clEmptyTitle => 'Pas encore de liste';

  @override
  String get clEmptyDetail =>
      'Créez la vôtre ou partez de deux listes courantes.';

  @override
  String get clAddStarters => 'Ajouter des listes de départ';

  @override
  String get clStarterRadio => 'Vérification radio';

  @override
  String get clStarterRadio0 => 'Batterie au-dessus de la moitié';

  @override
  String get clStarterRadio1 => 'Canal et région identiques à l\'équipe';

  @override
  String get clStarterRadio2 => 'Partage de position réglé comme convenu';

  @override
  String get clStarterRadio3 => 'Message de test remis';

  @override
  String get clStarterRadio4 => 'Alimentation de secours emportée';

  @override
  String get clNew => 'Nouvelle liste';

  @override
  String get clEdit => 'Modifier la liste';

  @override
  String clEditNamed(String name) {
    return 'Modifier $name';
  }

  @override
  String clStartNamed(String name) {
    return 'Commencer $name';
  }

  @override
  String clSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
    );
    return '$_temp0';
  }

  @override
  String clProgress(int done, int total) {
    return '$done sur $total faits';
  }

  @override
  String get clName => 'Nom';

  @override
  String get clStepsLabel => 'Étapes';

  @override
  String clStepN(int n) {
    return 'Étape $n';
  }

  @override
  String clMoveUp(int n) {
    return 'Monter l\'étape $n';
  }

  @override
  String clMoveDown(int n) {
    return 'Descendre l\'étape $n';
  }

  @override
  String clRemoveStep(int n) {
    return 'Retirer l\'étape $n';
  }

  @override
  String get clAddStep => 'Ajouter une étape';

  @override
  String get clNeedTitleAndStep =>
      'Donnez un nom à la liste et au moins une étape.';

  @override
  String get clSave => 'Enregistrer la liste';

  @override
  String get clDelete => 'Supprimer';

  @override
  String get clCancel => 'Annuler';

  @override
  String get clDeleteTitle => 'Supprimer cette liste ?';

  @override
  String get clDeleteBody =>
      'L\'historique des passages précédents est conservé.';

  @override
  String clStarted(String time) {
    return 'Commencée $time';
  }

  @override
  String clFinishedAt(String time) {
    return 'Terminée $time';
  }

  @override
  String clTickedAt(String time) {
    return 'Fait $time';
  }

  @override
  String get clNote => 'Note';

  @override
  String get clNoNote => 'Pas de note.';

  @override
  String get clNoteHint => 'Ce qu\'il faut retenir de ce passage';

  @override
  String get clFinish => 'Terminer et enregistrer';

  @override
  String get clFinishEarlyTitle => 'Terminer avec des étapes restantes ?';

  @override
  String clFinishEarlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count étapes ne sont pas faites. Elles seront enregistrées comme non faites.',
      one: '1 étape n\'est pas faite. Elle sera enregistrée comme non faite.',
    );
    return '$_temp0';
  }

  @override
  String get clKeepGoing => 'Continuer';

  @override
  String get clExport => 'Exporter l\'historique';

  @override
  String get clExportCsv => 'Tableur (CSV)';

  @override
  String get clExportJson => 'Fichier de données (JSON)';

  @override
  String get clExportFailed => 'Impossible d\'ouvrir le partage.';

  @override
  String nodesLookalike(String name) {
    return 'Nom proche de $name';
  }

  @override
  String chatsLookalikeBody(String name, String trusted) {
    return '$name est une autre radio que $trusted, mais son nom est presque identique. N\'importe qui peut choisir n\'importe quel nom : vérifiez auprès du propriétaire de $trusted avant de lui faire confiance.';
  }

  @override
  String get tsShare => 'Partager le plan de sortie';

  @override
  String get tsReturnPrompt => 'Quand pensez-vous rentrer ? (facultatif)';

  @override
  String get tsMyRadioUnknown => 'Ma radio : non connectée lors de la création';

  @override
  String get tsNotStarted => 'Sortie pas encore commencée';

  @override
  String get tsContacts =>
      'Personnes avec moi (contacts de sortie) et leurs radios :';

  @override
  String get tsNoContacts => 'aucun';

  @override
  String get tsIfNoContact =>
      'Si vous n\'avez pas de nouvelles à l\'heure prévue de mon retour, essayez de me joindre ainsi que les personnes ci-dessus. Sinon, appelez le numéro d\'urgence local et transmettez ce plan.';

  @override
  String get tsFooter =>
      'Créé avec NOTORYX Connect. Les radios hors réseau peuvent rester hors de portée pendant des heures ; un silence ne signifie pas forcément un problème.';

  @override
  String tsTitle(String name) {
    return 'Plan de sortie : $name';
  }

  @override
  String tsMyRadio(String name, String id) {
    return 'Ma radio : $name ($id)';
  }

  @override
  String tsStarted(String time) {
    return 'Sortie commencée : $time';
  }

  @override
  String tsReturnBy(String when) {
    return 'Retour prévu : $when';
  }

  @override
  String tsLastCheckIn(String label, String time) {
    return 'Dernier point : $label à $time';
  }

  @override
  String tsLastPosition(String coords) {
    return 'Dernière position connue : $coords';
  }

  @override
  String tsOverdueRule(int minutes) {
    return 'Mon app prévient le groupe si quelqu\'un reste silencieux $minutes minutes.';
  }

  @override
  String get ldTitle => 'Découverte du maillage local';

  @override
  String get ldPlanOnly =>
      'Planification seulement : le balayage n\'est pas activé. Aucun réglage radio n\'est modifié et aucun paquet n\'est émis.';

  @override
  String get ldPresets => 'Préréglages LoRa';

  @override
  String ldListenPer(int minutes) {
    return 'Écoute par préréglage : $minutes minutes';
  }

  @override
  String get ldSelectPreset => 'Choisissez au moins un préréglage.';

  @override
  String ldEstimate(int minutes) {
    return 'Durée d\'écoute estimée : $minutes minutes';
  }

  @override
  String get ldStartScan => 'Lancer le balayage (pas encore disponible)';

  @override
  String get ldAlreadyHeard => 'Déjà reçus par la radio connectée';

  @override
  String ldObserved(int count) {
    return '$count nœuds observés : données radio existantes seulement, aucun balayage lancé.';
  }

  @override
  String ldLastHeard(String date, String time) {
    return 'Dernière réception : $date $time';
  }

  @override
  String get lpHeightRange =>
      'Les hauteurs d\'antenne doivent être entre 0 et 300 m.';

  @override
  String lpTerrainFailed(String error) {
    return 'Impossible d\'obtenir les altitudes du terrain. Vérifiez votre connexion internet. ($error)';
  }

  @override
  String get lpTitle => 'Planificateur de liaison';

  @override
  String get lpIntro =>
      'Vérifiez si deux nœuds peuvent se joindre malgré le relief entre eux.';

  @override
  String get lpNeedPositions =>
      'Au moins deux nœuds doivent avoir une position connue. Les positions arrivent du maillage une fois une radio connectée.';

  @override
  String get lpLink => 'Liaison';

  @override
  String get lpFrom => 'De';

  @override
  String get lpTo => 'À';

  @override
  String get lpFromAntenna => 'Antenne de départ (m au-dessus du sol)';

  @override
  String get lpToAntenna => 'Antenne d\'arrivée (m au-dessus du sol)';

  @override
  String get lpBand => 'Bande de fréquence';

  @override
  String get lpChecking => 'Vérification du terrain…';

  @override
  String get lpCheck => 'Vérifier la visibilité directe';

  @override
  String get lpPrivacy =>
      'Les altitudes viennent du service d\'altitude Open-Meteo, qui reçoit les points de cette ligne. Nécessite internet.';

  @override
  String get lpResult => 'Résultat';

  @override
  String get lpClearTitle => 'Visibilité directe dégagée';

  @override
  String get lpMarginalTitle => 'Visibilité directe, mais proche du sol';

  @override
  String get lpBlockedTitle => 'Bloqué par le relief';

  @override
  String get lpClearBody =>
      'Le trajet passe largement au-dessus du relief. La liaison devrait fonctionner si les deux radios sont à portée.';

  @override
  String get lpMarginalBody =>
      'Le sol s\'approche du trajet, ce qui affaiblit le signal. Monter une antenne de quelques mètres peut aider.';

  @override
  String lpBlockedBody(String distance) {
    return 'Le relief gêne à environ $distance du départ. Un relais en hauteur ou des antennes plus hautes peuvent le contourner.';
  }

  @override
  String get lpDistance => 'Distance';

  @override
  String get lpPathLoss => 'Affaiblissement';

  @override
  String get lpBlockedBy => 'Bloqué de';

  @override
  String get lpLowestClearance => 'Dégagement minimal';

  @override
  String get lpProfile => 'Profil d\'altitude';

  @override
  String lpProfileLabel(int low, int high) {
    return 'Profil d\'altitude. Sol de $low à $high mètres.';
  }

  @override
  String get lpProfileLegend =>
      'Zone grisée : le sol, courbure de la Terre comprise. Ligne : le trajet direct entre les antennes. Pointillés : bas de la zone de Fresnel ; l\'espace au-dessus doit rester presque entièrement dégagé.';

  @override
  String get lpEstimateNote =>
      'Il s\'agit d\'une estimation à partir de données de terrain à 90 m. Arbres et bâtiments non inclus.';

  @override
  String get mhGood => 'Bon';

  @override
  String get mhBusy => 'Chargé';

  @override
  String get mhOverloaded => 'Saturé';

  @override
  String get mhNotReported => 'Non indiqué';

  @override
  String get mhTitle => 'Santé du maillage';

  @override
  String get mhConnect =>
      'Connectez une radio pour voir les valeurs en direct. Les chiffres ci-dessous peuvent être anciens.';

  @override
  String get mhNeedsRoom => 'Le maillage a besoin de place';

  @override
  String get mhPlentyRoom =>
      'Le canal a beaucoup de place. Les messages devraient passer normalement.';

  @override
  String get mhAirtime => 'Temps d\'antenne';

  @override
  String get mhChannelBusy => 'Canal occupé';

  @override
  String get mhChannelBusyHelp =>
      'Part du temps où quelqu\'un émet, selon ce qu\'entend votre radio.';

  @override
  String get mhYourTx => 'Votre temps d\'émission';

  @override
  String get mhYourTxHelp =>
      'Part de la dernière heure passée par votre radio à émettre. Beaucoup de régions autorisent environ 10 %.';

  @override
  String get mhTraffic => 'Trafic';

  @override
  String get mhMsgsHour => 'Messages, dernière heure';

  @override
  String get mhSentReached => 'Vos messages qui ont atteint le maillage (24 h)';

  @override
  String get mhMessageHops => 'Distance parcourue par les messages (24 h)';

  @override
  String get mhMessageHopsHelp =>
      'Messages reçus, selon le nombre de relais traversés.';

  @override
  String get mhViaInternet => 'Internet';

  @override
  String mhOfTotal(int count, int total) {
    return '$count sur $total';
  }

  @override
  String mhBarNodes(String label, int count, int total) {
    return '$label : $count nœuds sur $total';
  }

  @override
  String mhBarMessages(String label, int count, int total) {
    return '$label : $count messages sur $total';
  }

  @override
  String get mhMsgsDay => 'Messages, dernier jour';

  @override
  String get mhNodes => 'Nœuds';

  @override
  String get mhHeard2h => 'Reçus ces 2 h';

  @override
  String get mhQuiet => 'Silencieux plus longtemps';

  @override
  String get mhHopDistance => 'Distance en sauts';

  @override
  String get mhHopUnknown => 'Inconnu';

  @override
  String get mhHopDirect => 'Direct';

  @override
  String mhHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
    );
    return '$_temp0';
  }

  @override
  String get mhLastSignal => 'Signal du dernier paquet';

  @override
  String get mhBusiest => 'Émetteurs les plus actifs';

  @override
  String get mhYourRadio => 'Votre radio';

  @override
  String get mhFootnote =>
      'Les chiffres viennent de la télémétrie envoyée de temps en temps par les nœuds ; ils peuvent avoir quelques minutes de retard.';

  @override
  String mhMarks(String busy, String limit) {
    return 'Repères à $busy % chargé et $limit % limite';
  }

  @override
  String get mtTitle => 'Outils du maillage';

  @override
  String get mtLocalDiscovery => 'Découverte du maillage local';

  @override
  String get mtRangeTest => 'Test de portée';

  @override
  String get mtStoreForward => 'Stockage et relais';

  @override
  String get mtRangeHelp =>
      'Réglez une radio comme émetteur du test de portée (Réglages → Modifier les réglages radio → Rangetest : activé, intervalle d\'envoi). Éloignez-vous avec cette radio ; chaque paquet reçu s\'affiche ici avec le signal et la distance. Les trous dans la numérotation sont des paquets perdus.';

  @override
  String mtPacketsHeard(int count) {
    return '$count paquets reçus';
  }

  @override
  String get mtClear => 'Effacer';

  @override
  String mtLastMinutes(int n) {
    return '$n dernières minutes';
  }

  @override
  String mtLastHours(int n) {
    return '$n dernières heures';
  }

  @override
  String get mtStoreForwardHelp =>
      'Un routeur de stockage et relais garde les messages récents et peut renvoyer ceux manqués hors de portée. Ils apparaissent dans Discussions.';

  @override
  String get mtCatchUp => 'Rattraper automatiquement';

  @override
  String get mtCatchUpHelp =>
      'Après 15 minutes ou plus hors ligne, demander une fois par connexion à un routeur ce que vous avez manqué';

  @override
  String get mtReplayFrom => 'Renvoyer les messages depuis';

  @override
  String get mtNoRouters =>
      'Aucun routeur de stockage et relais reçu. Les routeurs s\'annoncent toutes les quelques minutes si leur battement de cœur est activé.';

  @override
  String mtHeardAt(String time) {
    return 'Reçu à $time';
  }

  @override
  String get mtHistoryRequested => 'Historique demandé.';

  @override
  String mtRequestFailed(String error) {
    return 'Échec de la demande : $error';
  }

  @override
  String get mtReplay => 'Renvoyer';

  @override
  String get smsTitle => 'Relais SMS';

  @override
  String get smsAllowFirst =>
      'Autorisez les SMS quand on vous le demande, puis réactivez le relais.';

  @override
  String get smsUnsupported => 'Ce téléphone ne peut pas envoyer de SMS.';

  @override
  String get smsBadContact =>
      'Utilisez un nom court (lettres, chiffres, - ou _) et un numéro de téléphone.';

  @override
  String get smsHelp =>
      'Permet aux nœuds choisis d\'envoyer un SMS via ce téléphone. Ils envoient un message direct comme \"SMS base: on our way\". Les frais SMS habituels de votre opérateur s\'appliquent. Ce n\'est pas un service d\'urgence, et seule la remise au réseau téléphonique est confirmée.';

  @override
  String get smsEnable => 'Relayer les messages par SMS';

  @override
  String get smsContacts => 'Contacts';

  @override
  String smsRemove(String name) {
    return 'Supprimer $name';
  }

  @override
  String get smsAlias => 'Nom court, ex. base';

  @override
  String get smsNumber => 'Numéro de téléphone';

  @override
  String get smsAdd => 'Ajouter un contact';

  @override
  String get smsAllowedNodes => 'Nœuds autorisés à envoyer';

  @override
  String get smsNoNodes => 'Aucun nœud reçu pour l\'instant.';

  @override
  String get trcTitle => 'Traceroute';

  @override
  String get trcThisRadio => 'Cette radio';

  @override
  String get trcDestination => 'Nœud de destination';

  @override
  String get trcRunning => 'Traçage… jusqu\'à 60 s';

  @override
  String get trcHistTitle => 'Traces précédentes';

  @override
  String get trcHistClear => 'Effacer';

  @override
  String get trcHistNoAnswer => 'Aucune réponse';

  @override
  String get trcHistChanged => 'route modifiée';

  @override
  String trcHistAnswered(int answered, int total) {
    return 'A répondu $answered fois sur $total.';
  }

  @override
  String trcHistSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get trcRun => 'Lancer le traceroute';

  @override
  String get trcFindingBreak => 'Recherche de l’endroit où le chemin s’arrête…';

  @override
  String trcPathStops(int hops, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Les $hops derniers sauts sur $total n’ont pas répondu.',
      one: 'Le dernier saut sur $total n’a pas répondu.',
    );
    return 'Pas de réponse du nœud, sa dernière route a donc été tracée relais par relais. $_temp0 Au dessus, la partie qui fonctionne encore.';
  }

  @override
  String get trcHelp =>
      'Le firmware limite la fréquence des traceroutes. Chacun utilise du temps d\'antenne sur chaque relais : évitez de les répéter trop vite.';

  @override
  String get trcConnectFirst => 'Connectez une radio et attendez READY.';

  @override
  String get trcNoNodes => 'Aucun autre nœud reçu pour l\'instant.';

  @override
  String get trcDirect => 'Direct, sans relais';

  @override
  String trcRelays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relais',
      one: '1 relais',
    );
    return '$_temp0';
  }

  @override
  String get trcRouteThere => 'Aller';

  @override
  String get trcRouteBack => 'Retour';

  @override
  String get trcNoRouteBack => 'Non indiqué par ce firmware';

  @override
  String get trcNoMap => 'Pas assez de positions pour la carte';

  @override
  String get trcNoMapHelp =>
      'Au moins deux nœuds de la route doivent avoir une position connue.';

  @override
  String get trcSnrUnknown => 'SNR inconnu';

  @override
  String trcStep(String from, String to, String signal) {
    return 'de $from à $to, signal $signal';
  }

  @override
  String get omTitle => 'Carte hors ligne';

  @override
  String get omHelp =>
      'Importez un fichier carte MBTiles raster (par exemple exporté d\'une app de cartes que vous avez le droit d\'utiliser). Il s\'affiche par-dessus la carte en ligne et fonctionne sans internet. Les fichiers vectoriels (pbf) ne sont pas pris en charge.';

  @override
  String get omNone => 'Aucune carte hors ligne importée.';

  @override
  String get omRemove => 'Supprimer la carte hors ligne';

  @override
  String get omImport => 'Importer un fichier MBTiles';

  @override
  String get omReplace => 'Remplacer par un autre fichier';

  @override
  String omZooms(int min, int max) {
    return 'Zoom $min à $max';
  }

  @override
  String omAdded(String name, int min, int max) {
    return 'Carte hors ligne prête : $name, zoom $min à $max';
  }

  @override
  String omUnreadable(String reason) {
    return 'Fichier inutilisable : $reason';
  }

  @override
  String get deliveryHeld => 'En attente : vérifiez avant d\'envoyer';

  @override
  String get chatsHeldExplain =>
      'Il n\'a pas été envoyé automatiquement. Il a plus d\'un jour, ou l\'envoi a été interrompu et il est peut-être déjà parti.';

  @override
  String get chatsSendHeld => 'Envoyer maintenant';

  @override
  String get chatsDeleteQueued => 'Supprimer sans envoyer';

  @override
  String get chatsReplayed => 'de l\'historique';

  @override
  String get chatsReplayedFull =>
      'Rejoué depuis l\'historique d\'un routeur store-and-forward : envoyé plus tôt, pas à l\'instant.';

  @override
  String chatsReplayedAt(String time) {
    return 'Reçu à $time.';
  }

  @override
  String get deliveryProven => 'Remis • accusé vérifié';

  @override
  String get deliveryUnproven => 'Remis • accusé non vérifié';

  @override
  String get deliveryNoKey =>
      'Remis • accusé impossible à vérifier (pas de clé)';

  @override
  String get deliveryForged =>
      'un accusé a échoué à la vérification et a été ignoré';

  @override
  String get chatsSigned =>
      'Signature de l\'expéditeur vérifiée par votre radio';

  @override
  String get chatsPkiEncrypted => 'Chiffré pour vous seul';

  @override
  String get gateExcluded => 'Absent du firmware de cette radio';

  @override
  String get gateNoHardware => 'Cette radio n\'a pas le matériel pour cela';

  @override
  String formNewerValue(String value) {
    return 'Défini par un firmware plus récent (valeur $value). Laissé tel quel.';
  }

  @override
  String omArea(String area) {
    return 'Couvre $area (contour en pointillés sur la carte). En dehors, il n\'y a pas de tuiles hors ligne.';
  }

  @override
  String omDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuiles de ce fichier sont endommagées et resteront vides.',
      one: '1 tuile de ce fichier est endommagée et restera vide.',
    );
    return '$_temp0';
  }

  @override
  String get ikTitle => 'Clé d\'identité (sauvegarde séparée)';

  @override
  String get ikIntro =>
      'La clé privée fait de cette radio le même nœud pour tous. Sauvegardez-la pour transférer votre identité vers une radio de remplacement. Gardez-la secrète et ne la mettez jamais sur deux radios actives en même temps. Utilise le mot de passe ci-dessus.';

  @override
  String get ikBackup => 'Sauvegarder la clé d\'identité';

  @override
  String get ikRestore => 'Mettre la clé d\'identité sur cette radio';

  @override
  String get ikText => 'Clé d\'identité chiffrée';

  @override
  String get ikNeedsLock =>
      'Configurez d\'abord un verrouillage d\'écran. La clé n\'est affichée ou remplacée qu\'après confirmation de votre identité par le téléphone.';

  @override
  String get ikAuthReason =>
      'Confirmez votre identité pour utiliser la clé d\'identité de la radio';

  @override
  String get ikAuthFailed => 'Non confirmé. Rien n\'a été lu ni modifié.';

  @override
  String ikReady(String fingerprint) {
    return 'Clé d\'identité sauvegardée (empreinte $fingerprint). Copiez le texte et gardez-le en lieu sûr.';
  }

  @override
  String ikRestored(String fingerprint) {
    return 'Clé d\'identité mise sur cette radio et confirmée par relecture (empreinte $fingerprint). Les contacts devront peut-être recevoir une nouvelle annonce avant que les messages directs fonctionnent.';
  }

  @override
  String get ikConfirmQ => 'Remplacer l\'identité de cette radio ?';

  @override
  String ikConfirmBody(String fingerprint, String from, String to) {
    return 'La clé $fingerprint, sauvegardée depuis $from, remplacera la clé de $to. L\'ancienne clé est perdue si vous ne l\'avez pas sauvegardée.';
  }

  @override
  String ikDuplicate(String nodes) {
    return 'Attention : $nodes sur le maillage utilise déjà cette clé. Éteignez d\'abord définitivement cette radio, sinon deux radios partageront une identité.';
  }

  @override
  String get ikNoKey =>
      'Cette radio n\'a pas de paire de clés à sauvegarder. Son firmware est peut-être trop ancien ou a les clés publiques désactivées.';

  @override
  String get ikMismatch =>
      'Les clés privée et publique ne correspondent pas, rien n\'a donc été modifié. La sauvegarde est peut-être endommagée.';

  @override
  String get ikNotApplied =>
      'La radio n\'a pas indiqué la clé restaurée ensuite. Vérifiez ses réglages de sécurité avant de vous y fier.';

  @override
  String get ikBadFormat => 'Ce n\'est pas une sauvegarde de clé d\'identité.';

  @override
  String get mlTitle => 'Carte sous forme de liste';

  @override
  String get mlIntro =>
      'Tout ce qui est sur la carte en mots, le plus proche d\'abord. Les directions partent de la dernière position de votre radio.';

  @override
  String get mlNodes => 'Nœuds';

  @override
  String get mlWaypoints => 'Points de passage';

  @override
  String get mlWeakAreas => 'Zones de couverture faible';

  @override
  String get mlWeakArea => 'Zone de signal faible';

  @override
  String get mlNone => 'Aucun';

  @override
  String get mlTeam => 'Contacts du trajet';

  @override
  String get mlSearch => 'Rechercher des nœuds et des points de passage';

  @override
  String mlNoMatch(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String mlLastReading(String ago) {
    return 'dernière mesure $ago';
  }

  @override
  String get mlNoOwnPosition =>
      'Distance inconnue : votre radio n\'a pas de position';

  @override
  String mlDistanceDir(String distance, String dir) {
    String _temp0 = intl.Intl.selectLogic(dir, {
      'n': 'nord',
      'ne': 'nord-est',
      'e': 'est',
      'se': 'sud-est',
      's': 'sud',
      'sw': 'sud-ouest',
      'w': 'ouest',
      'nw': 'nord-ouest',
      'other': '',
    });
    return '$distance au $_temp0';
  }

  @override
  String mlHeard(String ago) {
    return 'entendu $ago';
  }

  @override
  String mlPositionAge(String ago) {
    return 'position de $ago';
  }

  @override
  String mlReadings(int count, String snr) {
    return '$count relevés, SNR moyen $snr dB';
  }

  @override
  String get chatsManageChannels => 'Gérer les canaux';

  @override
  String get chatsNewChat => 'Nouvelle discussion';

  @override
  String get chatsPinnedSection => 'Épinglés';

  @override
  String get chatsChannelsSection => 'Canaux';

  @override
  String get chatsDirectSection => 'Messages directs';

  @override
  String get chatsNoMessagesYet => 'Aucun message pour l\'instant';

  @override
  String chatsYouPrefix(String text) {
    return 'Vous : $text';
  }

  @override
  String chatsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non lus',
      one: '1 non lu',
    );
    return '$_temp0';
  }

  @override
  String get chatsDirectSub => 'Message direct';

  @override
  String get chatsPrimaryChannel => 'Canal principal';

  @override
  String get chatsNoChannels =>
      'Aucun canal pour l\'instant. Connectez une radio ou ajoutez-en un.';

  @override
  String get chatsNoDirect => 'Aucun message direct pour l\'instant';

  @override
  String get chatsNoDirectHint =>
      'Commencez-en un avec un nœud que vous entendez.';

  @override
  String get chatsSwitch => 'Changer de discussion';

  @override
  String get chatsShareChannel => 'Partager le canal';

  @override
  String get chatsEditChannel => 'Modifier le canal';

  @override
  String get chatsNodeInfo => 'Détails du nœud';

  @override
  String chatsPinnedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages épinglés',
      one: '1 message épinglé',
    );
    return '$_temp0';
  }

  @override
  String get chatsThreadEmpty => 'Aucun message ici pour l\'instant';

  @override
  String get chatsNewBelow => 'Nouveaux messages';

  @override
  String get chatsNeedRadioChannels =>
      'Connectez une radio pour ajouter ou modifier des canaux.';

  @override
  String get chatsScheduleTypeFirst =>
      'Saisissez d\'abord un message, puis choisissez quand l\'envoyer.';

  @override
  String get chChannelsTitle => 'Canaux';

  @override
  String get chNew => 'Nouveau canal';

  @override
  String get chJoin => 'Rejoindre avec un QR code ou un lien';

  @override
  String get chShare => 'Partager mes canaux';

  @override
  String chFreeSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emplacements libres',
      one: '1 emplacement libre',
    );
    return '$_temp0';
  }

  @override
  String get chAllUsed => 'Les 8 emplacements de canal sont utilisés.';

  @override
  String get nodesShowAllBluetooth => 'Afficher tous les appareils Bluetooth';

  @override
  String nodesHiddenDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count autres appareils à proximité ne sont pas des radios Meshtastic, ils sont donc masqués.',
      one:
          '1 autre appareil à proximité n\'est pas une radio Meshtastic, il est donc masqué.',
    );
    return '$_temp0';
  }

  @override
  String get nodesShowAllOn =>
      'Tout ce qui est à proximité est affiché. Utile seulement si votre radio n\'apparaît pas autrement.';

  @override
  String get nodesFindAnother => 'Trouver une autre radio';

  @override
  String get nodesYourRadioHeading => 'Votre radio';

  @override
  String get nodesManage => 'Gérer';

  @override
  String get nodesSearch => 'Rechercher des nœuds';

  @override
  String get nodesActiveNow => 'Actifs maintenant';

  @override
  String get nodesOlder => 'Plus anciens';

  @override
  String get nodesNeverHeard => 'Pas encore entendu';

  @override
  String get nodesFavorite => 'Favori';

  @override
  String nodesNoMatch(String query) {
    return 'Aucun nœud ne correspond à « $query »';
  }

  @override
  String get nodesNoMatchHint => 'Recherchez par nom, nom court ou ID de nœud.';

  @override
  String get nodesNoMeshYet => 'Aucun nœud du maillage pour l\'instant';

  @override
  String get nodesNoMeshYetBody =>
      'Les nœuds apparaissent ici à mesure que votre radio les entend.';

  @override
  String get chUse => 'Utiliser ce canal';

  @override
  String get chUseOn => 'Activé : votre radio émet et écoute sur ce canal.';

  @override
  String get chUseOff => 'Désactivé : cet emplacement est vide.';

  @override
  String get chMainAlwaysOn => 'Votre canal principal. Il est toujours activé.';

  @override
  String get chWhoCanRead => 'Qui peut le lire';

  @override
  String get chPrivate => 'Privé';

  @override
  String get chPrivateSub =>
      'Sa propre clé aléatoire. Seules les personnes avec qui vous partagez le canal peuvent le lire.';

  @override
  String get chPublic => 'Public';

  @override
  String get chPublicSub =>
      'La clé par défaut. Toute personne utilisant les réglages Meshtastic par défaut peut le lire.';

  @override
  String get chNone => 'Sans chiffrement';

  @override
  String get chNoneSub => 'Toute personne à portée peut le lire.';

  @override
  String get chNewKey => 'Créer une nouvelle clé';

  @override
  String get chAdded =>
      'Canal ajouté. Partagez-le pour que d\'autres le rejoignent.';

  @override
  String get chShareAction => 'Partager';

  @override
  String get setNoRadio => 'Aucune radio connectée';

  @override
  String setChannelsInUse(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canaux : $names',
      one: '1 canal : $names',
      zero: 'Aucun canal utilisé',
    );
    return '$_temp0';
  }

  @override
  String get rsMainSettings => 'Réglages principaux';

  @override
  String get rsMore => 'Plus';

  @override
  String get rsModulesSubtitle =>
      'Fonctions facultatives comme MQTT, la télémétrie et le stockage-retransmission';

  @override
  String get rsAdvanced => 'Avancé';

  @override
  String get rsAdvancedSub =>
      'Toutes les sections de réglages, et une vérification de ce que cette radio prend en charge';

  @override
  String rsNotInFirmware(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count absents du firmware de cette radio',
      one: '1 absent du firmware de cette radio',
    );
    return '$_temp0';
  }

  @override
  String get noticeKeyTitle => 'Alerte sur la clé de sécurité';

  @override
  String get noticeKeyBody =>
      'Votre radio signale un problème avec sa propre clé de sécurité. Les messages directs peuvent ne pas être privés, ou d\'autres nœuds peuvent avoir besoin de votre nouvelle clé.';

  @override
  String get noticeIdentityTitle => 'Changement de nom non signé refusé';

  @override
  String get noticeIdentityBody =>
      'Un nœud a tenté de changer le nom ou le rôle d\'un nœud connu sans signature valide. Votre radio a gardé les anciennes informations.';

  @override
  String get noticeAirtimeTitle => 'Limite de temps d\'émission atteinte';

  @override
  String get noticeAirtimeBody =>
      'Votre radio a arrêté un envoi pour respecter sa limite de temps d\'émission. Réessayez plus tard.';

  @override
  String get noticeGeneralTitle => 'Message de votre radio';

  @override
  String noticeRadioSays(String message) {
    return 'Radio : $message';
  }

  @override
  String get noticeDismiss => 'Fermer';

  @override
  String get trafficTitle => 'Trafic';

  @override
  String get trafficShow => 'Afficher le trafic en direct';

  @override
  String get trafficHide => 'Masquer le trafic en direct';

  @override
  String get trafficLocate => 'Localiser';

  @override
  String get trafficLocateNone => 'Votre radio n\'a pas encore de position.';

  @override
  String get trafficFilter => 'Filtre';

  @override
  String get trafficFilterTitle => 'Types de paquets à afficher';

  @override
  String get trafficSearch => 'Rechercher';

  @override
  String get trafficFit => 'Tout voir';

  @override
  String get trafficOptions => 'Options';

  @override
  String get trafficOptionsTitle => 'Options du trafic';

  @override
  String get trafficLabels => 'Étiquettes des sauts';

  @override
  String get trafficLabelsHelp =>
      'Nomme chaque saut pendant l\'affichage d\'une route.';

  @override
  String get trafficClear => 'Effacer la carte de route';

  @override
  String get trafficPathHelp =>
      'Seuls les traceroutes nomment chaque relais. Les autres paquets montrent l\'expéditeur, le nombre de sauts et le dernier relais si la radio l\'indique.';

  @override
  String get trafficAdvert => 'Info du nœud';

  @override
  String get trafficDirect => 'Message direct';

  @override
  String get trafficChannel => 'Message de canal';

  @override
  String get trafficAck => 'Accusé de réception';

  @override
  String get trafficTrace => 'Traceroute';

  @override
  String get trafficOther => 'Autre';

  @override
  String get trafficListening => 'À l\'écoute des paquets…';

  @override
  String get trafficDirectHop => 'Direct';

  @override
  String get trafficHopsUnknown => 'Sauts inconnus';

  @override
  String get trafficUnnamedRelay => 'un relais inconnu';

  @override
  String trafficHeardFrom(String name) {
    return 'Entendu via $name';
  }

  @override
  String trafficHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
    );
    return '$_temp0';
  }

  @override
  String trafficNotOnMapCount(int count) {
    return '$count hors carte';
  }

  @override
  String trafficAge(int seconds) {
    return '$seconds s';
  }

  @override
  String trafficNotOnMap(String names) {
    return 'Hors carte : $names';
  }

  @override
  String trafficUnnamed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relais sans nom',
      one: '1 relais sans nom',
    );
    return '$_temp0';
  }

  @override
  String get setStaleAfter => 'Marquer les nœuds inactifs après';

  @override
  String get setStaleAfterHelp =>
      'Les nœuds non entendus depuis ce délai apparaissent comme inactifs dans Nœuds et Carte. Ils restent dans la liste.';

  @override
  String get staleOff => 'Désactivé';

  @override
  String get stale1h => '1 heure';

  @override
  String get stale6h => '6 heures';

  @override
  String get stale24h => '24 heures';

  @override
  String get stale3d => '3 jours';

  @override
  String get stale7d => '7 jours';

  @override
  String nodesStale(String age) {
    return 'inactif · $age';
  }

  @override
  String get mapShowRangeRings => 'Afficher les cercles de distance';

  @override
  String get mapHideRangeRings => 'Masquer les cercles de distance';

  @override
  String get mapRangeRingsNoPosition =>
      'Les cercles de distance ont besoin de la position de votre radio, qui n\'en a pas encore.';

  @override
  String get nodesHeardUnknown => 'Dernière écoute : inconnue';

  @override
  String mapStackMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count autres nœuds ici',
      one: 'et 1 autre nœud ici',
    );
    return '$_temp0';
  }

  @override
  String mapStackTitle(int count) {
    return '$count nœuds à cet endroit';
  }

  @override
  String get setImportNodes => 'Importer des nœuds depuis Meshtastic';

  @override
  String get setImportNodesSub =>
      'Ajoute les nœuds d\'un fichier de base de nœuds enregistré dans l\'app Meshtastic';

  @override
  String get ndbTitle => 'Importer des nœuds';

  @override
  String get ndbIntro =>
      'Ajoute les nœuds d\'une base de nœuds de l\'app Meshtastic à ceux que ce téléphone mémorise : noms, matériel, dernière écoute, positions et favoris.';

  @override
  String get ndbHowTo =>
      'Dans l\'app Meshtastic, exportez la base de nœuds. Elle enregistre un fichier nommé Meshtastic_nodedb_….json, en général dans Téléchargements.';

  @override
  String get ndbChoose => 'Choisir un fichier';

  @override
  String get ndbFileSummary => 'Dans ce fichier';

  @override
  String ndbFileFrom(String name) {
    return 'Enregistré depuis $name';
  }

  @override
  String ndbHeardByRadio(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds entendus par radio',
      one: '$count nœud entendu par radio',
    );
    return '$_temp0';
  }

  @override
  String ndbFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris',
      one: '$count favori',
    );
    return '$_temp0';
  }

  @override
  String ndbInternet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds entendus seulement par internet (MQTT)',
      one: '$count nœud entendu seulement par internet (MQTT)',
    );
    return '$_temp0';
  }

  @override
  String get ndbIncludeInternet => 'Ajouter aussi les nœuds internet (MQTT)';

  @override
  String ndbIncludeInternetSub(int limit) {
    return 'Seulement les $limit plus récents. Ils sont en général loin et hors de portée de votre radio.';
  }

  @override
  String ndbAddsTo(String radio) {
    return 'Les ajoute aux nœuds mémorisés pour $radio.';
  }

  @override
  String get ndbNothingSent =>
      'Rien n\'est envoyé à la radio. Les nœuds déjà connus gardent leur historique, et une clé de sécurité n\'est ajoutée que pour les nœuds qui n\'en ont pas encore.';

  @override
  String ndbImport(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count nœuds',
      one: 'Importer $count nœud',
    );
    return '$_temp0';
  }

  @override
  String ndbDone(int added, int updated, int keys, String radio) {
    return 'Terminé pour $radio : $added nouveaux, $updated déjà connus. $keys clés de sécurité ajoutées.';
  }

  @override
  String get ndbEmpty => 'Ce fichier ne contient aucun nœud à ajouter.';

  @override
  String get ndbNotNodeDb =>
      'Ce n\'est pas un fichier de base de nœuds Meshtastic.';

  @override
  String get ndbNewerVersion =>
      'Ce fichier vient d\'une version plus récente de l\'app Meshtastic. Mettez à jour NOTORYX Connect pour le lire.';

  @override
  String get ndbTooLarge =>
      'Ce fichier est trop volumineux pour être une base de nœuds.';

  @override
  String get ndbNotSaved =>
      'Les nœuds n\'ont pas pu être enregistrés sur ce téléphone. Rien n\'a été modifié.';

  @override
  String ndbFailed(String error) {
    return 'L\'importation a échoué : $error';
  }

  @override
  String get rsDiscardBody =>
      'Vos modifications n\'ont pas été enregistrées sur la radio.';

  @override
  String get rsKeepEditing => 'Continuer';

  @override
  String get searchTooltip => 'Rechercher';

  @override
  String get searchHint => 'Rechercher nœuds, messages, lieux…';

  @override
  String get searchStart =>
      'Recherche dans tout ce qui est sur ce téléphone : nœuds, messages, canaux, lieux, réglages et outils. Rien n\'est envoyé.';

  @override
  String searchNone(String query) {
    return 'Aucun résultat pour « $query ».';
  }

  @override
  String get searchClear => 'Effacer la recherche';

  @override
  String get searchNodes => 'Nœuds';

  @override
  String get searchMessages => 'Messages';

  @override
  String get searchChannels => 'Canaux';

  @override
  String get searchPlaces => 'Lieux';

  @override
  String get searchFeatures => 'Réglages et outils';

  @override
  String get searchRemembered => 'Mémorisé';

  @override
  String get sarneg_title => 'Mot de code SARNEG';

  @override
  String get sarneg_toolSubtitle =>
      'Envoyez coordonnées et fréquences en lettres codées';

  @override
  String get sarneg_intro =>
      'Convenez d\'un mot de 10 lettres sans lettre répétée. La première lettre vaut 0, la suivante 1, et ainsi de suite : les chiffres d\'un message partent sous forme de lettres.';

  @override
  String get sarneg_notEncryption =>
      'SARNEG cache les nombres (coordonnées, fréquences, heures) à un auditeur occasionnel. Ce n\'est pas du chiffrement : quelqu\'un qui entend quelques messages peut deviner le mot. Utilisez des canaux privés pour tout ce qui compte.';

  @override
  String get sarneg_noWord =>
      'Aucun mot de code sur ce téléphone pour l\'instant.';

  @override
  String get sarneg_typeWord => 'Saisir un mot';

  @override
  String get sarneg_scanOrPaste => 'Scanner ou coller';

  @override
  String get sarneg_change => 'Modifier';

  @override
  String get sarneg_share => 'Partager';

  @override
  String get sarneg_forget => 'Oublier';

  @override
  String get sarneg_forgetTitle => 'Oublier les mots de code ?';

  @override
  String get sarneg_forgetBody =>
      'Les messages déjà reçus restent tels quels, mais ce téléphone ne pourra plus les décoder.';

  @override
  String get sarneg_cancel => 'Annuler';

  @override
  String get sarneg_save => 'Enregistrer';

  @override
  String get sarneg_done => 'Terminé';

  @override
  String get sarneg_todayWord => 'Mot du jour';

  @override
  String get sarneg_todayWordDated => 'Mot du jour (daté)';

  @override
  String get sarneg_show => 'Afficher le mot';

  @override
  String get sarneg_hide => 'Masquer le mot';

  @override
  String get sarneg_datedTitle => 'Mots pour certains jours';

  @override
  String get sarneg_datedHint =>
      'Ces jours-là, le mot daté remplace le mot principal. Les jours passés sont supprimés.';

  @override
  String get sarneg_addDay => 'Ajouter un jour';

  @override
  String sarneg_removeDay(String day) {
    return 'Supprimer $day';
  }

  @override
  String get sarneg_dayPickerHelp => 'Jour pour ce mot';

  @override
  String sarneg_wordForDay(String day) {
    return 'Mot pour le $day';
  }

  @override
  String sarneg_maxDated(int count) {
    return 'Au plus $count mots datés';
  }

  @override
  String get sarneg_setTitle => 'Définir le mot de code';

  @override
  String get sarneg_changeTitle => 'Modifier le mot de code';

  @override
  String get sarneg_problemLength => 'Utilisez exactement 10 lettres';

  @override
  String get sarneg_problemLetters => 'Utilisez uniquement les lettres A à Z';

  @override
  String get sarneg_problemRepeats =>
      'Aucune lettre ne doit apparaître deux fois';

  @override
  String get sarneg_tryTitle => 'Coder ou décoder à la main';

  @override
  String get sarneg_numbersToEncode => 'Nombres à coder';

  @override
  String get sarneg_lettersToDecode => 'Lettres à décoder';

  @override
  String get sarneg_copy => 'Copier';

  @override
  String get sarneg_copied => 'Copié';

  @override
  String get sarneg_shareTitle => 'Partager le mot de code';

  @override
  String get sarneg_shareBody =>
      'Montrez-le à votre équipe en personne. Quiconque le scanne peut lire vos messages SARNEG.';

  @override
  String get sarneg_copyText => 'Copier en texte';

  @override
  String get sarneg_copiedPrivate =>
      'Copié. Collez-le uniquement dans un endroit privé.';

  @override
  String get sarneg_importTitle => 'Recevoir un mot de code';

  @override
  String get sarneg_scanQr => 'Scanner le code QR';

  @override
  String get sarneg_pasteLabel => 'Ou collez le texte';

  @override
  String get sarneg_useWord => 'Utiliser ce mot';

  @override
  String get sarneg_saved => 'Mot de code enregistré';

  @override
  String get sarneg_badShare => 'Ce n\'est pas un mot de code SARNEG valide';

  @override
  String get sarneg_cameraOff =>
      'Caméra indisponible. Collez le texte ci-dessous.';

  @override
  String get sarneg_composeTitle => 'Envoyer des nombres en SARNEG';

  @override
  String get sarneg_composeHint =>
      'Les chiffres partent en lettres codées. Les autres mots sont envoyés tels quels.';

  @override
  String get sarneg_numbersToSend => 'Nombres à envoyer';

  @override
  String get sarneg_addPosition => 'Ajouter ma position';

  @override
  String get sarneg_goesOutAs => 'Partira comme';

  @override
  String get sarneg_putInMessage => 'Insérer dans le message';

  @override
  String get sarneg_needWord =>
      'Définissez d\'abord le mot de code de votre équipe. Tous ceux qui doivent lire les nombres ont besoin du même mot.';

  @override
  String get sarneg_locationOff =>
      'La localisation est désactivée pour cette app';

  @override
  String get sarneg_noFix => 'Pas encore de position. Réessayez à découvert.';

  @override
  String get sarneg_composeTooltip => 'Envoyer des nombres en SARNEG';

  @override
  String get sarneg_tapToDecode => 'SARNEG · touchez pour décoder';

  @override
  String get sarneg_noWordSet => 'SARNEG · aucun mot de code';

  @override
  String sarneg_decoded(String text) {
    return 'Décodé : $text';
  }

  @override
  String get sarneg_decodeA11y => 'Décoder les nombres SARNEG';

  @override
  String get tabMore => 'Plus';

  @override
  String get bgTitle => 'Arrière-plan';

  @override
  String get bgKindTheme => 'Halo du thème';

  @override
  String get bgKindSolid => 'Couleur';

  @override
  String get bgKindLinear => 'Dégradé';

  @override
  String get bgKindMesh => 'Fondu maillé';

  @override
  String get bgKindPhoto => 'Photo';

  @override
  String get bgColor1 => 'Première couleur';

  @override
  String get bgColor2 => 'Deuxième couleur';

  @override
  String bgColorN(int index) {
    return 'Couleur $index';
  }

  @override
  String get bgDim => 'Assombrir';

  @override
  String get bgBlur => 'Flou';

  @override
  String get bgChoosePhoto => 'Choisir une photo';

  @override
  String get bgReset => 'Revenir à l\'arrière-plan du thème';

  @override
  String get bgHint =>
      'Les cartes en verre dépoli se posent dessus. Augmentez Assombrir si le texte est difficile à lire.';

  @override
  String get bgPreviewTitle => 'Aperçu';

  @override
  String get bgPreviewBody => 'Voici le texte sur une carte en verre.';

  @override
  String get bgPhotoNotBackedUp =>
      'La photo reste sur ce téléphone et n\'est pas incluse dans les sauvegardes.';

  @override
  String get bgPhotoFailed =>
      'Impossible d\'utiliser cette photo. Essayez-en une autre.';

  @override
  String get nlMenu => 'Photo ou couleur';

  @override
  String nlTitle(String name) {
    return 'Apparence de $name';
  }

  @override
  String get nlHint =>
      'Uniquement sur ce téléphone. Jamais envoyé sur le maillage.';

  @override
  String get nlChoosePhoto => 'Choisir une photo';

  @override
  String get nlRemovePhoto => 'Retirer la photo';

  @override
  String get nlClear => 'Utiliser l\'apparence par défaut';

  @override
  String nlColorN(int index) {
    return 'Couleur $index';
  }

  @override
  String get nlPhotoFailed =>
      'Impossible d\'utiliser cette photo. Essayez-en une autre.';

  @override
  String get snsTitle => 'Capteurs';

  @override
  String get snsNone => 'Aucune mesure de capteur de votre radio.';

  @override
  String get chatJumpLatest => 'Aller au dernier message';

  @override
  String get pvSent9 =>
      'Demandes des pages web liées dans les discussions, uniquement si vous activez l\'aperçu des liens ; le site voit votre adresse IP';

  @override
  String get tlgTitle => 'Journal de trace';

  @override
  String get tlgToolSub =>
      'Enregistrez votre parcours, exportez-le en GPX ou soyez averti si vous vous en écartez';

  @override
  String get tlgSources =>
      'Les points viennent du GPS de votre radio quand elle est connectée, et de la position de ce téléphone quand l\'app est ouverte. Les traces restent sur ce téléphone.';

  @override
  String get tlgStart => 'Démarrer l\'enregistrement';

  @override
  String get tlgStop => 'Arrêter l\'enregistrement';

  @override
  String get tlgRecording => 'Enregistrement';

  @override
  String tlgStats(int points, String distance, String time) {
    return '$points points • $distance • $time';
  }

  @override
  String get tlgSaved => 'Traces enregistrées';

  @override
  String get tlgEmpty =>
      'Aucune trace. Lancez un enregistrement avant de partir.';

  @override
  String get tlgShowMap => 'Afficher sur la carte';

  @override
  String get tlgOnMap => 'Ajoutée à la carte comme calque.';

  @override
  String get tlgMapFailed => 'Impossible d\'ajouter cette trace à la carte.';

  @override
  String get tlgExport => 'Exporter en GPX';

  @override
  String tlgWatchAt(String distance) {
    return 'M\'avertir si je m\'écarte de plus de $distance';
  }

  @override
  String get tlgUnwatch => 'Arrêter l\'alerte d\'écart';

  @override
  String tlgWatching(String name, String distance) {
    return 'Surveillance de $name : alerte au-delà de $distance';
  }

  @override
  String get tlgWaitingFix => 'En attente d\'une position.';

  @override
  String tlgOffNow(String distance) {
    return 'Vous en êtes à $distance.';
  }

  @override
  String get tlgDelete => 'Supprimer';

  @override
  String get tlgDeleteQ => 'Supprimer cette trace ?';

  @override
  String tlgDefaultName(String date) {
    return 'Trace $date';
  }

  @override
  String tlgPhoneLocationOff(String reason) {
    return 'La position du téléphone est désactivée ($reason). Le GPS de la radio peut encore enregistrer.';
  }

  @override
  String get tlgOffTitle => 'Hors de votre itinéraire';

  @override
  String tlgOffBody(String distance, String name) {
    return 'Vous êtes à $distance de $name.';
  }

  @override
  String get gdTitle => 'Guide de terrain';

  @override
  String get gdToolSub =>
      'Les bases du maillage, batteries par temps froid, solaire et antennes';

  @override
  String get gdSecMesh => 'Rejoindre le maillage';

  @override
  String get gdMesh1 =>
      'Votre téléphone parle à votre radio en Bluetooth, USB ou Wi-Fi ; la radio parle au maillage en LoRa. Les messages fonctionnent sans réseau mobile.';

  @override
  String get gdMesh2 =>
      'Chaque radio qui entend un message peut le relayer. Chaque relais est un saut, et la limite de sauts (3 par défaut) fixe sa portée.';

  @override
  String get gdMesh3 =>
      'Gardez le rôle Client sauf si votre radio est en hauteur et toujours allumée. Trop de routeurs dégradent le maillage.';

  @override
  String get gdMesh4 =>
      'Écrivez des messages courts et ne saturez pas les canaux chargés : chaque message utilise du temps d’antenne partagé.';

  @override
  String get gdSecCold => 'Batteries par temps froid';

  @override
  String get gdCold1 =>
      'Ne chargez pas les batteries lithium sous zéro (0 °C / 32 °F) : cela les abîme définitivement.';

  @override
  String get gdCold2 =>
      'Portez la radio sous votre veste. Le froid réduit la capacité, mais elle revient quand la batterie se réchauffe.';

  @override
  String get gdCold3 =>
      'Pour les sites fixes en climat froid, le LiFePO4 tient mieux que le lithium-ion ; un boîtier isolé ou chauffé aide dans les deux cas.';

  @override
  String get gdSecSolar => 'Solaire pour nœuds fixes';

  @override
  String get gdSolar1 =>
      'Un nœud consomme peu, mais dimensionnez panneau et batterie pour la semaine la plus sombre de l’hiver, pas pour un jour d’été.';

  @override
  String get gdSolar2 =>
      'Orientez le panneau vers l’équateur et inclinez-le fortement en hiver ; gardez-le sans neige ni ombre.';

  @override
  String get gdSecAntenna => 'Antennes et emplacement';

  @override
  String get gdAnt1 =>
      'La hauteur bat la puissance : une radio à quelques mètres du sol porte bien plus loin qu’une radio sur un bureau.';

  @override
  String get gdAnt2 =>
      'Gardez l’antenne verticale et loin du métal, et utilisez-en une faite pour votre bande (par exemple 868 MHz en Europe, 915 MHz aux États-Unis). N’émettez jamais sans antenne.';

  @override
  String get gdSecMore => 'En savoir plus';

  @override
  String get gdMore => 'Documentation Meshtastic : meshtastic.org/docs';

  @override
  String get tgSection => 'Un autre problème ?';

  @override
  String get tgNoDelivery => 'Les messages n’arrivent pas';

  @override
  String get tgHearNobody => 'Je n’entends personne';

  @override
  String get tgStartHere => 'Commencez ici';

  @override
  String get tgOk => 'OK';

  @override
  String get tgProblem => 'Problème';

  @override
  String get tgUnchecked => 'Impossible à vérifier';

  @override
  String get tgAllOk =>
      'Toutes les vérifications sont passées. Si cela ne marche toujours pas, regardez les étapes ci-dessous.';

  @override
  String get tgConnected => 'Votre radio est connectée';

  @override
  String get tgConnectedAdvice =>
      'Connectez d’abord votre radio : Nœuds → Rechercher des radios.';

  @override
  String get tgHeardRecently =>
      'Vos correspondants ont été entendus dans la dernière journée';

  @override
  String get tgHeardRecentlyAdvice =>
      'Quelqu’un qu’on n’entend plus est peut-être hors de portée ou éteint. Un message direct ne peut pas être confirmé avant son retour.';

  @override
  String get tgNeighbours => 'Votre radio entend d’autres nœuds';

  @override
  String get tgNeighboursAdvice =>
      'Rien entendu depuis une heure signifie que votre radio n’atteint pas le maillage d’ici. Montez l’antenne, prenez de la hauteur ou rapprochez-vous d’autres nœuds.';

  @override
  String get tgBusy => 'Le canal n’est pas saturé';

  @override
  String get tgBusyAdvice =>
      'Au-delà de 40 % d’occupation, les messages se heurtent et se perdent. Envoyez moins et vérifiez que personne à proximité ne sature le maillage.';

  @override
  String get tgSameChannel => 'Vous partagez un canal avec vos correspondants';

  @override
  String get tgSameChannelAdvice =>
      'Les messages de canal n’atteignent que les radios avec le même nom et la même clé de canal. Partagez le QR code du canal pour en être sûr.';

  @override
  String get tgHops => 'Votre limite de sauts les atteint';

  @override
  String get tgHopsAdvice =>
      'Chaque relais utilise un saut. S’ils sont loin, augmentez la limite dans Réglages de la radio → LoRa ; plus de 3 est rarement utile.';

  @override
  String get tgRegion => 'Votre radio a une région définie';

  @override
  String get tgRegionAdvice =>
      'Une radio sans région ne peut pas émettre. Choisissez la région de votre pays dans Réglages de la radio → LoRa.';

  @override
  String get tgPreset =>
      'Votre radio utilise le même préréglage que le maillage local';

  @override
  String get tgPresetAdvice =>
      'Des radios sur un autre préréglage de modem ou une autre fréquence n’entendent personne. Long Fast est le défaut ; demandez ce qu’utilise votre maillage local.';

  @override
  String get tgAntenna => 'L’antenne est montée';

  @override
  String get tgAntennaAdvice =>
      'Vérifiez que l’antenne est bien vissée. N’émettez jamais sans elle ; cela peut abîmer la radio.';

  @override
  String get bwTitle => 'Suivi des batteries';

  @override
  String get bwToolSub =>
      'Tous les nœuds qui indiquent leur batterie, les plus inquiétants en premier';

  @override
  String get bwEmpty => 'Aucun nœud n’a encore indiqué sa batterie.';

  @override
  String get bwPlugged => 'Sur alimentation externe';

  @override
  String get bwSteady => 'Stable';

  @override
  String get bwNoTrend => 'Pas encore assez de mesures pour une tendance';

  @override
  String bwRising(String rate) {
    return 'Monte d’environ $rate % par jour';
  }

  @override
  String bwDropping(String rate) {
    return 'Baisse d’environ $rate % par jour';
  }

  @override
  String bwDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'environ $days jours restants',
      one: 'environ 1 jour restant',
    );
    return '$_temp0';
  }

  @override
  String get bwUnderDay => 'moins d’un jour restant';

  @override
  String get bwPluggedShort => 'Branché';

  @override
  String svcFavBack(String name) {
    return '$name est de retour';
  }

  @override
  String svcFavBackBody(String time) {
    return 'Entendu à nouveau après $time de silence.';
  }

  @override
  String get setFavBack => 'Un favori est de retour';

  @override
  String setFavBackSub(String time) {
    return 'Quand un favori est de nouveau entendu après $time ou plus de silence';
  }

  @override
  String get setBackAfter => 'De retour après au moins';

  @override
  String get lnkPrevTitle => 'Aperçu des liens';

  @override
  String get lnkPrevSub =>
      'Affiche le titre des liens web dans les discussions. La page est téléchargée depuis internet, donc le site voit la demande de votre téléphone.';

  @override
  String get teamTitle => 'Configuration d’équipe';

  @override
  String get teamToolSub =>
      'Canaux, réglages radio et contacts de sortie dans un seul QR code';

  @override
  String get teamIntro =>
      'Tout ce qu’il faut à un coéquipier en un scan : vos canaux et leurs clés, les réglages radio et vos contacts de sortie, vous compris.';

  @override
  String get teamChannels => 'Canaux';

  @override
  String teamContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts de sortie',
      one: '1 contact de sortie',
    );
    return '$_temp0';
  }

  @override
  String get teamHowTo =>
      'Sur l’autre téléphone : Plus → Réglages → Canaux → Rejoindre avec un QR code ou un lien, puis scannez ce code.';

  @override
  String get teamAddContacts => 'Les ajouter comme contacts de sortie';

  @override
  String teamAddContactsSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajoute $count nouveaux contacts à votre sortie.',
      one: 'Ajoute 1 nouveau contact à votre sortie.',
      zero: 'Ce sont déjà vos contacts de sortie.',
    );
    return '$_temp0';
  }

  @override
  String teamAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts de sortie ajoutés.',
      one: '1 contact de sortie ajouté.',
    );
    return '$_temp0';
  }

  @override
  String get teamShareButton => 'Partager la configuration d’équipe';

  @override
  String get maTitle => 'Activité du maillage';

  @override
  String get maToolSub =>
      'Statistiques de terrain, changements du réseau et journal des paquets en direct';

  @override
  String get maTabStats => 'Stats';

  @override
  String get maTabChanges => 'Changements';

  @override
  String get maTabPackets => 'Paquets';

  @override
  String get maRealOnly =>
      'Enregistré depuis votre radio quand elle est connectée. La radio de démonstration n’est pas enregistrée.';

  @override
  String get maLastHour => 'Dernière heure';

  @override
  String get maPackets => 'Paquets entendus';

  @override
  String get maSenders => 'Nœuds entendus';

  @override
  String get maDirect => 'Entendus en direct';

  @override
  String get maAvgHops => 'Sauts en moyenne';

  @override
  String get maSnrRange => 'Signal (SNR)';

  @override
  String get maMqtt => 'Par internet (MQTT)';

  @override
  String get maByKind => 'Par type';

  @override
  String get maBusiest => 'Les plus entendus';

  @override
  String get maNothing =>
      'Rien d’entendu pour l’instant. Connectez votre radio et laissez cet écran ouvert un moment.';

  @override
  String get maNoChanges =>
      'Aucun changement. Les nœuds qui apparaissent, se taisent, reviennent ou changent de nom s’affichent ici.';

  @override
  String maAppeared(String name) {
    return '$name est apparu';
  }

  @override
  String maQuiet(String name) {
    return '$name s’est tu';
  }

  @override
  String maBack(String name) {
    return '$name est de retour';
  }

  @override
  String maRenamed(String old, String name) {
    return '$old s’appelle maintenant $name';
  }

  @override
  String get maClear => 'Effacer les changements';

  @override
  String get maEveryone => 'tout le monde';

  @override
  String maHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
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
  String get ahTitle => 'Chasse à l’antenne';

  @override
  String get ahToolSub =>
      'Les clics accélèrent quand le signal d’un nœud s’améliore, pour orienter une antenne ou trouver un emplacement';

  @override
  String get ahPick => 'Choisissez un nœud entendu en direct';

  @override
  String get ahNoneDirect =>
      'Aucun nœud entendu en direct pour l’instant. Il faut un nœud que votre radio entend sans relais.';

  @override
  String get ahStart => 'Démarrer';

  @override
  String get ahStop => 'Arrêter';

  @override
  String get ahSound => 'Clics et vibrations';

  @override
  String get ahPing => 'Lui demander de répondre toutes les 30 s';

  @override
  String get ahPingSub =>
      'Envoie un traceroute à chaque fois. Cela consomme du temps d’antenne : laissez désactivé sur un maillage chargé ; sans cela, tout paquet du nœud compte.';

  @override
  String ahWaiting(String name) {
    return 'En attente d’une émission de $name…';
  }

  @override
  String get ahYouHear => 'Vous l’entendez';

  @override
  String get ahTheyHear => 'Il vous entend';

  @override
  String get ahBest => 'Meilleur jusqu’ici';

  @override
  String ahAgo(int seconds) {
    return 'Entendu il y a $seconds s';
  }

  @override
  String get ahLost => 'Plus entendu depuis un moment : clics arrêtés.';

  @override
  String get ahChange => 'Changer de nœud';

  @override
  String get srTitle => 'Relayer les SOS que le maillage ne porte plus';

  @override
  String get srSub =>
      'Quand un SOS NOTORYX sur un canal vous parvient sans saut restant, ou que votre radio est réglée pour ne pas rediffuser, le renvoyer une fois depuis votre radio. Consomme du temps d’antenne ; désactivé par défaut.';

  @override
  String srCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SOS relayés jusqu’ici.',
      one: '1 SOS relayé jusqu’ici.',
    );
    return '$_temp0';
  }

  @override
  String get srRelayedTitle => 'Vous avez relayé un SOS';

  @override
  String srRelayedBody(String name) {
    return 'Votre radio a relayé le SOS de $name sur le même canal.';
  }

  @override
  String get trlTitle => 'Itinéraires sur sentiers';

  @override
  String get trlToolSub =>
      'Planifiez des itinéraires à pied sans réseau, sur des sentiers téléchargés à l’avance';

  @override
  String get trlIntro =>
      'Téléchargez les sentiers autour de vous tant que vous avez du réseau. Ensuite, planifiez des itinéraires à pied n’importe où dans cette zone, sans aucun réseau.';

  @override
  String get trlPlanSection => 'Planifier un itinéraire depuis votre position';

  @override
  String get trlTo =>
      'Vers : un sommet, un refuge, un départ de sentier ou un point enregistré';

  @override
  String get trlNoAreas => 'Téléchargez d’abord une zone, ci-dessous.';

  @override
  String get trlAreasSection => 'Zones téléchargées';

  @override
  String get trlDownloadHint =>
      'Les sentiers et lieux viennent d’OpenStreetMap. Le téléchargement envoie les limites de la zone au service Overpass, qui voit votre adresse IP.';

  @override
  String trlWithin(String distance) {
    return 'À $distance';
  }

  @override
  String get trlDownload => 'Télécharger les sentiers autour de moi';

  @override
  String get trlSaved =>
      'Zone enregistrée. Elle fonctionne désormais sans réseau.';

  @override
  String trlAreaName(String date) {
    return 'Sentiers proches, $date';
  }

  @override
  String get trlNoPosition =>
      'Pas encore de position. Connectez une radio avec GPS ou autorisez la position du téléphone.';

  @override
  String get trlTooLarge =>
      'Cette zone est trop grande pour un seul téléchargement.';

  @override
  String get trlFull => 'Pas assez de place : supprimez d’abord une zone.';

  @override
  String get trlNoTrails => 'Aucun sentier ni lieu trouvé ici.';

  @override
  String get trlFailed =>
      'Téléchargement impossible. Vérifiez la connexion internet et réessayez.';

  @override
  String get trlNoArea =>
      'Vous et ce lieu n’êtes pas dans la même zone téléchargée.';

  @override
  String get trlStartFar =>
      'Vous êtes à plus de 500 m de tout sentier téléchargé.';

  @override
  String get trlEndFar =>
      'Ce lieu est à plus de 500 m de tout sentier téléchargé.';

  @override
  String get trlNotConnected =>
      'Aucun sentier de cette zone ne mène à ce lieu.';

  @override
  String get trlDamaged =>
      'Les données de cette zone sont endommagées. Supprimez-la et téléchargez-la à nouveau.';

  @override
  String trlRouteTo(String name) {
    return 'Itinéraire vers $name';
  }

  @override
  String trlRouteStats(String distance, String time) {
    return '$distance • environ $time à allure tranquille';
  }

  @override
  String get trlNoClimb =>
      'La durée ne compte pas le dénivelé ; prévoyez plus en montagne.';

  @override
  String get trlKindPeak => 'Sommet';

  @override
  String get trlKindPass => 'Col';

  @override
  String get trlKindSpring => 'Source';

  @override
  String get trlKindHut => 'Refuge';

  @override
  String get trlKindCampsite => 'Camping';

  @override
  String get trlKindViewpoint => 'Point de vue';

  @override
  String get trlKindShelter => 'Abri';

  @override
  String get trlKindTrailhead => 'Départ de sentier';

  @override
  String get trlKindTown => 'Localité';

  @override
  String get trlKindLocality => 'Lieu-dit';

  @override
  String get trlKindWaypoint => 'Point enregistré';

  @override
  String get pvSent10 =>
      'Les limites d’une zone au service Overpass d’OpenStreetMap, uniquement quand vous téléchargez des sentiers ; il voit votre adresse IP';

  @override
  String get homeFieldTools => 'Outils de terrain';

  @override
  String get sarneg_wordHidden => 'Mot de code masqué';

  @override
  String get sarneg_randomWord => 'Mot aléatoire';

  @override
  String get sarneg_wellKnownWord =>
      'Ce mot figure dans des guides publics : n’importe qui peut l’essayer. Un mot aléatoire est plus sûr.';

  @override
  String get sarneg_clipboardClears =>
      'Le presse-papiers est vidé dans 1 minute. Certains claviers gardent leur propre historique du presse-papiers ; effacez-le dans le clavier si besoin.';

  @override
  String get sarneg_autoClear => 'S’efface après 1 minute sans saisie.';

  @override
  String get sarneg_optionsTitle => 'Options';

  @override
  String get sarneg_keepZone => 'Laisser la zone de grille en clair';

  @override
  String get sarneg_keepZoneHint =>
      '17S 4823 part sous la forme 17s KSAC. La zone est rarement secrète, et d’autres outils SARNEG la lisent ainsi.';

  @override
  String get sarneg_noMarker => 'Envoyer sans le repère [SARNEG]';

  @override
  String get sarneg_noMarkerHint =>
      'Les auditeurs ne voient pas que des chiffres sont cachés. Votre équipe doit activer « Décoder les messages sans repère ».';

  @override
  String get sarneg_readUnmarked => 'Décoder les messages sans repère';

  @override
  String get sarneg_readUnmarkedHint =>
      'Un message sans repère reçoit une ligne de décodage lorsque toutes ses majuscules appartiennent au mot du jour.';

  @override
  String get sarneg_wipeAfter => 'Supprimer tous les mots après une date';

  @override
  String get sarneg_wipeAfterOff =>
      'Désactivé. Les mots datés sont supprimés une fois leur jour passé.';

  @override
  String sarneg_wipeAfterSet(String day) {
    return 'Tous les mots sont supprimés après le $day.';
  }

  @override
  String get sarneg_remove => 'Retirer';

  @override
  String get sarneg_sardotTitle => 'Point de référence SARDOT';

  @override
  String get sarneg_sardotHint =>
      'Envoyez un cap et une distance depuis un point secret au lieu d’une position. Convenez du point en personne : il n’est jamais envoyé.';

  @override
  String get sarneg_sardotSet => 'Point de référence défini';

  @override
  String get sarneg_sardotNone => 'Aucun point de référence';

  @override
  String get sarneg_useMyPosition => 'Ma position';

  @override
  String get sarneg_typePoint => 'Saisir un point';

  @override
  String get sarneg_pointLabel => 'Latitude, longitude';

  @override
  String get sarneg_pointInvalid =>
      'Saisissez latitude, longitude, par exemple 41.33, -73.09';

  @override
  String get sarneg_addSardot => 'Ajouter SARDOT depuis ma position';

  @override
  String get sarneg_showOnMap => 'Afficher sur la carte';

  @override
  String get sarneg_mapTitle => 'Position décodée';

  @override
  String get sarneg_authTitle => 'Nombre et lettre du jour';

  @override
  String get sarneg_authHint =>
      'Défi et réponse : on vous donne un nombre, vous répondez celui qui complète jusqu’au nombre du jour. Gardé sur ce téléphone uniquement.';

  @override
  String get sarneg_numberOfDay => 'Nombre du jour (0 à 99)';

  @override
  String get sarneg_letterOfDay => 'Lettre du jour';

  @override
  String get sarneg_notSet => 'Non défini';

  @override
  String get sarneg_numberInvalid => 'Utilisez un nombre de 0 à 99';

  @override
  String get sarneg_letterInvalid => 'Utilisez une lettre de A à Z';

  @override
  String get sarneg_challenge => 'Nombre annoncé';

  @override
  String sarneg_reply(int number) {
    return 'Réponse : $number';
  }

  @override
  String get sarneg_noReply =>
      'Aucune réponse valable : ce nombre est plus grand que le nombre du jour.';

  @override
  String get sarneg_maybeUnmarked => 'Peut-être SARNEG · touchez pour décoder';

  @override
  String get sarneg_guideTitle => 'SARNEG ou vrai chiffrement ?';

  @override
  String get sarneg_guideBody =>
      'SARNEG remplace les chiffres par des lettres à l’aide d’un mot partagé. Quiconque entend quelques messages peut deviner le mot : il ne cache donc les nombres qu’à un auditeur occasionnel. Ce n’est pas du chiffrement.\n\nPour un vrai secret, utilisez un canal privé avec sa propre clé. La radio chiffre tout ce qui y passe, et seules les personnes ayant la clé peuvent le lire.\n\nSARNEG reste utile en plus : sur les canaux partagés ou publics, via les relais et les ponts, dans les journaux et les captures d’écran, et face à quelqu’un qui a la clé du canal mais pas le mot de code.';

  @override
  String get frHopDirect => 'direct';

  @override
  String get frHopRelayed => 'relayé';

  @override
  String get frHopUnknown => 'sauts inconnus';

  @override
  String frDriveReading(String node, String hops, String snr, String rssi) {
    return 'Nœud $node • $hops • SNR $snr • RSSI $rssi';
  }

  @override
  String get drvTitle => 'Trajet';

  @override
  String get drvToolSub => 'Cartographiez la portée du maillage en roulant';

  @override
  String get drvOpen => 'Ouvrir l\'écran de trajet';

  @override
  String get drvName => 'Nom du trajet (facultatif)';

  @override
  String get drvStart => 'Démarrer le trajet';

  @override
  String get drvStop => 'Arrêter le trajet';

  @override
  String get drvPausedTitle => 'Trajet en pause';

  @override
  String get drvPausedRadio =>
      'La radio s’est déconnectée. Le trajet reprend tout seul quand elle se reconnecte.';

  @override
  String get drvPausedLocation =>
      'La localisation s’est arrêtée. Ouvrez l’écran du trajet pour continuer.';

  @override
  String drvPausedName(String name) {
    return 'En pause : $name';
  }

  @override
  String get drvPausedBanner =>
      'Rien n’est enregistré tant que la radio n’est pas revenue. Le trajet reprend tout seul quand cette radio se reconnecte, ou terminez le maintenant.';

  @override
  String get drvResume => 'Reprendre le trajet';

  @override
  String get drvFinish => 'Terminer le trajet';

  @override
  String get drvRecording => 'Enregistrement';

  @override
  String get drvScreenOff =>
      'Le GPS continue écran éteint jusqu\'à l\'arrêt du trajet.';

  @override
  String get drvNotConnected => 'Connectez une radio pour démarrer un trajet.';

  @override
  String drvShowing(String name) {
    return 'Sur la carte : $name';
  }

  @override
  String get drvMapEmpty =>
      'Aucune mesure de couverture sur ce trajet pour l\'instant.';

  @override
  String drvBands(int strong, int fair, int weak) {
    return 'Carrés : $strong forts, $fair moyens, $weak faibles';
  }

  @override
  String get drvSquareSize => 'Taille des carrés';

  @override
  String get drvShowRelayed => 'Afficher les mesures relayées';

  @override
  String get drvShowRelayedSub =>
      'Un paquet relayé prouve seulement que le signal a atteint le nœud qui l\'a relayé.';

  @override
  String get drvFollow => 'Me suivre';

  @override
  String drvStats(String distance, String duration, int readings) {
    return '$distance • $duration • $readings mesures';
  }

  @override
  String drvNodes(int nodes, int direct, int fresh) {
    return 'Nœuds entendus : $nodes • directs : $direct • nouveaux : $fresh';
  }

  @override
  String drvSquares(int squares, String snr) {
    return 'Carrés de 300 m avec couverture directe : $squares • meilleur SNR : $snr';
  }

  @override
  String get drvAlert => 'Alerte nouveau nœud';

  @override
  String get drvAlertOff => 'Désactivée';

  @override
  String get drvAlertTrip => 'Première fois sur ce trajet';

  @override
  String get drvAlertEver => 'Première fois tous trajets confondus';

  @override
  String drvNewNode(String node) {
    return 'Entendu pour la première fois sur ce trajet : $node';
  }

  @override
  String drvNewNodeEver(String node) {
    return 'Jamais entendu sur un trajet : $node';
  }

  @override
  String get drvSettingsUnknown => 'Réglages radio non enregistrés';

  @override
  String drvSlot(int slot) {
    return 'créneau $slot';
  }

  @override
  String get drvSettingsAll => 'Tous les réglages';

  @override
  String get drvSettingsFilter => 'Afficher les trajets enregistrés avec';

  @override
  String get drvDrivingView => 'Vue conduite';

  @override
  String get drvDrivingNone => 'Aucun trajet en cours.';

  @override
  String get drvDrivingAwake =>
      'L\'écran reste allumé tant que cette vue est ouverte.';

  @override
  String get drvStatTime => 'Durée';

  @override
  String get drvStatDistance => 'Distance';

  @override
  String get drvStatReadings => 'Mesures';

  @override
  String get drvStatNodes => 'Nœuds entendus';

  @override
  String get drvStatNew => 'Nouveaux nœuds';

  @override
  String get drvStatBestSnr => 'Meilleur SNR';

  @override
  String get drvOpacity => 'Opacité des carrés';

  @override
  String get drvRecenter => 'Centrer';

  @override
  String get drvSpotTitle => 'Tester le signal ici';

  @override
  String get drvSpotSub =>
      'Envoie un petit paquet qui ne peut pas être relayé à un nœud choisi et attend sa réponse jusqu\'à 30 s. Une réponse directe prouve que les deux radios s\'atteignent d\'ici. Avec ou sans trajet.';

  @override
  String get drvSpotNotConnected =>
      'Connectez une radio pour tester le signal.';

  @override
  String get drvSpotNone =>
      'Aucun nœud entendu directement ces 2 dernières heures.';

  @override
  String drvSpotTwoWay(String node) {
    return '$node a répondu directement : liaison dans les deux sens ici.';
  }

  @override
  String drvSpotRelayed(String node) {
    return '$node a répondu par un autre nœud.';
  }

  @override
  String drvSpotNoAnswer(String node) {
    return 'Pas de réponse de $node.';
  }

  @override
  String get drvAutoStart => 'Démarrer un trajet quand la radio se connecte';

  @override
  String get drvAutoStartSub =>
      'Désactivé par défaut. Nécessite l\'accès à la position. Un trajet déjà ouvert continue à la place.';

  @override
  String get drvSaved => 'Trajets enregistrés';

  @override
  String get drvEmpty => 'Aucun trajet enregistré pour l\'instant.';

  @override
  String get drvShowOnMap => 'Afficher sur la carte';

  @override
  String get drvRename => 'Renommer';

  @override
  String get drvSave => 'Enregistrer';

  @override
  String get drvDelete => 'Supprimer';

  @override
  String drvDeleteQ(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get drvDeleteBody =>
      'Ses mesures et son tracé sont supprimés de ce téléphone. Action irréversible.';

  @override
  String get drvDeleted => 'Trajet supprimé.';

  @override
  String get drvGuide => 'Fonctionnement des trajets';

  @override
  String get drvGuideDirectTitle => 'Direct et relayé';

  @override
  String get drvGuideDirect =>
      'Un paquet direct vient tout droit du nœud émetteur : il prouve que votre radio et ce nœud se joignent d\'ici. Un paquet relayé est passé par un autre nœud et prouve seulement que vous joignez ce relais. La carte compte les mesures directes, plus les anciennes mesures enregistrées avant le suivi des sauts. Les paquets venus par internet ne comptent jamais.';

  @override
  String get drvGuideListenTitle => 'Écoute seule';

  @override
  String get drvGuideListen =>
      'Un trajet ne fait qu\'écouter : votre radio n\'envoie rien de plus et n\'ajoute aucun trafic au maillage. Les nœuds apparaissent quand ils émettent d\'eux-mêmes.';

  @override
  String get drvGuideAntennaTitle => 'Antenne';

  @override
  String get drvGuideAntenna =>
      'Placez la radio le plus haut possible, antenne verticale, idéalement hors de la voiture ou contre une vitre. Une radio au plancher ou dans une poche entend bien moins, et la carte le montrera.';

  @override
  String get drvGuidePrivacyTitle => 'Confidentialité';

  @override
  String get drvGuidePrivacy =>
      'Les trajets restent sur ce téléphone. Les positions sont toujours celles de votre téléphone, jamais celles d\'un autre nœud. Rien n\'est envoyé en ligne ; partager un fichier de trajet est votre choix.';

  @override
  String get drvExport => 'Exporter ce trajet';

  @override
  String get drvTrim => 'Omettre les premiers et derniers 500 m';

  @override
  String get drvTrimSub =>
      'Le fichier ne montre pas où vous êtes parti et arrivé, comme votre domicile ou votre travail.';

  @override
  String get drvDriveFile => 'Fichier de trajet';

  @override
  String get drvExportEmpty =>
      'Plus rien à exporter. Désactivez l\'omission des 500 m pour un trajet court.';

  @override
  String get drvImport => 'Importer';

  @override
  String drvImportedName(String name) {
    return '$name (importé)';
  }

  @override
  String drvImported(int count) {
    return 'Trajet importé avec $count mesures.';
  }

  @override
  String drvImportBad(String reason) {
    return 'Ce fichier ne peut pas être importé : $reason';
  }

  @override
  String get drvImportUnreadable => 'Le fichier n\'a pas pu être lu.';

  @override
  String get drvCheck => 'Vérification bidirectionnelle (émet)';

  @override
  String get drvCheckSub =>
      'Désactivée par défaut. Au plus toutes les 30 s et tous les 25 m, envoie un petit paquet non relayable à un nœud choisi et attend sa réponse. Une réponse directe prouve que les deux radios se joignent ici. Ignore les lieux avec une mesure directe de moins de 7 jours et se met en pause si le canal est chargé. N\'émet jamais à tous.';

  @override
  String get drvCheckNoCandidates =>
      'Aucun nœud entendu en direct sur ce trajet pour l\'instant.';

  @override
  String get drvCheckTarget => 'Nœud à vérifier (entendu en direct)';

  @override
  String get drvCheckPickTarget => 'Choisissez un nœud pour commencer.';

  @override
  String get drvCheckWaiting => 'En attente de réponse…';

  @override
  String drvCheckBusy(int percent) {
    return 'En pause : le canal est occupé à plus de $percent %.';
  }

  @override
  String get drvCheckReady => 'Les vérifications partent au fil du trajet.';

  @override
  String drvCheckResults(int twoWay, int relayed, int none) {
    return 'Réponse directe : $twoWay • via un autre nœud : $relayed • sans réponse : $none';
  }

  @override
  String get deliveryWhyNoKey =>
      'Ta radio n\'a pas encore sa clé. Ouvre son nœud, demande les infos du nœud, puis renvoie.';

  @override
  String get deliveryWhyTheyLackYourKey =>
      'Sa radio n\'a pas encore ta clé. Demande-lui de récupérer les infos de ton nœud, puis renvoie.';

  @override
  String get deliveryWhyKeyMismatch =>
      'Sa radio n\'a pas pu le déchiffrer ; l\'un de vous a peut-être une nouvelle clé. Demandez les infos de nœud sur les deux radios.';

  @override
  String get deliveryWhyNoRoute =>
      'Ta radio ne peut pas l\'atteindre pour l\'instant. Réessaie depuis un point plus haut ou quand il est actif.';

  @override
  String get deliveryWhyNoReply =>
      'Pas de réponse après plusieurs essais. Il est peut-être hors de portée ou éteint. Réessaie plus tard.';

  @override
  String get deliveryWhyTooLong =>
      'Trop long pour un seul paquet radio. Raccourcis-le et renvoie.';

  @override
  String get deliveryWhyAirtimeLimit =>
      'Ta radio a atteint sa limite légale de temps d\'émission. Attends quelques minutes, puis renvoie.';

  @override
  String get deliveryWhyNoChannel =>
      'L\'une des radios n\'a pas ce canal. Vérifie que vous partagez le même canal.';

  @override
  String get deliveryWhyRateLimited =>
      'Envoyé trop vite. Attends un instant, puis renvoie.';

  @override
  String get deliveryWhyRejected => 'Sa radio a refusé le message.';

  @override
  String get deliveryWhyRadioError =>
      'Ta radio n\'a pas pu l\'émettre. Vérifie la radio, puis renvoie.';

  @override
  String deliveryWhyUnknown(int code) {
    return 'La radio a signalé l\'erreur $code.';
  }

  @override
  String get ndPointTo => 'Me guider vers lui';

  @override
  String get ndCheckTerrain => 'Vérifier le relief';

  @override
  String get ndNoPositionTools =>
      'Aucune position partagée pour l’instant, donc Me guider vers lui et Vérifier le relief sont désactivés.';

  @override
  String get ndPositionApprox => 'Position partagée';

  @override
  String ndPositionApproxValue(String distance) {
    return 'Approximative, à environ $distance';
  }

  @override
  String lpApproximate(String name, String distance) {
    return '$name ne partage qu\'une position approximative (à environ $distance) : cette vérification n\'est qu\'indicative.';
  }

  @override
  String get ncTitle => 'Me guider vers lui';

  @override
  String get ncPoints => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String get ncOnTarget => 'Droit devant';

  @override
  String ncTurnLeft(int degrees) {
    return 'Tournez de $degrees° à gauche';
  }

  @override
  String ncTurnRight(int degrees) {
    return 'Tournez de $degrees° à droite';
  }

  @override
  String ncBearing(int degrees, String point) {
    return 'Cap $degrees° $point';
  }

  @override
  String ncNoTarget(String name) {
    return '$name n\'a pas encore partagé sa position.';
  }

  @override
  String get ncNoPosition =>
      'Aucune position de départ. Utilisez la position du téléphone ou attendez que cette radio capte le GPS.';

  @override
  String get ncNoCompass =>
      'Cet appareil n\'a pas de boussole : le nord est en haut. Tournez-vous vers le cap indiqué.';

  @override
  String get ncCalibrate =>
      'La boussole doit être calibrée : décrivez un huit avec le téléphone.';

  @override
  String get ncFromPhone => 'Mesuré depuis la position de ce téléphone.';

  @override
  String get ncFromRadio => 'Mesuré depuis la position de cette radio.';

  @override
  String get ncUsePhone => 'Utiliser la position du téléphone';

  @override
  String get ncPrivacy =>
      'La position et la boussole du téléphone ne servent que sur ce téléphone, tant que cette page est ouverte. Rien n\'est envoyé.';

  @override
  String ncApproximate(String name, String distance) {
    return '$name ne partage qu\'une position approximative (à environ $distance). Suivez la flèche comme direction générale.';
  }

  @override
  String ncRadioApproximate(String distance) {
    return 'La position de votre radio n\'est qu\'approximative (à environ $distance) : la flèche peut être décalée. Touchez Utiliser la position du téléphone pour plus de précision.';
  }

  @override
  String get inboundTracesTitle => 'Traceroutes vers cette radio';

  @override
  String get inboundTracesEmpty =>
      'Aucun pour l\'instant. Quand un autre nœud trace une route vers vous, elle apparaît ici avec les relais traversés.';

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
  String get regionSetupTitle => 'Configurer cette radio';

  @override
  String get regionSetupIntro =>
      'Cette radio n\'a pas encore de région, elle ne peut donc pas émettre. Choisissez la région où vous êtes ; elle fixe les fréquences et la puissance légales. La radio redémarre après l\'enregistrement.';

  @override
  String get regionSetupSuggested =>
      'Suggérée pour le pays de votre téléphone. Vérifiez qu\'elle convient à votre position.';

  @override
  String get regionSetupCheckLaw =>
      'Utilisez la région où la radio est utilisée ; une mauvaise peut être illégale.';

  @override
  String get regionSetupSave => 'Enregistrer et redémarrer la radio';

  @override
  String regionSetupFailed(String error) {
    return 'Enregistrement impossible : $error';
  }

  @override
  String get regionSetupDone => 'Région enregistrée';

  @override
  String get regionSetupRestart =>
      'La radio redémarre et se reconnectera d\'elle-même.';

  @override
  String get regionSetupFindMeshes => 'Trouver des réseaux à proximité';

  @override
  String get regionSetupBannerTitle => 'Aucune région définie';

  @override
  String get regionSetupBannerBody =>
      'Cette radio ne peut pas émettre tant qu\'elle n\'a pas de région.';

  @override
  String get regionSetupBannerAction => 'Configurer';

  @override
  String get homePosOffTitle => 'Position broadcast is off';

  @override
  String get homePosOffBody =>
      'Firmware 2.8 turns off position broadcasts by default. Enable them in Position settings if you want other nodes to see your location.';

  @override
  String get homePosOffAction => 'Settings';

  @override
  String get linkScanCode => 'Scanner un code';

  @override
  String get linkNotConnect =>
      'Ce code n\'est pas un lien de connexion à une radio.';

  @override
  String get linkSerialUnsupported =>
      'Ce lien concerne un câble USB. Branchez la radio et utilisez l\'USB.';

  @override
  String get linkConnectTitle => 'Se connecter à cette radio ?';

  @override
  String get linkDisconnectTitle => 'Déconnecter la radio ?';

  @override
  String get linkDisconnectBody =>
      'Un lien demande de déconnecter la radio actuelle.';

  @override
  String linkTargetBluetooth(String address) {
    return 'Radio Bluetooth $address';
  }

  @override
  String linkTargetNetwork(String address) {
    return 'Radio réseau $address';
  }

  @override
  String linkPinBody(String pin) {
    return 'Son code PIN d\'appairage est $pin. Il sera copié pour que vous puissiez le coller quand le téléphone le demande.';
  }

  @override
  String get linkPinCopied =>
      'PIN copié. Collez-le dans la demande d\'appairage.';

  @override
  String get linkConnect => 'Se connecter';

  @override
  String get linkDisconnect => 'Déconnecter';

  @override
  String get localNameTitle => 'Nom sur ce téléphone';

  @override
  String get localNameNone => 'Non défini. Le nom propre du nœud est utilisé.';

  @override
  String localNameOwn(String name) {
    return 'Son nom propre : $name';
  }

  @override
  String localNameHint(String name) {
    return 'Affiché à la place de « $name » partout dans l\'application. Seulement sur ce téléphone ; rien n\'est envoyé au nœud.';
  }

  @override
  String get localNameClear => 'Utiliser son nom propre';

  @override
  String get cpExactNeedsKey => 'canaux privés uniquement';

  @override
  String get drvCovTitle => 'Partager avec la carte de couverture';

  @override
  String get drvCovSwitch => 'Partage de couverture';

  @override
  String get drvCovSwitchOff => 'Désactivé. Rien de vos trajets n\'est envoyé.';

  @override
  String get drvCovSwitchOn =>
      'Activé. Un trajet n\'est envoyé que lorsque vous appuyez sur Envoyer.';

  @override
  String get drvCovConsentTitle => 'Activer le partage de couverture ?';

  @override
  String get drvCovConsentSends =>
      'Envoyé lorsque vous envoyez un trajet : des zones d\'environ 1 km où votre radio a entendu un nœud directement, le quart d\'heure concerné, la force du signal et le numéro de ce nœud.';

  @override
  String get drvCovConsentNever =>
      'Jamais envoyé : votre itinéraire, vos positions exactes, vos messages ni l\'identité de votre radio.';

  @override
  String drvCovConsentEnds(int count) {
    return 'Les $count premières et les $count dernières zones de chaque trajet sont omises, pour que vos lieux de départ et d\'arrivée n\'apparaissent pas sur la carte.';
  }

  @override
  String get drvCovConsentPublic =>
      'La carte est publique. Vous pouvez effacer tout ce que vous avez envoyé à tout moment.';

  @override
  String get drvCovTurnOn => 'Activer';

  @override
  String get drvCovNotNow => 'Pas maintenant';

  @override
  String drvCovReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zones prêtes à envoyer.',
      one: '1 zone prête à envoyer.',
    );
    return '$_temp0';
  }

  @override
  String get drvCovNothing =>
      'Rien à envoyer pour ce trajet. Il est peut-être trop court, trop ancien, ou rien n\'a été entendu directement.';

  @override
  String drvCovLeftOut(int ends, int relayed) {
    return 'Omis : $ends mesures au départ et à l\'arrivée, $relayed relayées par d\'autres nœuds.';
  }

  @override
  String get drvCovUnavailable =>
      'Les zones de couverture ne peuvent pas être calculées sur cet appareil.';

  @override
  String get drvCovName => 'Nom de cartographe (facultatif)';

  @override
  String get drvCovNameHelp =>
      'Affiché aux membres de la carte à côté de vos envois. Laissez vide pour rester sans nom.';

  @override
  String get drvCovUpload => 'Envoyer ce trajet';

  @override
  String drvCovUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyé. La carte a enregistré $count mesures.',
      one: 'Envoyé. La carte a enregistré 1 mesure.',
    );
    return '$_temp0';
  }

  @override
  String drvCovSent(String date) {
    return 'Dernier envoi : $date';
  }

  @override
  String get drvCovOffline =>
      'Impossible de joindre la carte. Vérifiez votre connexion internet et réessayez.';

  @override
  String get drvCovRefused =>
      'La carte n\'a pas accepté l\'envoi. Réessayez plus tard.';

  @override
  String get drvCovCopyLink => 'Copier l\'adresse de la carte';

  @override
  String get drvCovLinkCopied => 'Adresse de la carte copiée';

  @override
  String get drvCovErase => 'Effacer mes envois';

  @override
  String get drvCovEraseQ => 'Effacer tout ce que vous avez envoyé ?';

  @override
  String get drvCovEraseBody =>
      'Cela supprime toutes les mesures que ce téléphone a envoyées à la carte de couverture. Cette action est irréversible.';

  @override
  String drvCovErased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesures effacées de la carte.',
      one: '1 mesure effacée de la carte.',
      zero: 'Rien de vous ne figurait sur la carte.',
    );
    return '$_temp0';
  }

  @override
  String get drvCovEraseFailed =>
      'Impossible d\'effacer. Vérifiez votre connexion internet et réessayez.';

  @override
  String get drvCovSwitchOnAuto =>
      'Activé. Chaque trajet est envoyé quand il se termine.';

  @override
  String get drvCovAuto => 'Toujours envoyer à la fin d’un trajet';

  @override
  String get drvCovAutoSub =>
      'Pas de question après chaque trajet. Le début et la fin restent exclus.';

  @override
  String drvCovUploadAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer $count trajets non envoyés',
      one: 'Envoyer 1 trajet non envoyé',
    );
    return '$_temp0';
  }

  @override
  String drvCovAllUploaded(int drives, int count) {
    return 'Terminé. Trajets envoyés : $drives. Relevés enregistrés : $count.';
  }

  @override
  String get drvCovAskTitle => 'Envoyer ce trajet à la carte de couverture ?';

  @override
  String get drvCovAskBody => 'Le début et la fin du trajet sont exclus.';

  @override
  String get drvCovAskUpload => 'Envoyer';

  @override
  String get pdCoverage => 'Partage de couverture';

  @override
  String get pdCoverageSub =>
      'Lorsque vous envoyez un trajet, les zones d\'environ 1 km où le maillage a été entendu vont à la carte de couverture NOTORYX. Votre itinéraire et vos positions exactes ne sont jamais envoyés. À activer dans l\'écran Trajet.';
}
