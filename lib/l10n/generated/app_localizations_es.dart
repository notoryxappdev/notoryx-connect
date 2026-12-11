// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabNodes => 'Nodos';

  @override
  String get tabChats => 'Chats';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabTools => 'Útiles';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get connOffline => 'Sin conexión';

  @override
  String get connScanning => 'Buscando';

  @override
  String get connConnecting => 'Conectando';

  @override
  String get connSyncing => 'Sincronizando';

  @override
  String get connConnected => 'Conectado';

  @override
  String get connError => 'Error';

  @override
  String radioStatus(String status) {
    return 'Radio: $status';
  }

  @override
  String radioStatusTip(String status) {
    return 'Radio: $status. Toca para gestionar.';
  }

  @override
  String get radioStatusHint => 'gestionar la radio';

  @override
  String get toolsTitle => 'Herramientas';

  @override
  String get toolsSubtitle =>
      'Utilidades para planificar, probar y gestionar un despliegue.';

  @override
  String get toolsDoctor => 'Doctor de conexión';

  @override
  String get toolsDoctorSub =>
      'Averigua por qué una radio no conecta o se desconecta';

  @override
  String get tlTitle => 'Cronología';

  @override
  String get tlToolSub =>
      'Mensajes, nodos nuevos, cambios de señal y puntos de ruta en un solo listado';

  @override
  String get tlSubtitle =>
      'Se guarda en este teléfono para cada radio. Un cambio de señal es un enlace directo que varía 6 dB o más.';

  @override
  String get tlSearch => 'Buscar en la cronología';

  @override
  String get tlClearSearch => 'Borrar búsqueda';

  @override
  String get tlKindMessages => 'Mensajes';

  @override
  String get tlKindNodes => 'Nodos nuevos';

  @override
  String get tlKindSignal => 'Cambios de señal';

  @override
  String get tlKindWaypoints => 'Puntos de ruta';

  @override
  String tlShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '$count entrada',
    );
    return '$_temp0';
  }

  @override
  String get tlEmpty =>
      'Aún no hay nada. Conecta una radio y la cronología se irá llenando con lo que se oiga en la malla.';

  @override
  String get tlNoMatch => 'Nada coincide con estos filtros.';

  @override
  String get tlYouSent => 'Enviaste un mensaje';

  @override
  String tlMessageFrom(String name) {
    return 'Mensaje de $name';
  }

  @override
  String tlNodeJoined(String name) {
    return 'Nodo nuevo: $name';
  }

  @override
  String tlSignalUp(String name, String from, String to) {
    return 'Señal mejor: $name, $from → $to dB';
  }

  @override
  String tlSignalDown(String name, String from, String to) {
    return 'Señal peor: $name, $from → $to dB';
  }

  @override
  String tlWaypoint(String name) {
    return 'Punto de ruta: $name';
  }

  @override
  String get toolsBeforeYouGo => 'Antes de salir';

  @override
  String get toolsChecklist => 'Lista de despliegue';

  @override
  String get toolsBattery => 'Autonomía de la batería';

  @override
  String get toolsBatterySub =>
      'Calcula las horas según la capacidad y el consumo medio';

  @override
  String get toolsCalculate => 'Calcular';

  @override
  String get toolsMeshTools => 'Herramientas de malla';

  @override
  String get toolsHealth => 'Estado de la malla y tiempo en el aire';

  @override
  String get toolsHealthSub =>
      'Cuánto se usa el canal y cuánto transmite tu radio';

  @override
  String get toolsLink => 'Planificador de enlaces';

  @override
  String get toolsLinkSub =>
      'Comprueba la línea de visión entre dos nodos según el terreno';

  @override
  String get toolsRange => 'Prueba de alcance';

  @override
  String get toolsRangeSub =>
      'Registra paquetes de un emisor de prueba con señal y distancia';

  @override
  String get toolsTraceroute => 'Traza de ruta';

  @override
  String get toolsStore => 'Almacenar y reenviar';

  @override
  String get toolsStoreSub =>
      'Recupera de un router los mensajes que te perdiste';

  @override
  String get toolsBeacons => 'Balizas de malla';

  @override
  String get toolsRecords => 'Registros';

  @override
  String get toolsIncident => 'Incidentes, plantillas y cobertura';

  @override
  String get toolsIncidentSub => 'Registros de campo guardados y exportaciones';

  @override
  String get toolsSignal => 'Señal';

  @override
  String get toolsTelemetry => 'Telemetría en directo';

  @override
  String get toolsNothingYet =>
      'Aún no se ha recibido nada. Los datos aparecen cuando los nodos los envían.';

  @override
  String get toolsGuide => 'Guía de señal Bluetooth';

  @override
  String get toolsGuideSub => 'Qué significan los valores de señal (RSSI)';

  @override
  String get toolsScan => 'Buscar radios';

  @override
  String get toolsCheck0 => 'Radio cargada';

  @override
  String get toolsCheck1 => 'Antena conectada';

  @override
  String get toolsCheck2 => 'Región configurada';

  @override
  String get toolsCheck3 => 'Canal principal verificado';

  @override
  String get toolsCheck4 => 'GPS y política de posición revisados';

  @override
  String toolsReady(int done, int total) {
    return '$done de $total listos';
  }

  @override
  String get toolsBatteryField => 'Batería (mAh)';

  @override
  String get toolsDrawField => 'Consumo medio (mA)';

  @override
  String toolsAboutHours(String hours) {
    return 'Unas $hours horas';
  }

  @override
  String get toolsTraceReady => 'Muestra la ruta de ida y vuelta hasta un nodo';

  @override
  String get toolsTraceOff => 'Conecta una radio para trazar rutas';

  @override
  String get tcOpen => 'Tarjeta de traza';

  @override
  String get tcTitle => 'Tarjeta de traza';

  @override
  String tcFrom(String name) {
    return 'Desde $name';
  }

  @override
  String tcTo(String name) {
    return 'Hasta $name';
  }

  @override
  String tcSentAt(String time) {
    return 'Enviada $time';
  }

  @override
  String tcRoundTrip(String seconds) {
    return 'Ida y vuelta $seconds s';
  }

  @override
  String tcRelays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repetidores',
      one: '$count repetidor',
      zero: 'Directa, sin repetidores',
    );
    return '$_temp0';
  }

  @override
  String tcDistance(String distance) {
    return 'Unos $distance según el dibujo';
  }

  @override
  String tcWeakest(String snr) {
    return 'Enlace más débil $snr';
  }

  @override
  String get tcThere => 'Ruta de ida';

  @override
  String get tcBack => 'Ruta de vuelta';

  @override
  String get tcBackUnknown => 'Este firmware no la informa';

  @override
  String get tcStart => 'Inicio';

  @override
  String get tcSnrUnknown => 'SNR desconocida';

  @override
  String get tcNoMap =>
      'No hay posiciones suficientes para dibujar la ruta. Al menos dos nodos deben tener posición conocida.';

  @override
  String tcMapLabel(String sender, String stops) {
    return 'Esquema del recorrido de ida y vuelta desde $sender por $stops';
  }

  @override
  String tcUnplaced(String names) {
    return 'Sin posición para $names, así que la línea pasa de largo.';
  }

  @override
  String get tcShareImage => 'Compartir imagen';

  @override
  String get tcShareText => 'Compartir texto';

  @override
  String get tcShareFailed => 'No se pudo abrir el menú para compartir.';

  @override
  String get toolsBeaconsSub =>
      'Escucha invitaciones de mallas cercanas y envía la tuya';

  @override
  String toolsBeaconsHeard(int count) {
    return '$count escuchadas • envía la tuya';
  }

  @override
  String toolsReporting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodos envían datos del dispositivo',
      one: '$count nodo envía datos del dispositivo',
    );
    return '$_temp0';
  }

  @override
  String get toolsTelemetryOff => 'Conecta una radio para recibir telemetría';

  @override
  String toolsBatteryPct(int pct) {
    return 'Batería $pct%';
  }

  @override
  String toolsChannelBusy(String pct) {
    return 'Canal ocupado $pct%';
  }

  @override
  String toolsTransmitting(String pct) {
    return 'Transmitiendo $pct%';
  }

  @override
  String get toolsSigExcellent => 'Excelente, muy cerca';

  @override
  String get toolsSigStrong => 'Fuerte';

  @override
  String get toolsSigUsable => 'Utilizable';

  @override
  String get toolsSigWeak => 'Débil';

  @override
  String get toolsSigVeryWeak => 'Muy débil, puede cortarse';

  @override
  String get toolsScanning => 'Buscando…';

  @override
  String toolsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos Bluetooth encontrados',
      one: '$count dispositivo Bluetooth encontrado',
    );
    return '$_temp0';
  }

  @override
  String get deliveryReceived => 'Recibido';

  @override
  String get deliveryQueued => 'En cola';

  @override
  String get deliverySent => 'Enviado';

  @override
  String get deliveryHeardByMesh => 'Escuchado por la malla';

  @override
  String get deliveryWhyNoRelay =>
      'Ninguna otra radio lo repitió. Quizá no haya nadie al alcance: sube más alto o acércate a un repetidor y envía de nuevo.';

  @override
  String get deliveryAskingForKey =>
      'Se pidió su clave. Se enviará de nuevo en un momento.';

  @override
  String get deliveryWhyDisconnected =>
      'Sin confirmar: la radio se desconectó antes de recibir el acuse. Puede que haya llegado igualmente.';

  @override
  String get whyTitle => '¿Por qué no llegó?';

  @override
  String get whyTryThis => 'Prueba esto';

  @override
  String get whyNeverHeard => 'Tu radio nunca los ha oído.';

  @override
  String get whyDirect => 'Oído directamente, sin repetidores.';

  @override
  String get whyKeyKnown => 'Tu radio tiene su clave.';

  @override
  String get whyKeyUnknown => 'Tu radio aún no tiene su clave.';

  @override
  String get whyTipKey =>
      'Espera a que su radio vuelva a aparecer en Nodos para que tu radio aprenda su clave y envía de nuevo.';

  @override
  String get whyTipTheirKey =>
      'Su radio aún no conoce la tuya. Envía un mensaje al canal para que tu radio se oiga e inténtalo de nuevo.';

  @override
  String get whyTipAway =>
      'No se les ha oído hace rato. Su radio puede estar apagada o fuera de alcance; inténtalo más tarde.';

  @override
  String get whyTipFar =>
      'Están a varios saltos. Sube más alto o acércate a un repetidor.';

  @override
  String get whyTipWeak =>
      'Su señal es débil. Sube más alto, sal al exterior o pon la antena vertical.';

  @override
  String get whyTipWait =>
      'Tu radio alcanzó su límite de envío. Espera unos minutos y envía de nuevo.';

  @override
  String get whyTipDisconnected =>
      'Vuelve a conectar la radio. Si llega un acuse, el mensaje pasa a Entregado por sí solo.';

  @override
  String get whyTipRetry =>
      'Envíalo de nuevo. A veces los mensajes chocan con otro tráfico.';

  @override
  String whyLastHeard(String ago) {
    return 'Oído por última vez $ago.';
  }

  @override
  String whyHops(int hops) {
    return 'A $hops saltos.';
  }

  @override
  String whySnr(String snr) {
    return 'Relación señal/ruido $snr dB.';
  }

  @override
  String get deliveryDelivered => 'Entregado';

  @override
  String get deliveryFailed => 'No entregado';

  @override
  String get hopsDirect => 'Directo';

  @override
  String hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos',
      one: '$count salto',
    );
    return '$_temp0';
  }

  @override
  String get chatsNoMention =>
      'Aún no se ha escuchado ningún nodo para mencionar.';

  @override
  String get chatsMentionNode => 'Mencionar un nodo';

  @override
  String get chatsViaMqttFull => 'Llegó por MQTT (internet), no por radio';

  @override
  String get chatsPathUnknown => 'El firmware del remitente no indicó la ruta';

  @override
  String get chatsHeardDirect => 'Escuchado directamente, sin repetidores';

  @override
  String chatsLastThrough(String name) {
    return ', por último a través de $name';
  }

  @override
  String chatsLastThroughEnding(String hex) {
    return ', por último a través de un nodo que termina en $hex';
  }

  @override
  String chatsCameThrough(int hops, String via) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Llegó a través de $hops repetidores$via',
      one: 'Llegó a través de $hops repetidor$via',
    );
    return '$_temp0';
  }

  @override
  String get chatsReply => 'Responder';

  @override
  String chatsReplyTo(String name) {
    return 'Respondiendo a $name';
  }

  @override
  String get chatsCancelReply => 'Cancelar respuesta';

  @override
  String get chatsReact => 'Reaccionar';

  @override
  String chatsReactEmoji(String emoji) {
    return 'Reaccionar $emoji';
  }

  @override
  String get chatsNoSignal => 'Sin lectura de señal';

  @override
  String get chatsUnpin => 'Desfijar';

  @override
  String get chatsPin => 'Fijar';

  @override
  String get chatsCopyText => 'Copiar texto';

  @override
  String get chatsCopied => 'Mensaje copiado';

  @override
  String chatsReactionFailed(String error) {
    return 'Reacción no enviada: $error';
  }

  @override
  String chatsSendFailed(String error) {
    return 'Mensaje no enviado: $error';
  }

  @override
  String get chatsYou => 'Tú';

  @override
  String get chatsYouLower => 'ti';

  @override
  String chatsChannelN(int n) {
    return 'Canal $n';
  }

  @override
  String get chatsReactHint => 'reaccionar a este mensaje';

  @override
  String get chatsViaMqtt => 'vía MQTT';

  @override
  String get chatsPinned => 'Fijados';

  @override
  String get chatsMentionsYou => 'Te menciona';

  @override
  String chatsReactions(String list) {
    return 'Reacciones: $list';
  }

  @override
  String chatsReactionFrom(String emoji, String name) {
    return '$emoji de $name';
  }

  @override
  String get chatsConnectedSub =>
      'Conectado. Los mensajes se envían al momento.';

  @override
  String get chatsOfflineSub =>
      'Sin conexión. Los mensajes esperan en cola y se envían cuando la radio se conecte.';

  @override
  String get chatsStorageProblem => 'Problema al guardar mensajes';

  @override
  String get chatsFilterShowing =>
      'Mostrando los mensajes que coinciden con tus filtros de palabras';

  @override
  String chatsFilterHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes ocultos por tus filtros de palabras',
      one: '$count mensaje oculto por tus filtros de palabras',
    );
    return '$_temp0';
  }

  @override
  String get chatsHide => 'Ocultar';

  @override
  String get chatsShow => 'Mostrar';

  @override
  String get chatsStatLink => 'Enlace';

  @override
  String get chatsOnline => 'En línea';

  @override
  String get chatsStatMessages => 'Mensajes';

  @override
  String get chatsStatQueued => 'En cola';

  @override
  String get chatsNewMessage => 'Mensaje nuevo';

  @override
  String get chatsKeyChanged => 'La clave de seguridad cambió';

  @override
  String chatsKeyChangedBody(String name) {
    return '$name muestra ahora una clave distinta. Confírmalo con su propietario antes de enviar algo privado. Abre el nodo para revisar o aceptar la clave nueva.';
  }

  @override
  String get chatsTo => 'Para';

  @override
  String get chatsEveryone => 'Todos en el canal';

  @override
  String chatsDirect(String name) {
    return 'Directo • $name';
  }

  @override
  String get chatsChannelLabel => 'Canal';

  @override
  String get chatsChannelBroadcast => 'Canal 0 • Difusión';

  @override
  String chatsChannelOffline(int n) {
    return 'Canal $n • Sin conexión';
  }

  @override
  String chatsChannelNamed(int n, String name) {
    return 'Canal $n • $name';
  }

  @override
  String get chatsDefault => 'Predeterminado';

  @override
  String chatsMessageChannel(int n) {
    return 'Mensaje al canal $n';
  }

  @override
  String chatsMessageNode(String name) {
    return 'Mensaje para $name';
  }

  @override
  String get chatsSend => 'Enviar';

  @override
  String chatsAirtime(int used, int max, String seconds) {
    return '$used/$max · ≈$seconds s en el aire';
  }

  @override
  String get chatsQuickReplies => 'Respuestas rápidas';

  @override
  String get chatsMessages => 'Mensajes';

  @override
  String get chatsHoldHint => 'Mantén pulsado un mensaje para ver más';

  @override
  String get chatsSearch => 'Buscar en el historial';

  @override
  String get chatsClearSearch => 'Borrar búsqueda';

  @override
  String get chatsNoMatches => 'Sin resultados';

  @override
  String get chatsNoMatchesBody => 'Ningún mensaje coincide con tu búsqueda.';

  @override
  String get chatsEmpty => 'Aún no hay mensajes de la malla';

  @override
  String get chatsEmptyBody =>
      'Los mensajes de canal y directos aparecen aquí cuando tu radio los escucha.';

  @override
  String get chatsNewAbove => 'Mensajes nuevos arriba';

  @override
  String get chatsAutoReplies => 'Respuestas automáticas';

  @override
  String get chatsBot => 'Modo bot';

  @override
  String get chatsBotOn =>
      'Activado. Responde a mensajes directos y a !help y !status, respetando las horas de silencio y los límites de tiempo en el aire.';

  @override
  String get chatsBotOff => 'Desactivado. No se envían respuestas automáticas.';

  @override
  String get chatsBotReply => 'Mensaje de respuesta del bot';

  @override
  String get chatsBotReplyField =>
      'Mensaje que se envía con el modo bot activado';

  @override
  String chatsBotReplyHint(String hops, String hopsEmoji, String snr) {
    return 'Puedes usar $hops para los saltos del mensaje, $hopsEmoji para lo mismo como emoji y $snr para su señal en dB.';
  }

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonConnect => 'Conectar';

  @override
  String get commonDisconnect => 'Desconectar';

  @override
  String get agoNow => 'ahora mismo';

  @override
  String agoMin(int n) {
    return 'hace $n min';
  }

  @override
  String agoHours(int n) {
    return 'hace $n h';
  }

  @override
  String agoDays(int n) {
    return 'hace $n d';
  }

  @override
  String get rssiStrong => 'Señal Bluetooth fuerte';

  @override
  String get rssiUsable => 'Señal Bluetooth utilizable';

  @override
  String get rssiWeak => 'Señal Bluetooth débil';

  @override
  String get rssiVeryWeak => 'Señal Bluetooth muy débil';

  @override
  String get heardAny => 'Cualquier momento';

  @override
  String get heardHour => '1 hora';

  @override
  String get heardDay => '24 horas';

  @override
  String get heardWeek => '7 días';

  @override
  String nodesConnectFailed(String error) {
    return 'No se pudo conectar: $error';
  }

  @override
  String nodesUsbFailed(String error) {
    return 'No se pudo conectar por USB: $error';
  }

  @override
  String nodesNotesFor(String name) {
    return 'Notas de $name';
  }

  @override
  String get nodesNotesHint => 'Ubicación, antena, observaciones…';

  @override
  String nodesConnectedTo(String name) {
    return 'Conectado a $name.';
  }

  @override
  String get nodesYourRadio => 'tu radio';

  @override
  String get nodesFindRadio =>
      'Busca tu radio cerca y conéctate por Bluetooth.';

  @override
  String get nodesRadiosFound => 'Radios encontradas';

  @override
  String get nodesMeshNodes => 'Nodos de la malla';

  @override
  String get nodesStatus => 'Estado';

  @override
  String get nodesConnProblem => 'Problema de conexión';

  @override
  String get nodesDiagnose => 'Diagnosticar';

  @override
  String get nodesNearby => 'Radios cercanas';

  @override
  String get nodesLooking => 'Buscando radios…';

  @override
  String get nodesStopScan => 'Detener búsqueda';

  @override
  String get nodesRadio => 'Radio';

  @override
  String get nodesOverUsb => 'Por USB';

  @override
  String get nodesOverWifi => 'Por Wi-Fi';

  @override
  String get nodesOverBluetooth => 'Por Bluetooth';

  @override
  String get nodesConnectWifi => 'Conectar por Wi-Fi';

  @override
  String get nodesConnectUsb => 'Conectar por USB';

  @override
  String get nodesNoRadios => 'Aún no se han encontrado radios';

  @override
  String get nodesNoRadiosBody =>
      'Enciende la radio, mantenla cerca y toca Buscar radios.';

  @override
  String get nodesTryDemo => '¿Sin radio? Prueba la demostración';

  @override
  String get nodesMeshtasticRadio => 'Radio Meshtastic';

  @override
  String get nodesBluetoothDevice => 'Dispositivo Bluetooth';

  @override
  String nodesCount(int count) {
    return 'Nodos de la malla ($count)';
  }

  @override
  String nodesCountOf(int shown, int total) {
    return 'Nodos de la malla ($shown de $total)';
  }

  @override
  String nodesNoneHeard(String window) {
    return 'Ningún nodo escuchado en: $window';
  }

  @override
  String get nodesPickLonger =>
      'Elige un periodo más largo para ver nodos anteriores.';

  @override
  String get nodesShowAll => 'Mostrar todos los nodos';

  @override
  String get nodesHealth => 'Estado de la malla';

  @override
  String get nodesDetails => 'Detalles';

  @override
  String get nodesKnown => 'Nodos conocidos';

  @override
  String get nodesWaiting => 'Pendientes de envío';

  @override
  String get nodesSignalQuality => 'Calidad de la señal';

  @override
  String nodesSignalSummary(int count, String snr) {
    return '$count mensajes escuchados • última relación señal/ruido: $snr';
  }

  @override
  String get nodesNotMeasured => 'aún sin medir';

  @override
  String nodesSignalHistory(int count) {
    return 'Historial de señal de los últimos $count mensajes';
  }

  @override
  String get nodesSignalStarts =>
      'El historial de señal empieza cuando otro nodo envía un mensaje.';

  @override
  String get nodesMeasuredFrom =>
      'Medido solo con los mensajes de texto recibidos.';

  @override
  String get nodesEncounters => 'Encuentros guardados';

  @override
  String nodesSeen(int count, String when) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visto $count veces • última: $when',
      one: 'Visto $count vez • última: $when',
    );
    return '$_temp0';
  }

  @override
  String get nodesTapNotes => 'Toca para añadir notas';

  @override
  String get nodesRemoveFav => 'Quitar de favoritos';

  @override
  String get nodesAddFav => 'Añadir a favoritos';

  @override
  String get nodesMore => 'Más';

  @override
  String get nodesFieldTools => 'Herramientas de campo';

  @override
  String get nodesFieldToolsSub =>
      'Referencia de señal, listas, copias de seguridad y más';

  @override
  String get nodesReadyBanner =>
      'Tu radio está conectada. Los nodos se actualizan en directo al escucharlos.';

  @override
  String get nodesHelpBanner =>
      'Toca Buscar radios y luego Conectar. La aplicación comprueba que sea una radio Meshtastic y descarga su lista de nodos antes de estar lista.';

  @override
  String get nodesHeardWithin => 'Mostrar nodos escuchados en';

  @override
  String get nodesWifiHelp =>
      'Para radios con Wi-Fi o Ethernet activado. El teléfono debe estar en la misma red.';

  @override
  String get nodesAddress => 'Dirección de la radio';

  @override
  String get nodesAddressHint => 'p. ej., 192.168.1.42 o meshtastic.local';

  @override
  String get nodesPort => 'Puerto';

  @override
  String get nodesLinkTcp => 'TCP';

  @override
  String get nodesLinkWebSocket => 'WebSocket';

  @override
  String get nodesWebSocketHelp =>
      'Firmware 2.8.3 o posterior en radios ESP32 y nodos Linux. Normalmente el puerto 80.';

  @override
  String get nodesPortHelp => 'Meshtastic usa el 4403';

  @override
  String get nodesUsbHelp =>
      'Conecta la radio al teléfono con un cable USB de datos (puede hacer falta un adaptador OTG). Android pedirá permiso la primera vez.';

  @override
  String nodesUsbListFailed(String error) {
    return 'No se pudieron listar los dispositivos USB: $error';
  }

  @override
  String get nodesNoUsb => 'No se encontraron dispositivos USB';

  @override
  String get nodesNoUsbBody =>
      'Comprueba que el cable transmita datos y no solo carga, y actualiza.';

  @override
  String nodesLikelyRadio(String chip) {
    return 'Probablemente una radio • $chip';
  }

  @override
  String get nodesOtherUsb => 'Otro dispositivo USB';

  @override
  String get nodesRefresh => 'Actualizar';

  @override
  String get setRadioSec => 'Radio';

  @override
  String get setRadioConfig => 'Configuración de la radio';

  @override
  String get setIdentity => 'Identidad del nodo';

  @override
  String get setChange => 'Cambiar ajustes de la radio';

  @override
  String get setChangeSub =>
      'Propietario, LoRa, canales, función del dispositivo y posición';

  @override
  String get setDeviceLora => 'Dispositivo y LoRa';

  @override
  String get setChannels => 'Canales';

  @override
  String get setModules => 'Módulos';

  @override
  String get setShareLoc => 'Compartir la ubicación del teléfono con la malla';

  @override
  String get setPrecision => 'Precisión de la ubicación';

  @override
  String get setPrecisionSub =>
      'Se redondea en este teléfono antes de enviarla';

  @override
  String get setLowPower => 'Modo de campo de bajo consumo';

  @override
  String get setApp => 'Aplicación';

  @override
  String get setWidget => 'Mostrar mensajes en el widget de inicio';

  @override
  String get setYourData => 'Tus datos';

  @override
  String get setRadioBackup => 'Copia cifrada de la radio';

  @override
  String get setRadioBackupSub =>
      'Guarda o restaura ajustes y claves de canal, protegidos con contraseña';

  @override
  String get setPhoneBackup => 'Copia de datos del teléfono';

  @override
  String get setPhoneBackupSub =>
      'Chats, nodos, puntos, registros y ajustes, para pasar a un teléfono nuevo';

  @override
  String get setPrivacy => 'Privacidad y datos';

  @override
  String get setPrivacySub =>
      'Qué se guarda y se envía; borra el historial o todos los datos del teléfono';

  @override
  String get setDemo => 'Modo de demostración';

  @override
  String get setAbout => 'Acerca de';

  @override
  String get setLicenses => 'Licencias de terceros';

  @override
  String get supportReportTitle => 'Informe de soporte';

  @override
  String get supportReportSettingsSub =>
      'Un informe de texto para enviar al pedir ayuda';

  @override
  String get supportReportIntro =>
      'Este informe ayuda a averiguar qué falló. Incluye las versiones de la app y de la radio, tus ajustes de activar o desactivar, los errores recientes de la app y el registro de conexión. La app nunca lo envía: tú eliges a dónde va.';

  @override
  String get supportReportLeftOut =>
      'No incluye: claves, mensajes, posiciones, nombres e ID de nodos, direcciones de correo ni el nombre de tu radio.';

  @override
  String get supportReportCopy => 'Copiar';

  @override
  String get supportReportCopied => 'Informe de soporte copiado.';

  @override
  String get supportReportShare => 'Compartir';

  @override
  String get supportReportPreview => 'Lo que se compartirá';

  @override
  String get setReadAloud => 'Leer mensajes en voz alta';

  @override
  String get setReadSub =>
      'Usa la voz del teléfono, también con la pantalla apagada';

  @override
  String get setMqttTitle => 'Llevar MQTT a través de este teléfono';

  @override
  String get setBackground => 'Conexión en segundo plano';

  @override
  String get setOpenSettings => 'Abrir ajustes';

  @override
  String get setOfflineTiles => 'Mapas sin conexión';

  @override
  String get setClear => 'Borrar';

  @override
  String get setAlerts => 'Alertas de campo';

  @override
  String get setAlertsSub =>
      'Solo avisos en el teléfono; no se envía nada por la malla';

  @override
  String get setLowBattery => 'Batería baja';

  @override
  String get setThreshold => 'Umbral de batería';

  @override
  String get setNewNode => 'Nodo nuevo';

  @override
  String get setNewNodeSub => 'Tu radio escucha un nodo por primera vez';

  @override
  String get setFavQuiet => 'Un favorito deja de oírse';

  @override
  String get setMeshQuiet => 'La malla deja de oírse';

  @override
  String get setMeshQuietSub =>
      'Dejan de oírse la mitad o más de los nodos que escuchabas';

  @override
  String get setQuietAfter => 'Silencio tras';

  @override
  String get setRadioData => 'Datos de radios';

  @override
  String get setRadioDataSub =>
      '¿Perdiste o cambiaste una radio? Pasa sus mensajes, nodos e historial a la nueva';

  @override
  String get setMoveToConnected => 'Mover a la conectada';

  @override
  String get setDataUnreadable => 'No se pudieron leer los datos de radios.';

  @override
  String get setNoData => 'Aún no hay datos de radios en este teléfono.';

  @override
  String get setFilters => 'Filtros';

  @override
  String get setFilterHelp =>
      'Los mensajes con estas palabras se ocultan, no se borran.';

  @override
  String get setShowFiltered => 'Mostrar mensajes filtrados';

  @override
  String get setIgnored => 'Ignorado';

  @override
  String get setUnignore => 'Dejar de ignorar';

  @override
  String get setMuted => 'Silenciado';

  @override
  String get setUnmute => 'Reactivar';

  @override
  String get setOffLoc =>
      'Desactivado. La ubicación del teléfono nunca se envía.';

  @override
  String get setOnNoRadio => 'Activado. Empieza al conectar una radio.';

  @override
  String get setOnNoFix => 'Activado. Esperando señal GPS.';

  @override
  String setOnSent(String time) {
    return 'Activado. Último envío: $time.';
  }

  @override
  String get setSubtitle =>
      'Tu radio, el funcionamiento de la aplicación y tus datos.';

  @override
  String get setCanChange => 'Conectada • se pueden cambiar los ajustes';

  @override
  String setReadOnly(String version, String minimum, String url) {
    return 'Solo lectura: el firmware $version es anterior a $minimum. Actualízalo en $url.';
  }

  @override
  String get setConnectToView =>
      'Conecta una radio para ver y cambiar sus ajustes';

  @override
  String get setWaitingNode => 'Esperando la información de nodo de esta radio';

  @override
  String get setNoLong => 'Sin nombre largo';

  @override
  String get setNoShort => 'Sin nombre corto';

  @override
  String get setNoId => 'ID no indicado';

  @override
  String setConfigWait(int count) {
    return 'Aún no recibido ($count mensajes de configuración)';
  }

  @override
  String setChannelWait(int count) {
    return 'Aún no recibido ($count mensajes de canal)';
  }

  @override
  String setModulesSub(int count) {
    return '$count mensajes de módulos recibidos. Cámbialos en los ajustes de la radio.';
  }

  @override
  String setShareLocSub(String status) {
    return '$status\nSe usa cuando la radio no tiene GPS propio. Se actualiza cada 5 min, o antes si te mueves.';
  }

  @override
  String get setPrecise => 'Exacta';

  @override
  String setAbout2(String distance) {
    return 'Unos $distance';
  }

  @override
  String get setLowPowerSub =>
      'La ubicación compartida usa GPS equilibrado y se actualiza cada 15 min o tras moverte 200 m. El enlace de radio y el registro de cobertura no cambian.';

  @override
  String get setWidgetSub =>
      'Desactivado: el widget solo muestra cuántos mensajes hay sin leer. Activado: también muestra el remitente y el texto, visibles para quien tenga el teléfono.';

  @override
  String get setWidgetTrack => 'Rastrear un nodo';

  @override
  String get setWidgetTrackSub =>
      'Ver el estado de un nodo de un vistazo en el widget.';

  @override
  String get setWidgetTrackNone => 'Ningún nodo seleccionado';

  @override
  String get setWidgetTrackTitle => 'Rastrear un nodo en el widget';

  @override
  String get setWidgetTrackClear => 'Sin rastreo';

  @override
  String get setDemoSub =>
      'Explora la aplicación con una radio y una malla simuladas. No se envía nada y tus mensajes y ajustes no se tocan.';

  @override
  String get setDevBuild =>
      'Versión de desarrollo • Compañero independiente para mallas';

  @override
  String get setConnection => 'Conexión';

  @override
  String get setConnectionSub =>
      'Bluetooth LE • Modo seguro activado: ningún dispositivo sin verificar se trata como nodo';

  @override
  String get setTrademark => 'Marca registrada y compatibilidad';

  @override
  String get setDevWarning =>
      'No dependas de esta versión de desarrollo como único medio para pedir ayuda.';

  @override
  String get setChannelsKept => 'Mensajes de canal conservados';

  @override
  String setChannelsDeleted(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mensajes de canal borrados tras $days días',
      one: 'Mensajes de canal borrados tras $days día',
    );
    return '$_temp0';
  }

  @override
  String setNewestPer(String count) {
    return 'los $count más recientes por conversación';
  }

  @override
  String get setReadOn => 'lectura en voz alta activada';

  @override
  String get setDeleteOld => 'Borrar mensajes de canal antiguos';

  @override
  String get setDirectKept => 'Los mensajes directos siempre se conservan';

  @override
  String get setNever => 'Nunca';

  @override
  String setAfterDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tras $days días',
      one: 'Tras $days día',
    );
    return '$_temp0';
  }

  @override
  String get setHistory => 'Historial de mensajes';

  @override
  String get setHistoryHelp =>
      'Por canal o conversación directa. Un límite menor borra los mensajes antiguos.';

  @override
  String setKeepNewest(String count) {
    return 'Conservar los $count más recientes';
  }

  @override
  String get setMqttOff =>
      'Desactivado. Al activarlo usa los datos del teléfono.';

  @override
  String get setMqttWait => 'Activado. Espera a tu radio.';

  @override
  String get setMqttNoConfig =>
      'Tu radio no está configurada para esto. Activa MQTT y \"Proxy to client\" en sus ajustes.';

  @override
  String setMqttConnected(String host, int up, int down, String kb) {
    return 'Conectado a $host. $up enviados, $down recibidos, unos $kb KB de datos.';
  }

  @override
  String setMqttConnecting(String host) {
    return 'Conectando a $host…';
  }

  @override
  String get setMqttFailed => 'No se pudo conectar.';

  @override
  String get setMqttStarting => 'Iniciando…';

  @override
  String get setBgOptimized =>
      'La optimización de batería puede pausar NOTORYX Connect cuando no está en pantalla y cortar el enlace de radio. Configura su uso de batería como Sin restricciones para seguir conectado.';

  @override
  String get setBgAllowed =>
      'Puede funcionar en segundo plano. Se muestra un aviso mientras haya una radio conectada.';

  @override
  String get setSizeUnknown => 'Tamaño desconocido';

  @override
  String setMbSaved(String mb) {
    return '$mb MB guardados';
  }

  @override
  String get setTilesHelp =>
      'Las zonas del mapa que veas en línea siguen disponibles sin conexión durante un año (hasta 500 MB).';

  @override
  String get setAlertSaveFailed =>
      'Los ajustes de alertas se aplican ahora, pero no se pudieron guardar.';

  @override
  String setLowBatterySub(int pct) {
    return 'Tu radio o un favorito indica $pct% o menos';
  }

  @override
  String setFavQuietSub(String time) {
    return 'Un favorito no se oye durante $time mientras estás conectado';
  }

  @override
  String get setTheConnected => 'la radio conectada';

  @override
  String setMoveTitle(String label) {
    return '¿Mover $label?';
  }

  @override
  String setMoveBody(String to, String id) {
    return 'Sus mensajes, cola sin conexión, historial de NodeVault, rutas y telemetría pasan a $to. Lo que $to ya tenga se conserva, así que no se sobrescribe nada. Después, $id ya no tendrá entrada propia.\n\nPor seguridad, haz antes una copia de los datos del teléfono.';
  }

  @override
  String get setMove => 'Mover';

  @override
  String setMoved(String label, String to) {
    return '$label se movió a $to.';
  }

  @override
  String setDataCounts(int messages, int nodes, int trails) {
    return '$messages mensajes • $nodes nodos • $trails rutas';
  }

  @override
  String get setConnectNew =>
      'Conecta la radio nueva para pasarle los datos de la antigua.';

  @override
  String setFilterCounts(int ignored, int muted, int words) {
    return '$ignored ignorados • $muted silenciados • $words palabras filtradas';
  }

  @override
  String get setFilteredWords => 'Palabras filtradas';

  @override
  String get setWordField => 'Palabra o frase';

  @override
  String get setAddWord => 'Añadir palabra filtrada';

  @override
  String setRemoveWord(String word) {
    return 'Quitar $word';
  }

  @override
  String get setIgnoredMuted => 'Nodos ignorados y silenciados';

  @override
  String get setNoneIgnored =>
      'Ninguno. Abre un nodo para ignorarlo o silenciarlo.';

  @override
  String get chatsForward => 'Reenviar';

  @override
  String get chatsForwardTo => 'Reenviar a';

  @override
  String get chatsForwardReview => 'Revisa el mensaje y toca Enviar.';

  @override
  String chatsChannelNumbered(int index, String name) {
    return 'Canal $index: $name';
  }

  @override
  String get chatsSchedule => 'Enviar más tarde';

  @override
  String get chatsSchedule15 => 'En 15 minutos';

  @override
  String get chatsSchedule60 => 'En 1 hora';

  @override
  String get chatsSchedule240 => 'En 4 horas';

  @override
  String get chatsScheduleTomorrow => 'Mañana a las 8:00';

  @override
  String get chatsSchedulePick => 'Elegir fecha y hora';

  @override
  String get chatsScheduleNote =>
      'Solo se envía mientras la aplicación está abierta y la radio conectada.';

  @override
  String chatsScheduleFull(int max) {
    return 'Puedes programar hasta $max mensajes.';
  }

  @override
  String get chatsScheduled => 'Programados';

  @override
  String chatsScheduledFor(String day, String time) {
    return '$day a las $time';
  }

  @override
  String get chatsScheduleMissed =>
      'No enviado: la radio no estaba conectada a tiempo';

  @override
  String get chatsScheduleCancel => 'Cancelar mensaje programado';

  @override
  String get mapNoPositions => 'Ningún nodo ha informado su posición todavía';

  @override
  String get mapConnectForPositions =>
      'Conecta una radio para ver las posiciones de los nodos';

  @override
  String mapPlaced(int placed, int total) {
    return '$placed de $total nodos ubicados';
  }

  @override
  String mapWaypointCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puntos de ruta',
      one: '$count punto de ruta',
    );
    return '$_temp0';
  }

  @override
  String get mapLongPressHint =>
      'Mantén pulsado el mapa para colocar un punto de ruta';

  @override
  String get mapHeardWithin => 'Mostrar nodos oídos en';

  @override
  String get mapHeardAny => 'Oídos en cualquier momento';

  @override
  String get mapHeardHour => 'Oídos en la última hora';

  @override
  String get mapHeardDay => 'Oídos en las últimas 24 horas';

  @override
  String get mapHeardWeek => 'Oídos en los últimos 7 días';

  @override
  String get mapShowStreet => 'Mostrar mapa de calles';

  @override
  String get mapShowTopo => 'Mostrar mapa topográfico';

  @override
  String get mapLinkPlanner => 'Planificador de enlaces';

  @override
  String get mapRallyRoutes => 'Puntos de reunión y rutas';

  @override
  String get mapTeam => 'Equipo';

  @override
  String get mapZones => 'Zonas';

  @override
  String get mapLayers => 'Capas del mapa';

  @override
  String get mapLayersHelp =>
      'Rutas, tracks y lugares de archivos GPX, KML o GeoJSON. Se quedan en este teléfono y nunca se envían por la malla.';

  @override
  String get mapLayersEmpty => 'Aún no hay archivos de mapa importados.';

  @override
  String get mapLayerImport => 'Importar GPX, KML o GeoJSON';

  @override
  String get mapLayerUnreadable =>
      'Ese archivo no tiene puntos ni líneas legibles.';

  @override
  String mapLayerCounts(int points, int lines) {
    return '$points lugares, $lines líneas';
  }

  @override
  String mapLayerRemove(String name) {
    return 'Quitar $name';
  }

  @override
  String mapLayerAdded(String name, int points, int lines) {
    return 'Se añadió $name: $points lugares, $lines líneas';
  }

  @override
  String mapLayerTooMany(int max) {
    return 'Puedes guardar hasta $max capas. Quita una primero.';
  }

  @override
  String mapLayerFrom(String name) {
    return 'De $name';
  }

  @override
  String get mapExportGpx => 'Exportar GPX';

  @override
  String get mapHideTrails => 'Ocultar recorridos';

  @override
  String get mapShowTrails => 'Mostrar recorridos';

  @override
  String get mapHideLinks => 'Ocultar enlaces de radio';

  @override
  String get mapShowLinks => 'Mostrar enlaces de radio';

  @override
  String get mapShowAll => 'Mostrar todos los nodos';

  @override
  String mapPlanHint(int max) {
    return 'Toca el mapa para añadir paradas, en orden. Hasta $max.';
  }

  @override
  String mapPlanProgress(int count, int max, String distance) {
    return '$count de $max paradas • $distance';
  }

  @override
  String get mapUndo => 'Deshacer';

  @override
  String get mapShareRoute => 'Compartir ruta';

  @override
  String get mapRallyIntro =>
      'Los puntos de reunión son donde todos deben encontrarse. Coloca uno manteniendo pulsado el mapa y elige \"Punto de reunión\". Las rutas se comparten como puntos de ruta numerados, así que otras aplicaciones Meshtastic también ven las paradas.';

  @override
  String get mapRallyPoints => 'Puntos de reunión';

  @override
  String get mapNoneYet => 'Ninguno todavía.';

  @override
  String mapDistanceOfYou(String distance, String direction) {
    return 'A $distance al $direction de ti';
  }

  @override
  String get mapNoOwnPosition => 'Tu radio aún no tiene posición';

  @override
  String get mapShowOnMap => 'Mostrar en el mapa';

  @override
  String get mapRoutes => 'Rutas';

  @override
  String mapStops(int count) {
    return '$count paradas';
  }

  @override
  String mapStopsHeard(int heard, int count) {
    return '$heard de $count paradas oídas';
  }

  @override
  String get mapFromYou => 'de ti';

  @override
  String mapFromNode(String name) {
    return 'de $name';
  }

  @override
  String get mapPlanRoute => 'Planificar una ruta';

  @override
  String get mapConnectForRoutes => 'Conecta una radio para compartir rutas';

  @override
  String mapRouteShared(int count) {
    return 'Ruta compartida: $count paradas en el canal 0.';
  }

  @override
  String mapRouteStopped(int sent, int count, String error) {
    return 'La ruta se detuvo tras $sent de $count paradas: $error';
  }

  @override
  String mapGpxExported(int waypoints, int trails) {
    return 'Se exportaron $waypoints puntos de ruta y $trails recorridos como GPX.';
  }

  @override
  String mapGpxFailed(String error) {
    return 'No se pudo exportar GPX: $error';
  }

  @override
  String get mapWatchTrip => 'Contactos del viaje';

  @override
  String get mapWatchFavorites => 'Favoritos';

  @override
  String get mapWatchAll => 'Todos los nodos';

  @override
  String get mapAlertArrive => 'lleguen';

  @override
  String get mapAlertLeave => 'se vayan';

  @override
  String get mapAlertBoth => 'lleguen o se vayan';

  @override
  String get mapZonesIntro =>
      'Recibe un aviso en el teléfono cuando alguien llegue a un lugar o se vaya, como el campamento o el inicio del sendero. Los avisos necesitan la radio conectada; no se envía nada por la malla.';

  @override
  String get mapNoZones => 'Aún no hay zonas.';

  @override
  String mapZoneSummary(String radius, String watch, String alert) {
    return 'Radio de $radius • $watch • avisar cuando $alert';
  }

  @override
  String mapDeleteZone(String name) {
    return 'Eliminar $name';
  }

  @override
  String get mapAddZone => 'Añadir zona en el centro del mapa';

  @override
  String get mapTeamIntro =>
      'Tus contactos del viaje. Toca uno para encontrarlo en el mapa.';

  @override
  String get mapNoTeam => 'Aún no hay contactos del viaje';

  @override
  String get mapNoTeamHint =>
      'Añade hasta 6 personas en INICIO → Viaje. Aparecen aquí y destacan en el mapa.';

  @override
  String get mapFreshOk => 'BIEN';

  @override
  String get mapFreshQuiet => 'SILENCIO';

  @override
  String get mapFreshLost => 'PERDIDO';

  @override
  String get mapConnectForWaypoints =>
      'Conecta una radio para compartir puntos de ruta.';

  @override
  String mapWaypointShared(String name) {
    return 'Punto de ruta \"$name\" compartido en el canal 0.';
  }

  @override
  String mapWaypointFailed(String error) {
    return 'No se pudo compartir el punto de ruta: $error';
  }

  @override
  String get mapNeverExpires => 'No caduca nunca';

  @override
  String mapExpires(String time) {
    return 'Caduca $time';
  }

  @override
  String mapSharedBy(String name) {
    return 'Compartido por $name';
  }

  @override
  String get mapLocked => 'Bloqueado para su creador';

  @override
  String get mapDeleteEveryone => 'Eliminar para todos';

  @override
  String mapDeleted(String name) {
    return 'Se eliminó \"$name\".';
  }

  @override
  String mapDeleteFailed(String error) {
    return 'No se pudo eliminar: $error';
  }

  @override
  String get mapAddZoneHere => 'Añadir zona aquí';

  @override
  String get mapUnknown => 'desconocido';

  @override
  String mapFromThisRadio(String distance) {
    return 'A $distance de esta radio';
  }

  @override
  String mapPositionHeard(String position, String heard) {
    return 'Posición: $position • Oído: $heard';
  }

  @override
  String get mapDirect => 'directo';

  @override
  String get mapBatteryExternal => 'Batería: alimentación externa';

  @override
  String mapBattery(int level) {
    return 'Batería: $level%';
  }

  @override
  String get mapOpenDetails => 'Abrir detalles';

  @override
  String get mapThisRadioSuffix => ', esta radio';

  @override
  String mapTripContactSuffix(String summary) {
    return ', contacto del viaje, $summary';
  }

  @override
  String get mapRallyPoint => 'Punto de reunión';

  @override
  String get mapWaypoint => 'Punto de ruta';

  @override
  String get mapExpireHour => '1 hora';

  @override
  String get mapExpireDay => '1 día';

  @override
  String get mapExpireWeek => '1 semana';

  @override
  String get mapExpireNever => 'Nunca';

  @override
  String get mapNewWaypoint => 'Nuevo punto de ruta';

  @override
  String get mapName => 'Nombre';

  @override
  String get mapDescription => 'Descripción (opcional)';

  @override
  String get mapRallySub => 'Donde todos deben encontrarse';

  @override
  String get mapExpiresAfter => 'Caduca después de';

  @override
  String get mapOnlyMe => 'Solo yo puedo editar o eliminar';

  @override
  String get mapSharedChannel0 => 'Se comparte con todos en el canal 0.';

  @override
  String get mapShare => 'Compartir';

  @override
  String get mapNewZone => 'Nueva zona';

  @override
  String mapCenteredOn(String lat, String lon) {
    return 'Centrada en $lat, $lon';
  }

  @override
  String get mapZoneName => 'Nombre, p. ej. Campamento';

  @override
  String get mapRadius => 'Radio de alcance';

  @override
  String get mapWatch => 'Vigilar';

  @override
  String get mapAlertWhen => 'Avisar cuando';

  @override
  String get mapAdd => 'Añadir';

  @override
  String get mapRouteName => 'Nombre de la ruta';

  @override
  String mapRouteSends(int count) {
    return 'Envía $count puntos de ruta en el canal 0, con unos 3 segundos de separación. Caducan al cabo de un día.';
  }

  @override
  String get mapShowHeatmap => 'Mostrar mapa de cobertura';

  @override
  String get mapHideHeatmap => 'Ocultar mapa de cobertura';

  @override
  String get mapHeatmapEmpty =>
      'Aún no hay lecturas de cobertura. Activa Registrar cobertura en Registros de campo.';

  @override
  String mapHeatmapSummary(int readings) {
    return 'Cobertura: $readings lecturas. Los números son la SNR media en dB.';
  }

  @override
  String get mapHeatStrong => 'Fuerte';

  @override
  String get mapHeatFair => 'Regular';

  @override
  String get mapHeatWeak => 'Débil';

  @override
  String get mapShowRemembered => 'Mostrar nodos recordados';

  @override
  String get mapHideRemembered => 'Ocultar nodos recordados';

  @override
  String get mapRememberedNone =>
      'No hay nodos recordados con posición guardada.';

  @override
  String mapRememberedPin(String name, String when) {
    return '$name, recordado, visto por última vez $when';
  }

  @override
  String get mapRememberedNote =>
      'Tu radio ya no muestra este nodo. Aquí fue donde informó por última vez.';

  @override
  String mapLastSeen(String when) {
    return 'Visto por última vez $when';
  }

  @override
  String get lockTitle => 'NOTORYX Connect está bloqueado';

  @override
  String get lockBody =>
      'Tu radio sigue conectada mientras la aplicación está bloqueada.';

  @override
  String get lockUnlock => 'Desbloquear';

  @override
  String get lockReason => 'Desbloquear NOTORYX Connect';

  @override
  String get takTitle => 'Envío a ATAK';

  @override
  String get toolsTakSub => 'Intercambia posiciones con ATAK en este teléfono';

  @override
  String get takIntro =>
      'Envía la posición de cada nodo de la malla a ATAK en este teléfono, cada 30 segundos. Nada sale del teléfono y no se envía nada por la malla.';

  @override
  String get takSwitch => 'Enviar posiciones de la malla a ATAK';

  @override
  String get takConsentTitle => '¿Compartir posiciones de la malla con ATAK?';

  @override
  String takConsentBody(int port) {
    return 'El nombre y la última posición de cada nodo de la malla que ves se envían al puerto UDP $port de este teléfono cada 30 segundos, hasta que lo desactives. ATAK los recibe, pero cualquier otra app de este teléfono que escuche en ese puerto también puede leerlos. No se envía nada por la malla ni fuera del teléfono.';
  }

  @override
  String get takConsentAccept => 'Compartir con ATAK';

  @override
  String get takPort => 'Puerto UDP';

  @override
  String get takBadPort => 'Usa un número del 1024 al 65535.';

  @override
  String takStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviando $count nodos',
      one: 'Enviando $count nodo',
    );
    return '$_temp0';
  }

  @override
  String takProblem(String error) {
    return 'No se pudo enviar: $error';
  }

  @override
  String get takHowTo =>
      'En ATAK, abre Ajustes, luego Preferencias de red, luego Administrar entradas, y añade una entrada UDP en este puerto. Se omiten los nodos sin posición en la última hora.';

  @override
  String get takModeLabel => 'Modo de envío';

  @override
  String get takModePhone => 'Este teléfono';

  @override
  String get takModeNetwork => 'Red local';

  @override
  String takLanConsentBody(int port) {
    return 'El nombre y la última posición de cada nodo visible se envían cada 30 segundos al grupo de multidifusión UDP 239.2.3.1 puerto $port en la red Wi-Fi local. Cualquier dispositivo en la misma red con ATAK los recibirá. Desactiva esto para dejar de compartir.';
  }

  @override
  String get takLanHowTo =>
      'En ATAK, abre Ajustes, luego Preferencias de red, luego Administrar entradas, y añade una entrada UDP Multicast en el grupo 239.2.3.1 y este puerto. El puerto 6969 es el puerto multicast SA estándar de ATAK. Se omiten los nodos sin posición en la última hora.';

  @override
  String ndFailed(String error) {
    return 'Falló: $error';
  }

  @override
  String ndSendFailed(String error) {
    return 'No se pudo enviar: $error';
  }

  @override
  String get ndFieldNote => 'Nota de campo';

  @override
  String get ndRemoveFavorite => 'Quitar de favoritos';

  @override
  String get ndAddFavorite => 'Añadir a favoritos';

  @override
  String get ndShortName => 'Nombre corto';

  @override
  String get ndHardware => 'Hardware';

  @override
  String get ndThisRadio => 'Esta radio';

  @override
  String get ndYes => 'Sí';

  @override
  String get ndLastHeard => 'Oído por última vez';

  @override
  String get ndSignal => 'Señal';

  @override
  String get ndHopsAway => 'Saltos de distancia';

  @override
  String get ndDirect => 'Directo';

  @override
  String get ndBattery => 'Batería';

  @override
  String get ndExternalPower => 'Alimentación externa';

  @override
  String get ndVoltage => 'Voltaje';

  @override
  String get ndChannelUse => 'Uso del canal';

  @override
  String get ndPosition => 'Posición';

  @override
  String get ndAltitude => 'Altitud';

  @override
  String get ndPositionAge => 'Antigüedad de la posición';

  @override
  String get ndDistance => 'Distancia';

  @override
  String get ndEncounters => 'Encuentros';

  @override
  String get ndTraceroute => 'Traceroute';

  @override
  String get ndRequestPosition => 'Pedir posición';

  @override
  String get ndPositionRequested =>
      'Posición pedida. Se actualiza cuando el nodo responda.';

  @override
  String get ndRequestTelemetry => 'Pedir telemetría';

  @override
  String get ndTelemetryRequested =>
      'Telemetría pedida. Se actualiza cuando el nodo responda.';

  @override
  String get ndRemoteAdmin => 'Administración remota';

  @override
  String get ndRequestSensors => 'Pedir sensores';

  @override
  String get ndSensorsRequested =>
      'Lecturas de sensores pedidas. Los nodos sin sensores no responden.';

  @override
  String get ndMute => 'Silenciar notificaciones';

  @override
  String get ndMuteSub =>
      'Los mensajes se siguen viendo; sin avisos ni lectura en voz alta';

  @override
  String get ndIgnore => 'Ignorar este nodo';

  @override
  String get ndIgnoreSub =>
      'Oculto en nodos, mapa y chats; nunca avisa ni recibe respuestas del bot. Deshazlo aquí o en Ajustes.';

  @override
  String get ndAddNote => 'Toca para añadir una nota';

  @override
  String get ndDirectMessages => 'Mensajes directos';

  @override
  String get ndNoDirect => 'Aún no hay mensajes directos con este nodo.';

  @override
  String get ndDirectMessage => 'Mensaje directo';

  @override
  String get ndSend => 'Enviar';

  @override
  String get ndRadioLinks => 'Enlaces de radio directos';

  @override
  String get ndNoNeighbors =>
      'Aún no hay informes de vecinos. Los nodos los comparten cuando el módulo Neighbor Info está activado (Ajustes → Cambiar ajustes de la radio → Neighborinfo).';

  @override
  String ndHears(int count) {
    return 'Oye directamente ($count):';
  }

  @override
  String get ndNoneReported => '  No se informaron vecinos';

  @override
  String ndHeardBy(int count) {
    return 'Lo oyen directamente ($count):';
  }

  @override
  String get ndTrustQ => '¿Confiar en la nueva clave?';

  @override
  String ndTrustBody(String name) {
    return 'Hazlo solo si confirmaste con el dueño de $name que reinició o cambió su radio. Si no, alguien podría estar haciéndose pasar por este nodo.';
  }

  @override
  String get ndTrust => 'Confiar en la nueva clave';

  @override
  String get ndKeyChanged => 'La clave de seguridad cambió';

  @override
  String ndKeyChangedBody(String newCode, String oldCode) {
    return 'Este nodo muestra ahora una clave distinta ($newCode) de la que se vio primero ($oldCode). Puede que su radio se haya reiniciado o cambiado, o que alguien se esté haciendo pasar por él. Confírmalo con su dueño antes de enviar mensajes privados.';
  }

  @override
  String get ndSecurityKey => 'Clave de seguridad';

  @override
  String get ndKeyNotShared =>
      'Aún no se ha compartido. Los nodos con firmware 2.5 o posterior comparten una clave para mensajes directos privados.';

  @override
  String ndSafetyCode(String code) {
    return 'Código de seguridad $code\nCompáralo con la radio del dueño para asegurarte de que es esa persona.';
  }

  @override
  String get homeNodeIdMigrationTitle =>
      'ID de nodo cambiado tras actualizar el firmware';

  @override
  String get homeNodeIdMigrationBody =>
      'El firmware 2.8 asigna IDs de nodo a partir de la clave de cifrado en lugar de aleatoriamente. Es posible que tus contactos tengan que redescubrirte en la malla.';

  @override
  String get homeNodeIdMigrationAction => 'Entendido';

  @override
  String get homeFirmwareTitle =>
      'Se recomienda actualizar el firmware de la radio';

  @override
  String get homeCheckIn => 'Reportarse';

  @override
  String get homeEmergency => 'Emergencia';

  @override
  String get homeSosHint =>
      'Mantén pulsado 2 segundos. Se envía a tus contactos del viaje y se repite cada 5 minutos hasta que alguien responda.';

  @override
  String homeSosHintChannel(int channel) {
    return 'Mantén pulsado 2 segundos. Se envía a tus contactos del viaje y al canal $channel, y se repite cada 5 minutos hasta que alguien responda.';
  }

  @override
  String get homeNotReceived =>
      'Enviado o en cola no significa recibido. Confírmalo con una respuesta o una llamada.';

  @override
  String get homeConnected => 'Radio conectada';

  @override
  String get homeNotConnected => 'Ninguna radio conectada';

  @override
  String get homeYourRadio => 'Tu radio';

  @override
  String get homeConnectHint =>
      'Conéctate para reportarte, enviar un SOS y ver la malla.';

  @override
  String get homeNodes => 'Nodos';

  @override
  String get homeBattery => 'Batería';

  @override
  String get homeUnknown => 'Desconocida';

  @override
  String get homePluggedIn => 'Enchufada';

  @override
  String get homeConnectRadio => 'Conectar radio';

  @override
  String get homeTryDemo => 'Probar la demostración';

  @override
  String get homeTripRunning => 'Viaje en curso';

  @override
  String get homeTripNotStarted => 'Viaje sin empezar';

  @override
  String homeContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos',
      one: '$count contacto',
    );
    return '$_temp0';
  }

  @override
  String homeTripNamed(String name) {
    return 'Viaje: $name';
  }

  @override
  String get homePlanTrip => 'Planifica tu viaje';

  @override
  String homeOverdue(String names) {
    return 'Con retraso: $names';
  }

  @override
  String homeCheckInLabel(String label) {
    return 'Reportarse: $label';
  }

  @override
  String homeDelivered(String label, String time, int delivered, int total) {
    return '$label a las $time: entregado a $delivered de $total';
  }

  @override
  String homeNotDelivered(String names) {
    return 'no entregado a $names';
  }

  @override
  String homeWaiting(int count) {
    return '$count en espera';
  }

  @override
  String get homeDetails => 'Detalles';

  @override
  String get homeResend => 'Reenviar';

  @override
  String get homeSendSosQ => '¿Enviar SOS?';

  @override
  String get homeSosRepeats =>
      'Tu SOS se repite cada 5 minutos hasta que alguien responda o lo detengas.';

  @override
  String get homeSendSos => 'Enviar SOS';

  @override
  String get homeHoldSos => 'Mantén para SOS';

  @override
  String homeSosReplied(String name) {
    return '$name respondió. Se detuvieron las repeticiones.';
  }

  @override
  String homeSosNext(int sends, int max, String time) {
    return 'Enviado $sends de $max. Próximo a las $time.';
  }

  @override
  String get homeSosBusy =>
      ' El canal está ocupado, así que las repeticiones se espacian para que lleguen.';

  @override
  String homeSosDone(int max) {
    return 'Enviado $max veces. Terminaron las repeticiones; el SOS sigue visible hasta que lo detengas.';
  }

  @override
  String get homeSosActive => 'SOS activo';

  @override
  String get homeImSafe => 'Estoy a salvo';

  @override
  String get homeStopNoMessage => 'Detener sin mensaje';

  @override
  String get frTitle => 'Registros de campo';

  @override
  String get frTplAssistance => 'Ayuda';

  @override
  String get frTplCheckIn => 'Reporte';

  @override
  String get frTplAllClear => 'Todo en orden';

  @override
  String get frTooLong => 'Escribe un mensaje de 1 a 220 bytes UTF-8.';

  @override
  String frBroadcastQ(int channel) {
    return '¿Enviar al canal $channel?';
  }

  @override
  String get frNoProof =>
      'Enviar no demuestra que se haya recibido. Confírmalo con una respuesta o por voz.';

  @override
  String get frSendMessage => 'Enviar mensaje';

  @override
  String get frChanged =>
      'La radio o el canal cambió. Vuelve a conectar y revisa el mensaje.';

  @override
  String get frSubmitted =>
      'Entregado a la radio. Mira Chats para ver el estado del envío y las respuestas.';

  @override
  String get frIncidentLog => 'Registro de incidentes';

  @override
  String get frIncidentLogSub => 'Notas privadas guardadas en este teléfono';

  @override
  String get frIncidentField => 'Incidente u observación';

  @override
  String get frIncidentSaved => 'Incidente guardado.';

  @override
  String get frSaveIncident => 'Guardar incidente';

  @override
  String get frIncidentCopied =>
      'CSV de incidentes copiado. Pégalo en un archivo o una hoja de cálculo.';

  @override
  String get frCopyIncident => 'Copiar CSV de incidentes';

  @override
  String frRadioOf(String time, String radio) {
    return '$time • Radio $radio';
  }

  @override
  String get frUnassigned => 'sin asignar';

  @override
  String get frRemoveIncident => 'Eliminar incidente';

  @override
  String get frRemoveIncidentQ => '¿Eliminar este incidente?';

  @override
  String get frKeep => 'Conservar';

  @override
  String get frRemove => 'Eliminar';

  @override
  String get frIncidentRemoved => 'Incidente eliminado.';

  @override
  String get frTemplates => 'Plantillas de emergencia y reporte';

  @override
  String get frTemplatesSub =>
      'Edita los detalles, elige un canal y revisa antes de enviar';

  @override
  String get frMessageField => 'Mensaje: completa los datos en blanco';

  @override
  String get frBroadcastChannel => 'Canal de envío';

  @override
  String frChannelItem(int index, String name) {
    return 'Canal $index • $name';
  }

  @override
  String get frReview => 'Revisar mensaje';

  @override
  String get frNotEmergency =>
      'Una plantilla es texto normal de la malla. No contacta con los servicios de emergencia.';

  @override
  String get frCoverage => 'Historial de cobertura';

  @override
  String get frCoverageSub =>
      'Ubicación del receptor con la señal RF recibida • solo se guarda en el teléfono';

  @override
  String get frRecord => 'Registrar cobertura';

  @override
  String get frRecordSub =>
      'Pide el GPS del teléfono. Sigue grabando con la pantalla apagada mientras se muestra una notificación. Se detiene al desconectar. No envía tu ubicación.';

  @override
  String get frRecordOn =>
      'Registro de cobertura activado; esperando una posición GPS precisa y paquetes RF.';

  @override
  String get frRecordOff => 'Registro de cobertura detenido.';

  @override
  String frReadings(int count) {
    return '$count lecturas • se guardan hasta 100.000; los recorridos más antiguos se borran primero';
  }

  @override
  String get frCoverageCopied =>
      'CSV de cobertura copiado. Pégalo en un archivo o una hoja de cálculo.';

  @override
  String get frCopyCoverage => 'Copiar CSV de cobertura';

  @override
  String get frBot => 'Protecciones del bot y horas de silencio';

  @override
  String get frBotSub =>
      '6 respuestas/hora • 30 segundos entre respuestas • 5 minutos de espera por nodo';

  @override
  String get frBotEnable => 'Activa el modo bot en Chats para esta sesión.';

  @override
  String get frBotRules =>
      'Solo cuentan los mensajes nuevos del canal elegido. Se ignoran las repeticiones y las respuestas de bots (NOTORYX: o Bastion:). Las horas de silencio usan la hora local del teléfono.';

  @override
  String get frQuiet => 'Horas de silencio';

  @override
  String get frQuietStart => 'Inicio de las horas de silencio';

  @override
  String get frQuietEnd => 'Fin de las horas de silencio';

  @override
  String get frBotChannel => 'Canal del bot';

  @override
  String frChannelN(int index) {
    return 'Canal $index';
  }

  @override
  String frBytes(int bytes, int max) {
    return '$bytes de $max bytes. Las líneas en blanco no se envían.';
  }

  @override
  String frBytesOver(int bytes, int max) {
    return '$bytes de $max bytes. Demasiado largo para enviar: acorta un campo.';
  }

  @override
  String get frUseReport => 'Usar informe';

  @override
  String get rsTitle => 'Ajustes de la radio';

  @override
  String get rsNotReady => 'Radio no preparada';

  @override
  String get rsNotReadySub =>
      'Conéctate a una radio y espera a READY para cambiar los ajustes.';

  @override
  String get rsAvailability => 'Disponibilidad de ajustes';

  @override
  String get rsAvailabilitySub =>
      'Comprueba las lecturas antes de editar. Que falten ajustes al inicio no demuestra que un módulo no sea compatible. Los resultados se reinician al reconectar.';

  @override
  String get rsStopChecking => 'Dejar de comprobar';

  @override
  String get rsOwner => 'Propietario';

  @override
  String get rsOwnerSub => 'Nombres largo y corto del nodo';

  @override
  String get rsLoraSub =>
      'Región, preajuste de módem, límite de saltos, transmisión';

  @override
  String get rsChannels => 'Canales';

  @override
  String get rsChannelsSub => 'Nombres, funciones y claves de cifrado';

  @override
  String get rsDevice => 'Dispositivo';

  @override
  String get rsDeviceSub => 'Función del dispositivo y modo de retransmisión';

  @override
  String get rsPosition => 'Posición';

  @override
  String get rsPositionSub =>
      'Intervalo de emisión, modo GPS, posición inteligente';

  @override
  String get rsAllSettings => 'Todos los ajustes de la radio';

  @override
  String get rsModules => 'Módulos';

  @override
  String get rsRadioChanged =>
      'La radio conectada cambió durante la carga. Vuelve a intentar la lectura.';

  @override
  String rsSaveQ(String section) {
    return '¿Guardar $section?';
  }

  @override
  String get rsSaveWarning =>
      'Esto escribe el cambio en la radio conectada. La radio puede reiniciarse y volver a conectarse.';

  @override
  String get rsIdentityChanged =>
      'La identidad de la radio cambió o no está disponible. Recarga antes de guardar.';

  @override
  String rsSaved(String section) {
    return '$section guardado y verificado desde la radio.';
  }

  @override
  String rsNotVerified(String error) {
    return 'Guardado sin verificar: $error\nEs posible que la radio haya aplicado el cambio. Recarga para ver su valor actual; no se reenviará nada automáticamente.';
  }

  @override
  String get rsSaveButton => 'GUARDAR';

  @override
  String rsUnavailable(String section) {
    return 'Los ajustes de $section no están disponibles en la API del firmware de esta radio.';
  }

  @override
  String rsReadFailed(String error) {
    return 'No se pudo leer de la radio: $error';
  }

  @override
  String get rsRetry => 'Reintentar';

  @override
  String get rsWaitingReconnect =>
      'Esperando la reconexión y una nueva lectura de ajustes…';

  @override
  String get rsReload => 'Recargar desde la radio';

  @override
  String get rsLongName => 'Nombre largo';

  @override
  String get rsShortName => 'Nombre corto';

  @override
  String get rsChooseRegion =>
      'Elige una región antes de guardar; la radio no transmitirá sin una.';

  @override
  String get rsCustomInvalid =>
      'Los ajustes personalizados requieren un ancho de banda positivo, factor de dispersión 5–12 y denominador de tasa de codificación 5–8. Comprueba los valores que admite tu radio.';

  @override
  String get rsRegionWarning =>
      'Cambiar la región o el preajuste de módem desconecta esta radio de los nodos que mantengan los ajustes anteriores.';

  @override
  String get rsRegion => 'Región';

  @override
  String get rsUsePreset => 'Usar preajuste de módem';

  @override
  String get rsModemPreset => 'Preajuste de módem';

  @override
  String get rsBandwidth => 'Ancho de banda (kHz)';

  @override
  String get rsSpreadFactor => 'Factor de dispersión';

  @override
  String get rsCodingRate => 'Denominador de tasa de codificación (5–8)';

  @override
  String get rsRxBoost => 'Ganancia de recepción ampliada';

  @override
  String get rsRxBoostSub =>
      'Ganancia interna del receptor SX126x; distinta del LNA externo';

  @override
  String get rsLna => 'LNA externo';

  @override
  String get rsLnaReported =>
      'Amplificador de recepción externo informado por esta radio';

  @override
  String get rsLnaNone =>
      'Esta radio no ha informado de un LNA externo controlable';

  @override
  String rsHopLimit(int hops) {
    return 'Límite de saltos: $hops';
  }

  @override
  String get rsTransmit => 'Transmisión activada';

  @override
  String get rsTransmitSub => 'Desactivada, la radio solo recibe';

  @override
  String rsInfraWarning(String role) {
    return '$role es para infraestructura fija con buena cobertura. En un equipo portátil desperdicia tiempo de aire y batería.';
  }

  @override
  String get rsRole => 'Función';

  @override
  String get rsRebroadcast => 'Modo de retransmisión';

  @override
  String get rsIntervalInvalid =>
      'El intervalo de emisión debe ser 0 (valor del firmware) o al menos 30 segundos.';

  @override
  String get rsGpsMode => 'Modo GPS';

  @override
  String get rsInterval =>
      'Intervalo de emisión (segundos, 0 = predeterminado)';

  @override
  String get rsSmart => 'Emisión inteligente de posición';

  @override
  String get rsSmartSub =>
      'Envía actualizaciones extra cuando el nodo se mueve';

  @override
  String get rsFixed => 'Posición fija';

  @override
  String get rsFixedSub =>
      'Informa la última posición conocida en lugar del GPS';

  @override
  String get rsShareQr => 'Compartir como código QR';

  @override
  String get rsImportLink => 'Importar enlace de canal';

  @override
  String get rsDisabled => 'Desactivado';

  @override
  String get rsDefaultName => '(nombre predeterminado)';

  @override
  String rsChannelsFailed(String error) {
    return 'No se pudieron leer los canales: $error';
  }

  @override
  String get rsNoEncryption => 'Sin cifrado';

  @override
  String get rsDefaultKey => 'Clave predeterminada';

  @override
  String get rsAes128 => 'Clave AES-128';

  @override
  String get rsAes256 => 'Clave AES-256';

  @override
  String get rsUnknownKey => 'Clave no reconocida';

  @override
  String rsChannelN(int index) {
    return 'Canal $index';
  }

  @override
  String get rsKeyWarning =>
      'La clave de cifrado cambia. Los nodos sin la nueva clave ya no podrán leer este canal. Compártela desde el código QR del canal.';

  @override
  String get rsChannelName => 'Nombre (en blanco usa el nombre del preajuste)';

  @override
  String rsEncryption(String key) {
    return 'Cifrado: $key';
  }

  @override
  String get rsNewAes256 => 'Nueva AES-256 aleatoria';

  @override
  String rsGpsHidden(String model) {
    return 'Los pines GPS están ocultos: $model tiene el GPS conectado de fábrica, así que no hacen nada.';
  }

  @override
  String get bcShareQ => '¿Compartir tu canal principal?';

  @override
  String get bcShareBody =>
      'La baliza incluirá el nombre y la clave de tu canal principal. Cualquiera dentro del alcance podrá unirse y leer sus mensajes.';

  @override
  String get bcShare => 'Compartir';

  @override
  String get bcSent => 'Baliza enviada.';

  @override
  String bcNotSent(String error) {
    return 'No se envió la baliza: $error';
  }

  @override
  String get bcTitle => 'Balizas de la malla';

  @override
  String get bcClear => 'Borrar balizas oídas';

  @override
  String get bcIntro =>
      'Una baliza es un aviso corto que indica a las radios cercanas que hay una malla y puede invitarlas a un canal. Las radios con el firmware Meshtastic más reciente la muestran; NOTORYX Connect muestra las balizas que oye con cualquier firmware.';

  @override
  String get bcSendTitle => 'Enviar una baliza';

  @override
  String get bcMessage => 'Mensaje de la baliza';

  @override
  String get bcMessageHelp =>
      'Se envía en tu canal principal. Como máximo una baliza por hora.';

  @override
  String bcBytes(int used, int max) {
    return '$used/$max bytes';
  }

  @override
  String get bcTooLong => 'Demasiado largo';

  @override
  String get bcAddLocationNone => 'Añadir mi ubicación (aún sin posición)';

  @override
  String get bcAddLocation => 'Añadir mi ubicación como Plus Code';

  @override
  String get bcInvite => 'Invitar a mi canal principal';

  @override
  String get bcInviteSub =>
      'Incluye el nombre y la clave del canal, y tu región y preajuste';

  @override
  String get bcSending => 'Enviando…';

  @override
  String get bcSend => 'Enviar baliza';

  @override
  String get bcConnect => 'Conéctate a una radio para enviar una baliza.';

  @override
  String bcNext(String time) {
    return 'La próxima baliza se puede enviar a las $time.';
  }

  @override
  String get bcHeard => 'Balizas oídas';

  @override
  String get bcNoneHeard => 'Aún no se han oído balizas';

  @override
  String get bcNoneHeardSub =>
      'Aquí aparecen las balizas de las radios a tu alcance en tus canales.';

  @override
  String bcFrom(String name) {
    return 'De $name';
  }

  @override
  String bcHeardAt(String time) {
    return 'oída $time';
  }

  @override
  String bcChannel(String name) {
    return 'Canal \"$name\"';
  }

  @override
  String get bcDefault => 'Predeterminado';

  @override
  String bcRegion(String name) {
    return 'región $name';
  }

  @override
  String bcPreset(String name) {
    return 'preajuste $name';
  }

  @override
  String bcSlot(int slot) {
    return 'ranura $slot';
  }

  @override
  String get bcNoMessage => '(sin mensaje)';

  @override
  String bcInvitesTo(String offer) {
    return 'Invita a: $offer';
  }

  @override
  String get bcJoin => 'Revisar y unirse al canal';

  @override
  String get csShareTitle => 'Compartir canales';

  @override
  String csReadFailed(String error) {
    return 'No se pudieron leer los canales: $error';
  }

  @override
  String get csRetry => 'Reintentar';

  @override
  String csPrimary(String name) {
    return 'Principal: $name';
  }

  @override
  String csSecondary(String name) {
    return 'Secundario: $name';
  }

  @override
  String get csDefaultName => '(nombre predeterminado)';

  @override
  String get csCopyLink => 'Copiar enlace';

  @override
  String get csCopied => 'Enlace del canal copiado.';

  @override
  String get csNfcWrite => 'Escribir etiqueta NFC';

  @override
  String get csNfcTitle => 'Escribir en etiqueta NFC';

  @override
  String get csNfcWaiting =>
      'Acerca una etiqueta NFC a la parte trasera de tu teléfono.';

  @override
  String get csNfcDone => 'Etiqueta NFC escrita.';

  @override
  String csNfcError(String reason) {
    return 'Error al escribir NFC: $reason';
  }

  @override
  String get csKeysWarning =>
      'Este código contiene las claves de cifrado de tus canales. Cualquiera que lo escanee podrá leer y enviar en estos canales.';

  @override
  String get csReplaceQ => '¿Reemplazar todos los canales?';

  @override
  String get csAddQ => '¿Añadir canales?';

  @override
  String get csReplaceBody =>
      'Se sobrescribirán las 8 ranuras de canal. Perderás el acceso a los canales actuales a menos que tengas su enlace. La radio se reiniciará.';

  @override
  String get csReplaceLoraBody =>
      'Se sobrescribirán las 8 ranuras de canal y los ajustes LoRa. Perderás el acceso a los canales actuales a menos que tengas su enlace. La radio se reiniciará.';

  @override
  String get csAddBody =>
      'Los canales nuevos del enlace van a ranuras libres. Los canales existentes y los ajustes LoRa no cambian.';

  @override
  String get csApply => 'Aplicar';

  @override
  String get csAlreadyThere =>
      'Todos los canales del enlace ya están en la radio.';

  @override
  String csWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canales escritos y verificados desde la radio.',
      one: '$count canal escrito y verificado desde la radio.',
    );
    return '$_temp0';
  }

  @override
  String csNotVerified(String error) {
    return 'Importación sin verificar: $error\nNo se reenviará nada automáticamente.';
  }

  @override
  String csRefused(String error) {
    return 'Importación rechazada: $error';
  }

  @override
  String csFailed(String error) {
    return 'La importación falló: $error';
  }

  @override
  String get csImportTitle => 'Importar canales';

  @override
  String get csScan => 'Escanear código QR del canal';

  @override
  String get csScanTitle => 'Escanear QR del canal';

  @override
  String get csLinkLabel => 'Enlace de canal de Meshtastic';

  @override
  String get csPaste => 'Pegar';

  @override
  String csLora(String region, String modem) {
    return 'LoRa: $region, $modem';
  }

  @override
  String get csCustomModem => 'módem personalizado';

  @override
  String get csAdd => 'Añadir a la radio';

  @override
  String get csReplaceAll => 'Reemplazar todo';

  @override
  String get csApplyRadio => 'Aplicar a la radio';

  @override
  String get trTitle => 'Planifica tu viaje';

  @override
  String get trName => 'Nombre del viaje';

  @override
  String trContacts(int count, int max) {
    return 'CONTACTOS DEL VIAJE ($count/$max)';
  }

  @override
  String get trContactsSub =>
      'Los reportes y el SOS les llegan a cada uno como mensaje directo.';

  @override
  String get trNoNodes => 'Aún no hay nodos';

  @override
  String get trNoNodesSub =>
      'Conéctate a tu radio para que aparezcan aquí los nodos cercanos y tus favoritos.';

  @override
  String get trOverdue => 'Aviso de retraso';

  @override
  String get trOverdueHelp =>
      'Te avisa cuando no se ha oído a un contacto del viaje durante este tiempo';

  @override
  String get trOff => 'Desactivado';

  @override
  String trMinutes(int count) {
    return '$count min';
  }

  @override
  String trHours(int count) {
    return '$count h';
  }

  @override
  String get trReminder => 'Recordatorio de reporte';

  @override
  String get trReminderHelp =>
      'Te recuerda reportarte este tiempo después de tu último reporte';

  @override
  String trEvery(String time) {
    return 'Cada $time';
  }

  @override
  String get trSosChannel => 'Enviar también el SOS a un canal';

  @override
  String get trSosChannelHelp =>
      'Todos los de ese canal ven tu SOS, no solo los contactos del viaje';

  @override
  String get trContactsOnly => 'No, solo contactos del viaje';

  @override
  String trChannelItem(int index, String name) {
    return 'Canal $index • $name';
  }

  @override
  String get trDefault => 'Predeterminado';

  @override
  String get trReadiness => 'Comprobación previa';

  @override
  String get trEnd => 'Terminar viaje';

  @override
  String get trStart => 'Empezar viaje';

  @override
  String trRunning(String time) {
    return 'Viaje en curso desde las $time. Los avisos de retraso y los recordatorios están activados.';
  }

  @override
  String get trNotRunning =>
      'Al empezar el viaje se activan los avisos de retraso y los recordatorios de reporte. Los reportes y el SOS funcionan en cualquier momento.';

  @override
  String get pvEncryptedOn => 'El historial de chat ahora está cifrado.';

  @override
  String get pvEncryptedOff => 'El historial de chat ya no está cifrado.';

  @override
  String get pvLockOnReason => 'Activar el bloqueo de la aplicación';

  @override
  String get pvLockOffReason => 'Desactivar el bloqueo de la aplicación';

  @override
  String get pvLockUnchanged => 'No se cambió el bloqueo de la aplicación.';

  @override
  String get pvStored1 =>
      'Historial de chat y colas sin conexión de cada radio (los 500 mensajes más recientes por radio)';

  @override
  String get pvStored2 =>
      'NodeVault: los nodos que oyeron tus radios, más tus favoritos y notas';

  @override
  String get pvStored3 => 'Puntos de ruta recibidos de la malla';

  @override
  String get pvStored4 =>
      'Registro de incidentes y de cobertura, solo si los creas';

  @override
  String get pvStored5 =>
      'Ajustes de avisos de campo, bot, ubicación y apariencia';

  @override
  String get pvStored6 => 'Teselas de mapa de las zonas que has visto';

  @override
  String get pvSent1 =>
      'Los mensajes que envías van a tu radio, que los transmite por la malla con la clave de cifrado del canal';

  @override
  String get pvSent2 =>
      'La ubicación de tu teléfono, solo mientras \"Compartir ubicación del teléfono\" esté activado, con la precisión que elijas';

  @override
  String get pvSent3 =>
      'Las peticiones de posición, telemetría y traceroute que inicies';

  @override
  String get pvSent4 =>
      'Peticiones de teselas a los servidores de OpenStreetMap cuando ves el mapa; ven tu dirección IP';

  @override
  String get pvSent5 =>
      'Peticiones de teselas topográficas a los servidores de OpenTopoMap, solo mientras se muestra el mapa topográfico; ven tu dirección IP';

  @override
  String get pvSent6 =>
      'Puntos de un enlace al servicio de elevación Open-Meteo, solo cuando compruebas un enlace en el planificador';

  @override
  String get pvDisconnectFirst =>
      'Desconecta la radio antes de borrar los datos del teléfono.';

  @override
  String get pvDeleteAllQ => '¿Borrar todos los datos del teléfono?';

  @override
  String get pvDeleteChatsQ => '¿Borrar el historial de chat?';

  @override
  String get pvDeleteAllBody =>
      'Borra de este teléfono los chats y colas sin conexión de todas las radios, NodeVault, favoritos y notas, puntos de ruta, registros de campo, teselas de mapa guardadas y todos los ajustes de la aplicación. Los ajustes de la radio no cambian. No se puede deshacer; haz antes una copia de seguridad de los datos del teléfono si puedes necesitarlos.\n\nLa aplicación se cierra después.';

  @override
  String get pvDeleteChatsBody =>
      'Borra de este teléfono el historial de chat y los mensajes en cola de todas las radios. Los mensajes ya enviados por la malla no se ven afectados. No se puede deshacer.\n\nLa aplicación se cierra después.';

  @override
  String get pvDelete => 'Borrar';

  @override
  String pvDeleteFailed(String error) {
    return 'No se pudo borrar: $error';
  }

  @override
  String get pvDeleted => 'Borrado';

  @override
  String get pvDeletedBody =>
      'NOTORYX Connect se cerrará ahora para que no se vuelva a guardar nada que siga en memoria.';

  @override
  String get pvCloseApp => 'Cerrar la aplicación';

  @override
  String get pvTitle => 'Privacidad y datos';

  @override
  String get pdTitle => 'Lo que sale de este teléfono';

  @override
  String get pdEntrySub =>
      'Todo lo que la app puede enviar, a dónde va y qué está activado';

  @override
  String get pdIntro =>
      'Todo lo que NOTORYX Connect puede enviar fuera de este teléfono, a dónde va y si está activado ahora. Desactívalo aquí o déjalo para cuando lo necesites.';

  @override
  String pdSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos están activados para enviar.',
      one: '1 elemento está activado para enviar.',
      zero: 'No hay nada activado para enviar.',
    );
    return '$_temp0';
  }

  @override
  String get pdInternet => 'Por internet';

  @override
  String get pdMesh => 'Por la malla';

  @override
  String get pdOtherApps => 'A otras apps de este teléfono';

  @override
  String get pdOn => 'Activado';

  @override
  String get pdOff => 'Desactivado';

  @override
  String get pdWhenAsked => 'Solo cuando lo usas';

  @override
  String get pdMapTiles => 'Imágenes del mapa';

  @override
  String get pdMapTilesSub =>
      'Se descargan de OpenStreetMap u OpenTopoMap cuando miras una zona nueva. Ven esa zona y tu dirección IP. Las zonas vistas quedan en el teléfono para usarlas sin conexión.';

  @override
  String get pdPlaceSearch => 'Buscar en línea';

  @override
  String get pdPlaceSearchSub =>
      'Al pulsar Buscar en línea en el mapa, el texto de búsqueda va a Nominatim de OpenStreetMap.';

  @override
  String get pdTerrain => 'Comprobar terreno';

  @override
  String get pdTerrainSub =>
      'Al comprobar la línea de visión, las dos posiciones van al servicio de elevación Open-Meteo.';

  @override
  String get pdTrails => 'Descarga de senderos';

  @override
  String get pdTrailsSub =>
      'Al descargar senderos, la zona del mapa va al servicio Overpass.';

  @override
  String get pdLinkPreviewsSub =>
      'Abre los enlaces de los mensajes para mostrar un título. El sitio web ve tu dirección IP.';

  @override
  String get pdMqtt => 'Proxy MQTT';

  @override
  String get pdMqttSub =>
      'Pasa el tráfico MQTT de tu radio por la conexión a internet de este teléfono, al servidor configurado en la radio.';

  @override
  String get pdModeration => 'Moderación';

  @override
  String get pdModerationSub =>
      'Descarga la lista de remitentes marcados. Solo se envía un informe cuando lo presentas tú.';

  @override
  String get pdWebhooks => 'Direcciones web de automatizaciones';

  @override
  String get pdWebhooksSub =>
      'Las automatizaciones que creas con una dirección web envían sus datos allí cuando se ejecutan.';

  @override
  String get pdLocation => 'Compartir mi ubicación';

  @override
  String get pdLocationSub =>
      'La posición de tu teléfono va a tu radio, que la comparte en la malla.';

  @override
  String get pdTak => 'Puente ATAK';

  @override
  String get pdTakSub =>
      'Envía posiciones y mensajes de la malla a ATAK en este teléfono. Nada va a internet.';

  @override
  String get pdSms => 'Relé SMS';

  @override
  String get pdSmsSub =>
      'Reenvía mensajes de la malla como SMS a los contactos que permitas.';

  @override
  String get pdNeverSent =>
      'La app nunca envía: historial de chats, claves, copias de seguridad ni el informe de soporte. Solo salen si los compartes tú.';

  @override
  String get pvIntro =>
      'NOTORYX Connect no tiene cuenta, analíticas, anuncios ni servidores propios. Todo lo que guarda se queda en el almacenamiento privado de la aplicación en tu teléfono y se elimina si la desinstalas.';

  @override
  String get pvAppLock => 'Bloqueo de la aplicación';

  @override
  String get pvAppLockSub =>
      'Pide tu huella, cara o bloqueo de pantalla al abrir la aplicación y tras un minuto fuera. También lo necesitarás para llegar al SOS. La radio sigue conectada.';

  @override
  String get pvAppLockNone =>
      'Configura un bloqueo de pantalla en este teléfono para usar el bloqueo de la aplicación.';

  @override
  String get pvEncrypt => 'Cifrar el historial de chat';

  @override
  String get pvEncryptSub =>
      'Cifra los mensajes guardados con una clave que se guarda en el almacenamiento seguro del teléfono. Si se pierde esa clave, por ejemplo al cambiar de teléfono, el historial guardado no se podrá leer. Exporta antes lo que necesites.';

  @override
  String get pvStored => 'Guardado en este teléfono';

  @override
  String get pvSent => 'Enviado fuera de este teléfono';

  @override
  String get pvDeleteChats => 'Borrar el historial de chat';

  @override
  String get pvDeleteAll => 'Borrar todos los datos del teléfono';

  @override
  String pbFailed(String error) {
    return 'La operación falló: $error';
  }

  @override
  String get pbShortPassword =>
      'Usa al menos 12 caracteres para la contraseña de la copia.';

  @override
  String get pbCreated =>
      'Copia creada. Guarda el archivo fuera de este teléfono. Guarda la contraseña aparte; no se puede recuperar.';

  @override
  String get pbDisconnectFirst =>
      'Desconecta la radio antes de restaurar los datos del teléfono.';

  @override
  String get pbReplaceQ => '¿Reemplazar todos los datos del teléfono?';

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
    return 'Copia creada el $date con la versión $version.\n\nTiene historial de chat de $_temp0 ($messages mensajes) y $items elementos guardados en total.\n\nSe reemplaza todo lo que NOTORYX Connect guarda en este teléfono (chats, colas sin conexión, NodeVault, puntos de ruta, registros de campo y ajustes). Los ajustes de la radio no cambian. La aplicación se cierra al terminar la restauración; vuelve a abrirla para continuar.';
  }

  @override
  String get pbReplace => 'Reemplazar datos del teléfono';

  @override
  String get pbRestored => 'Restauración completada';

  @override
  String get pbRestoredBody =>
      'NOTORYX Connect se cerrará ahora para que nada que siga en memoria sobrescriba los datos restaurados. Vuelve a abrirla para continuar.';

  @override
  String get pbTitle => 'Copia de seguridad del teléfono';

  @override
  String get pbIntro =>
      'Guarda una copia de todo lo que NOTORYX Connect almacena en este teléfono: historial de chat y colas sin conexión de todas las radios, favoritos y notas de NodeVault, puntos de ruta, registros de campo y ajustes. Sirve para cambiar de teléfono. El archivo se cifra con tu contraseña. Los ajustes de la radio tienen su propia copia.';

  @override
  String get pbPassword => 'Contraseña de la copia (al menos 12 caracteres)';

  @override
  String get pbCreate => 'Crear archivo de copia';

  @override
  String get pbSaveToPhone => 'Guardar copia en el teléfono';

  @override
  String get pbShareBackup => 'Compartir archivo de copia';

  @override
  String get pbSaved =>
      'Copia guardada. Para pasar a un teléfono nuevo, copia también el archivo fuera de este. Guarda la contraseña aparte; no se puede recuperar.';

  @override
  String get rbPasteFirst =>
      'Primero pega la copia cifrada guardada en el cuadro.';

  @override
  String get pbShowPassword => 'Mostrar contraseña';

  @override
  String get pbHidePassword => 'Ocultar contraseña';

  @override
  String get pbConfirmPassword =>
      'Escribe la contraseña otra vez (solo copias nuevas)';

  @override
  String get pbMismatch =>
      'Las dos contraseñas no coinciden. Escríbelas de nuevo; la copia solo se abre con la contraseña exacta.';

  @override
  String get pbVerifyFailed =>
      'La copia nueva no se abrió con esta contraseña, así que no se guardó. Inténtalo de nuevo.';

  @override
  String get pbVerified =>
      'Comprobado: este archivo se abre con tu contraseña.';

  @override
  String get pbWrongPassword =>
      'Esa contraseña no abre esta copia. Revisa mayúsculas, espacios y caracteres parecidos (0 y O, 1 y l) e inténtalo de nuevo. El archivo de copia no ha cambiado.';

  @override
  String get pbRestore => 'Restaurar desde archivo';

  @override
  String get rbFailed =>
      'La operación falló. Si había empezado una restauración, los ajustes pueden haber cambiado en parte. Vuelve a conectar y revisa la radio antes de reintentar.';

  @override
  String get rbReady =>
      'Copia cifrada lista. Cópiala y guárdala en un archivo de texto. Guarda la contraseña aparte; no se puede recuperar.';

  @override
  String get rbReplaceQ => '¿Reemplazar los ajustes de la radio?';

  @override
  String rbSummary(
    String source,
    String firmware,
    String date,
    String target,
    int configs,
    int modules,
  ) {
    return 'Copia de la radio $source (firmware $firmware), creada el $date.\n\nDestino: $target. Reemplaza los nombres del propietario, las 8 ranuras de canal con sus claves secretas, $configs secciones de configuración y $modules módulos. No se restauran las claves de identidad y seguridad del dispositivo, las credenciales de sesión, los chats del teléfono ni los mapas (usa la copia de datos del teléfono para eso).\n\nHaz antes una copia del destino. La radio puede reiniciarse o perder la conexión con la malla. Una escritura en la radio no garantiza poder deshacerla tras un fallo de corriente o de conexión.';
  }

  @override
  String get rbReplace => 'Reemplazar ajustes';

  @override
  String get rbRadioChanged => 'La radio conectada cambió.';

  @override
  String get rbRestored =>
      'Restauración completada. La nueva lectura de la radio coincide con la copia.';

  @override
  String get rbTitle => 'Copia cifrada de la radio';

  @override
  String get rbIntro =>
      'Guarda una copia de la configuración y los módulos que informa el firmware, todas las ranuras de canal y los nombres del propietario. Las claves de canal y las credenciales de red o módulos se cifran con contraseña. Se excluyen las claves de identidad del dispositivo y las credenciales de sesión.';

  @override
  String get rbCreate => 'Crear copia cifrada';

  @override
  String get rbText => 'Texto de la copia cifrada';

  @override
  String get rbTextHint => 'Pega una copia cifrada guardada para restaurarla';

  @override
  String get rbCopied =>
      'Copia cifrada copiada. Guárdala en un archivo de texto.';

  @override
  String get rbCopy => 'Copiar copia cifrada';

  @override
  String get rbReview => 'Revisar y restaurar';

  @override
  String get raPower => 'Energía';

  @override
  String get raDisplay => 'Pantalla';

  @override
  String get raLoraQ => '¿Cambiar los ajustes LoRa a distancia?';

  @override
  String get raLoraBody =>
      'Si el nodo queda en una región, preajuste o frecuencia distinta del resto de la malla, ya no se podrá contactar y alguien tendrá que arreglarlo en persona.';

  @override
  String get raSaveAnyway => 'Guardar de todos modos';

  @override
  String raSent(String section) {
    return 'Ajustes de $section enviados. El nodo puede reiniciarse para aplicarlos.';
  }

  @override
  String get raNameSent => 'Nombre enviado al nodo.';

  @override
  String raRestartQ(String name) {
    return '¿Reiniciar $name?';
  }

  @override
  String get raRestartBody =>
      'El nodo sale de la malla un rato mientras se reinicia.';

  @override
  String get raRestart => 'Reiniciar';

  @override
  String get raRestartRequested => 'Reinicio solicitado.';

  @override
  String get raDiscardQ => '¿Descartar los cambios?';

  @override
  String get raDiscardBody => 'Tus cambios no se han enviado al nodo.';

  @override
  String get raDiscard => 'Descartar';

  @override
  String get raTitle => 'Administración remota';

  @override
  String get raIntro =>
      'Cambia los ajustes de este nodo a través de la malla. Cada petición usa tiempo de aire y puede tardar hasta un minuto.';

  @override
  String get raUnavailable => 'La administración remota no está disponible';

  @override
  String get raWaiting => 'Esperando al nodo';

  @override
  String get raAccess => 'Acceso';

  @override
  String get raAccessHint =>
      'Pide sus datos al nodo. Si responde, tu radio puede administrarlo.';

  @override
  String get raCheckAccess => 'Comprobar acceso';

  @override
  String get raAccessConfirmed => 'Acceso confirmado';

  @override
  String raFirmware(String version, String role) {
    return 'Firmware $version · $role';
  }

  @override
  String get raUnknown => 'desconocido';

  @override
  String get raNoName => 'Sin nombre';

  @override
  String raShortName(String name) {
    return 'Nombre corto $name';
  }

  @override
  String get raRename => 'Cambiar nombre';

  @override
  String get raRestartNode => 'Reiniciar nodo';

  @override
  String get raSettings => 'Ajustes';

  @override
  String get raLoraWarning =>
      'Un ajuste LoRa incorrecto puede dejar este nodo fuera de la malla. Cámbialo solo si puedes llegar al nodo en persona.';

  @override
  String raSend(String section) {
    return 'Enviar ajustes de $section';
  }

  @override
  String get raUndo => 'Deshacer';

  @override
  String get raKeyTitle => 'Clave de administración de tu radio';

  @override
  String raKeyBody(String name) {
    return 'Para que $name acepte cambios, su dueño debe añadir esta clave en Ajustes de la radio → Seguridad → Clave de administración, con cualquier aplicación de Meshtastic.';
  }

  @override
  String get raNoKey => 'Tu radio aún no ha informado su clave.';

  @override
  String get raCopyKey => 'Copiar clave de administración';

  @override
  String get raKeyCopied => 'Clave de administración copiada.';

  @override
  String get raRenameTitle => 'Cambiar el nombre del nodo';

  @override
  String get raSendButton => 'Enviar';

  @override
  String get frSaluteTitle => 'Informe SALUTE';

  @override
  String get frNineTitle => 'Evacuación médica de 9 líneas';

  @override
  String get frSaluteS => 'Tamaño';

  @override
  String get frSaluteSHint => 'Cuántas personas o vehículos';

  @override
  String get frSaluteA => 'Actividad';

  @override
  String get frSaluteAHint => 'Qué están haciendo';

  @override
  String get frSaluteL => 'Ubicación';

  @override
  String get frSaluteLHint => 'Dónde están';

  @override
  String get frSaluteU => 'Unidad';

  @override
  String get frSaluteUHint => 'Quiénes son, uniforme o distintivos';

  @override
  String get frSaluteT => 'Hora';

  @override
  String get frSaluteTHint => 'Cuándo los viste';

  @override
  String get frSaluteE => 'Equipo';

  @override
  String get frSaluteEHint => 'Qué llevan consigo';

  @override
  String get frNine1 => 'Lugar de recogida';

  @override
  String get frNine1Hint => 'Coordenadas o punto de referencia';

  @override
  String get frNine2 => 'Frecuencia de radio e indicativo';

  @override
  String get frNine2Hint => 'Cómo contactarte';

  @override
  String get frNine3 => 'Pacientes por urgencia';

  @override
  String get frNine3Hint => 'Por ejemplo 1 urgente, 2 de rutina';

  @override
  String get frNine4 => 'Equipo especial';

  @override
  String get frNine4Hint => 'Ninguno, grúa, extracción, respirador';

  @override
  String get frNine5 => 'Pacientes por tipo';

  @override
  String get frNine5Hint => 'En camilla o caminando';

  @override
  String get frNine6 => 'Seguridad en la recogida';

  @override
  String get frNine6Hint => 'Sin amenaza, posible o escolta armada';

  @override
  String get frNine7 => 'Cómo está señalizado el lugar';

  @override
  String get frNine7Hint => 'Panel, humo, luz o nada';

  @override
  String get frNine8 => 'Estado del paciente';

  @override
  String get frNine8Hint => 'Quiénes son los pacientes';

  @override
  String get frNine9 => 'Peligros y terreno';

  @override
  String get frNine9Hint => 'Pendiente, cables, contaminación';

  @override
  String get svcConnectToCheckIn => 'Conéctate a una radio para reportarte.';

  @override
  String get svcChooseContacts => 'Elige primero los contactos del viaje.';

  @override
  String get svcConnectToSos => 'Conéctate a una radio para enviar un SOS.';

  @override
  String get svcChooseSosTargets =>
      'Elige primero contactos del viaje o un canal para el SOS.';

  @override
  String svcFirmwareUnsupported(String version, String minimum, String url) {
    return 'Tu radio tiene el firmware $version. NOTORYX Connect necesita $minimum o posterior para cambiar los ajustes de la radio, así que los ajustes son de solo lectura. Los mensajes siguen funcionando. Actualízalo en $url.';
  }

  @override
  String svcFirmwareOutdated(String version, String recommended, String url) {
    return 'Tu radio tiene el firmware $version. Al actualizar a $recommended o posterior en $url se activan funciones nuevas, como las lecturas de sensores y la comprobación de claves de seguridad.';
  }

  @override
  String get svcToday => 'Hoy';

  @override
  String get svcYesterday => 'Ayer';

  @override
  String get svcLowBatteryOwn => 'La batería de tu radio está baja';

  @override
  String svcLowBattery(String name) {
    return 'La batería de $name está baja';
  }

  @override
  String svcLowBatteryOwnBody(int level) {
    return 'Tu radio informa de un $level% de batería.';
  }

  @override
  String svcLowBatteryBody(String name, int level) {
    return '$name informa de un $level% de batería.';
  }

  @override
  String svcNewNode(String name) {
    return 'Nodo nuevo: $name';
  }

  @override
  String svcNewNodeBody(String name) {
    return 'Tu radio oyó a $name por primera vez.';
  }

  @override
  String get svcMeshQuieter => 'La malla está más silenciosa';

  @override
  String svcMeshQuieterBody(int active, int peak) {
    return 'Se oyeron $active nodos en la última hora, frente a $peak. Puede que un repetidor haya caído o que te hayas alejado del alcance.';
  }

  @override
  String svcQuiet(String name) {
    return '$name está en silencio';
  }

  @override
  String svcQuietBody(String time) {
    return 'Sin noticias desde hace $time.';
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
  String get svcReply => 'Responder';

  @override
  String get svcDirectChannel => 'Mensajes directos';

  @override
  String get svcDirectChannelSub => 'Mensajes que te envían por la malla.';

  @override
  String get svcChannelChannel => 'Mensajes de canal';

  @override
  String get svcChannelChannelSub => 'Mensajes en tus canales de la malla.';

  @override
  String get svcFieldChannel => 'Avisos de campo';

  @override
  String get svcFieldChannelSub =>
      'Batería baja, nodos nuevos y favoritos que quedan en silencio.';

  @override
  String svcFromChannel(String sender, int channel) {
    return '$sender • canal $channel';
  }

  @override
  String mapHeatSummary(int strong, int fair, int weak, int readings) {
    return 'Mapa de cobertura: $strong zonas fuertes, $fair regulares y $weak débiles, de $readings lecturas.';
  }

  @override
  String get nrTitle => 'Pasar a una radio nueva';

  @override
  String nrSub(int done, int total) {
    return '$done de $total hechos';
  }

  @override
  String get nrStep1 =>
      'Con la radio antigua conectada, crea aquí una copia cifrada y guarda el texto en un lugar seguro.';

  @override
  String get nrStep2 =>
      'Anota la región y el preajuste de módem de la radio antigua (Ajustes de la radio → LoRa).';

  @override
  String get nrStep3 =>
      'Actualiza el firmware de la radio nueva a la misma versión o a una posterior.';

  @override
  String get nrStep4 =>
      'Conecta la radio nueva y configura primero su región, para que pueda transmitir.';

  @override
  String get nrStep5 =>
      'Pega la copia, revísala y restaura. Usa la misma contraseña.';

  @override
  String get nrStep6 =>
      'Revisa los canales: los nombres y las claves deben coincidir; envía un mensaje de prueba a alguien en cada canal.';

  @override
  String get nrStep7 =>
      'La radio nueva tiene su propio ID de nodo y su clave de seguridad. Avisa a tus contactos y vuelve a añadirla como administradora en los nodos que gestionas a distancia.';

  @override
  String get nrReset => 'Empezar de nuevo';

  @override
  String get cpLabel => 'Posición compartida en este canal';

  @override
  String get cpHelp =>
      'Qué tan exacta es la posición de tu radio al enviarse en este canal. Los demás canales tienen su propio ajuste.';

  @override
  String get cpNotSet => 'Sin configurar: decide el firmware';

  @override
  String get cpNone => 'No compartir la posición';

  @override
  String get cpExact => 'Posición exacta';

  @override
  String cpWithin(String distance) {
    return 'A unos $distance';
  }

  @override
  String get rdBattery => 'Batería de la radio';

  @override
  String get rdNotReported => 'Aún no informado.';

  @override
  String get rdExternal => 'Con alimentación externa.';

  @override
  String rdChargeNow(int level) {
    return '$level%. Carga la radio antes de salir.';
  }

  @override
  String rdChargeSoon(int level) {
    return '$level%. Plantéate cargarla o llevar una batería externa.';
  }

  @override
  String rdLevel(int level) {
    return '$level%.';
  }

  @override
  String get rdFirmware => 'Firmware';

  @override
  String get rdConnectToCheck => 'Conecta tu radio para comprobarlo.';

  @override
  String get rdTooOld => 'Demasiado antiguo.';

  @override
  String get rdUpdateRecommended => 'Se recomienda actualizar.';

  @override
  String get rdVersionUnknown => 'Versión no informada.';

  @override
  String get rdSupported => 'Compatible.';

  @override
  String get rdChannels => 'Canales';

  @override
  String get rdNoChannels => 'Esta radio no tiene canales.';

  @override
  String rdSosChannelGone(int channel) {
    return 'El canal de SOS $channel ya no existe. Elige otro en tu plan de viaje.';
  }

  @override
  String rdChannelsSet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canales configurados.',
      one: '$count canal configurado.',
    );
    return '$_temp0';
  }

  @override
  String get rdContacts => 'Contactos del viaje';

  @override
  String get rdChooseContacts => 'Elige quién recibe tus reportes y tu SOS.';

  @override
  String rdNoRoute(String names) {
    return 'No hay ruta hasta $names.';
  }

  @override
  String rdNotHeard(String names) {
    return 'Sin oír en las últimas 2 horas: $names. Haz una prueba de ruta o comprueba que estén encendidos.';
  }

  @override
  String rdAllHeard(int count) {
    return 'Los $count se oyeron hace poco.';
  }

  @override
  String get rdPosition => 'Posición';

  @override
  String get rdRecentPosition => 'Tu radio tiene una posición reciente.';

  @override
  String get rdWaitingPhone =>
      'Esperando una posición de este teléfono. Comprueba que la ubicación esté activada.';

  @override
  String get rdNoPosition =>
      'No hay una posición reciente, así que los demás no ven dónde estás. Activa el GPS de la radio o comparte la ubicación de este teléfono.';

  @override
  String get rdBackground => 'Segundo plano';

  @override
  String get rdBackgroundRestricted =>
      'La optimización de batería puede cortar la conexión con la pantalla apagada. Configura NOTORYX Connect como \"Sin restricciones\".';

  @override
  String get rdBackgroundOk =>
      'La aplicación puede seguir conectada con la pantalla apagada.';

  @override
  String get rdCouldntCheck => 'No se pudo comprobar.';

  @override
  String get rpTitle => 'Comprobación previa';

  @override
  String get rpReady => 'Listo para salir';

  @override
  String get rpCheck => 'Revisa esto antes de salir';

  @override
  String get rpNotReady => 'Aún no está listo';

  @override
  String get rpNeedRadio => 'Algunas comprobaciones necesitan tu radio';

  @override
  String get rpNotReceived =>
      'Enviado o en cola no significa recibido. Acordad un plan alternativo.';

  @override
  String get rpTestRoute => 'Probar una ruta';

  @override
  String get rpTestHint =>
      'Envía una petición de ruta a ese contacto. Úsalo con moderación en mallas con mucho tráfico.';

  @override
  String get rpRouteFound => 'Ruta encontrada';

  @override
  String get rpNoRoute => 'No se encontró ruta';

  @override
  String get rpNotTested => 'Sin probar';

  @override
  String get rpTest => 'Probar';

  @override
  String get rpStatusReady => 'Listo';

  @override
  String get rpStatusCheck => 'Revisar';

  @override
  String get rpStatusFix => 'Corregir antes';

  @override
  String get rpStatusUnknown => 'Desconocido';

  @override
  String get cdFixBluetooth => 'Activar Bluetooth';

  @override
  String get cdFixPermission => 'Permitir el acceso a Bluetooth';

  @override
  String get cdFixBattery => 'Abrir ajustes de batería';

  @override
  String get cdFixRetry => 'Reintentar';

  @override
  String get cdFixScan => 'Buscar radios';

  @override
  String get cdFixFirmware => 'Cómo actualizar';

  @override
  String get cdTheRadio => 'la radio';

  @override
  String get cdYourRadio => 'tu radio';

  @override
  String get cdBluetoothOffDetail =>
      'El Bluetooth está apagado. Actívalo y la aplicación se volverá a conectar sola.';

  @override
  String get cdPermissionDetail =>
      'La aplicación no tiene permiso para usar Bluetooth. Permite \"Dispositivos cercanos\" cuando se te pida, o en Ajustes de Android → Aplicaciones → NOTORYX Connect → Permisos.';

  @override
  String cdPairedDetail(String name) {
    return 'Puede que $name esté conectada a otro teléfono o aplicación. Una radio solo habla con un teléfono a la vez: cierra la otra aplicación o apaga el Bluetooth del otro teléfono y vuelve a intentarlo. Si sigue fallando, olvida la radio en los ajustes de Bluetooth de Android y vuelve a emparejarla.';
  }

  @override
  String cdTimeoutDetail(String name) {
    return '$name no respondió a tiempo. Acércate, comprueba que esté encendida o reiníciala y vuelve a intentarlo.';
  }

  @override
  String get cdNetworkDetail =>
      'No se pudo contactar con la radio por la red. Comprueba que el teléfono y la radio estén en la misma Wi-Fi y que la dirección y el puerto (normalmente 4403) sean correctos.';

  @override
  String get cdUsbDetail =>
      'Falló la conexión USB. Desconecta y vuelve a conectar el cable, y permite el acceso USB cuando Android lo pida.';

  @override
  String cdGaveUpDetail(String name) {
    return 'La conexión se cortó y no se pudo reconectar. Comprueba que $name esté encendida y al alcance y vuelve a intentarlo.';
  }

  @override
  String get cdNotMeshtasticDetail =>
      'El dispositivo respondió, pero no parece una radio Meshtastic o su firmware es demasiado antiguo.';

  @override
  String get cdUnknownProblem => 'Problema desconocido.';

  @override
  String get cdBluetooth => 'Bluetooth';

  @override
  String get cdOn => 'Activado.';

  @override
  String get cdBluetoothOff => 'El Bluetooth está apagado.';

  @override
  String get cdCouldntCheck => 'No se pudo comprobar.';

  @override
  String get cdAccess => 'Acceso a Bluetooth';

  @override
  String get cdAllowed => 'Permitido.';

  @override
  String get cdNotAllowed =>
      'La aplicación no tiene permiso para buscar radios y conectarse a ellas.';

  @override
  String get cdLink => 'Conexión con la radio';

  @override
  String cdConnectedTo(String name) {
    return 'Conectado a $name.';
  }

  @override
  String cdConnectingTo(String name) {
    return 'Conectando con $name…';
  }

  @override
  String get cdNoneFound =>
      'No se encontraron radios. Comprueba que la radio esté encendida y a pocos metros, que tenga el Bluetooth activado en sus ajustes y que no esté conectada a otro teléfono.';

  @override
  String get cdNotConnected => 'Sin conexión.';

  @override
  String get cdBackground => 'Segundo plano';

  @override
  String get cdBatteryOptimised =>
      'La optimización de batería puede cortar la conexión con la radio cuando la pantalla está apagada. Configura NOTORYX Connect como \"Sin restricciones\".';

  @override
  String get cdBackgroundOk =>
      'La conexión puede seguir abierta con la pantalla apagada.';

  @override
  String get cdFirmware => 'Firmware';

  @override
  String get cdFirmwareTooOld => 'Firmware demasiado antiguo.';

  @override
  String get cdSupported => 'Compatible.';

  @override
  String get cpFlasherCopied =>
      'Se copió flasher.meshtastic.org. Ábrelo en un ordenador con la radio conectada.';

  @override
  String cpFixFailed(String error) {
    return 'No funcionó: $error';
  }

  @override
  String get cpReportCopied =>
      'Informe copiado. Solo contiene datos de conexión: ni mensajes, ni claves, ni posiciones.';

  @override
  String get cpTitle => 'Diagnóstico de conexión';

  @override
  String get cpChecking => 'Comprobando…';

  @override
  String get cpNoProblems => 'No se encontraron problemas';

  @override
  String cpProblems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se encontraron $count problemas',
      one: 'Se encontró 1 problema',
    );
    return '$_temp0';
  }

  @override
  String get cpStillFails =>
      'Si la radio sigue sin conectarse, copia el informe de abajo y compártelo.';

  @override
  String get cpFixFirst => 'Soluciona el primer problema y vuelve a comprobar.';

  @override
  String get cpCheckAgain => 'Volver a comprobar';

  @override
  String get cpCopyReport => 'Copiar informe';

  @override
  String get cpRecentEvents => 'Eventos de conexión recientes';

  @override
  String get cpNoEvents =>
      'Nada todavía. Los eventos aparecen aquí a medida que la aplicación se conecta.';

  @override
  String get cpOk => 'Correcto';

  @override
  String get cpProblem => 'Problema';

  @override
  String get cpUnknown => 'Desconocido';

  @override
  String get sntTitle => 'Moderación comunitaria';

  @override
  String get sntToolSubtitle =>
      'Denuncia spam a los moderadores de NOTORYX y ve nodos marcados';

  @override
  String get sntIntro =>
      'Las denuncias llegan a los moderadores de NOTORYX, que revisan cada una a mano. Los bloqueos aprobados vuelven como lista orientativa: los nodos marcados llevan una etiqueta y nada se bloquea en la malla.';

  @override
  String get sntEnable => 'Usar moderación comunitaria';

  @override
  String get sntEnableSub =>
      'Desactivada por defecto. Mientras esté desactivada, NOTORYX nunca contacta con el servicio de moderación.';

  @override
  String get sntHide => 'Ocultar mensajes de remitentes marcados';

  @override
  String get sntHideSub =>
      'Solo mensajes de canal. Puedes desactivarlo cuando quieras.';

  @override
  String sntSynced(String time) {
    return 'Lista de bloqueos actualizada $time';
  }

  @override
  String get sntNeverSynced => 'Lista de bloqueos aún no descargada';

  @override
  String sntFlaggedCount(int count) {
    return 'Nodos marcados: $count';
  }

  @override
  String sntQueued(int count) {
    return 'Denuncias pendientes de envío: $count';
  }

  @override
  String get sntRefresh => 'Actualizar ahora';

  @override
  String get sntYourNode => 'Tu nodo';

  @override
  String get sntYourNodeClear => 'Tu nodo no está marcado.';

  @override
  String sntYourNodeFlagged(String caseRef) {
    return 'Tu nodo está marcado (caso $caseRef). Si es un error, puedes apelar.';
  }

  @override
  String get sntYourNodeUnknown => 'Conecta una radio para comprobar tu nodo.';

  @override
  String get sntAppealPending => 'Tu apelación está en revisión.';

  @override
  String get sntAppeal => 'Apelar';

  @override
  String get sntAppealOther => 'Apelar un caso por número';

  @override
  String get sntYourReports => 'Tus denuncias recientes';

  @override
  String get sntStateReview => 'En revisión por los moderadores';

  @override
  String get sntStateClosed => 'Cerrada por los moderadores';

  @override
  String get sntReport => 'Denunciar a los moderadores';

  @override
  String sntReportTitle(String name) {
    return 'Denunciar a $name';
  }

  @override
  String get sntReasonSpam => 'Spam o publicidad';

  @override
  String get sntReasonFlooding => 'Saturar la malla';

  @override
  String get sntReasonAbuse => 'Acoso o abuso';

  @override
  String get sntReasonImpersonation => 'Suplantación';

  @override
  String get sntReasonOther => 'Otro';

  @override
  String get sntNote => 'Detalles (opcional)';

  @override
  String get sntIncludeMessage => 'Incluir este mensaje';

  @override
  String get sntSends =>
      'Envía el ID y el nombre del nodo, tu motivo y, si está marcado, este mensaje. No tu nombre, clave ni ubicación.';

  @override
  String get sntSend => 'Enviar denuncia';

  @override
  String sntSent(String caseRef) {
    return 'Denuncia enviada ($caseRef)';
  }

  @override
  String get sntQueuedOne => 'Sin conexión. La denuncia se enviará más tarde.';

  @override
  String sntRejected(String message) {
    return 'Denuncia no aceptada: $message';
  }

  @override
  String get sntOffPrompt => '¿Activar la moderación comunitaria?';

  @override
  String get sntTurnOn => 'Activar';

  @override
  String get sntFlagged => 'Marcado';

  @override
  String sntFlaggedHint(String caseRef) {
    return 'Marcado por los moderadores de NOTORYX (caso $caseRef). Solo orientativo.';
  }

  @override
  String get sntCaseRef => 'Número de caso (SNT-1234)';

  @override
  String get sntStatement => '¿Por qué debería levantarse el bloqueo?';

  @override
  String get sntContact => 'Contacto (opcional, solo lo ven los moderadores)';

  @override
  String get sntAppealSend => 'Enviar apelación';

  @override
  String get sntAppealReceived =>
      'Apelación enviada. Un moderador la revisará.';

  @override
  String get sntAppealUnknown => 'Ningún caso de Meshtastic tiene ese número.';

  @override
  String get sntAppealNotOpen =>
      'Ese caso no tiene un bloqueo activo o ya hay una apelación pendiente.';

  @override
  String get sntAppealTooMany =>
      'Demasiadas apelaciones. Inténtalo de nuevo en un minuto.';

  @override
  String get sntFailed =>
      'No se pudo contactar con el servicio de moderación. Inténtalo más tarde.';

  @override
  String get pvSent7 =>
      'Denuncias, apelaciones y consultas de la lista de bloqueos a los moderadores de NOTORYX a través de sentinel-relay.meshmayhem.org, solo si activas la moderación comunitaria';

  @override
  String get psTitle => 'Buscar un lugar';

  @override
  String get psHint => 'Nodo, punto de ruta o lugar';

  @override
  String get psNoLocal =>
      'Ningún nodo ni punto de ruta coincide. Prueba a buscar en línea.';

  @override
  String get psOnlineNote =>
      'La búsqueda en línea envía lo que escribiste al servicio Nominatim de OpenStreetMap, que también ve tu dirección IP. Necesita acceso a internet.';

  @override
  String get psSearchOnline => 'Buscar en línea';

  @override
  String get psTooSoon =>
      'Espera un segundo antes de volver a buscar en línea.';

  @override
  String get psOnlineFailed =>
      'No se pudo buscar en línea. Comprueba que el teléfono tenga acceso a internet y vuelve a intentarlo.';

  @override
  String get psNoOnline => 'No se encontraron lugares en línea.';

  @override
  String get psAttribution =>
      'Datos de lugares © colaboradores de OpenStreetMap';

  @override
  String get psKindNode => 'Nodo';

  @override
  String get psKindWaypoint => 'Punto de ruta';

  @override
  String get psKindOnline => 'Lugar';

  @override
  String get mapFindPlace => 'Buscar un lugar';

  @override
  String mapFoundPin(String name) {
    return 'Encontrado: $name';
  }

  @override
  String get pvSent8 =>
      'Lo que escribes en Buscar un lugar, al servicio Nominatim de OpenStreetMap, solo cuando pulsas Buscar en línea; ve tu dirección IP';

  @override
  String get takReceiveTitle => 'Desde ATAK';

  @override
  String get takReceiveIntro =>
      'Muestra en el mapa de esta aplicación los marcadores que comparte ATAK en este teléfono, como miembros del equipo y puntos del mapa. Se quedan en este teléfono y nunca se envían por la malla.';

  @override
  String get takReceiveSwitch => 'Mostrar marcadores de ATAK en el mapa';

  @override
  String get takReceivePort => 'Puerto UDP de escucha';

  @override
  String takReceiveStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrando $count marcadores',
      one: 'Mostrando $count marcador',
      zero: 'Escuchando. Aún no hay marcadores.',
    );
    return '$_temp0';
  }

  @override
  String takReceiveProblem(String error) {
    return 'No se pudo escuchar: $error';
  }

  @override
  String get takReceiveHowTo =>
      'En ATAK, abre Ajustes, luego Preferencias de red, luego Gestionar salidas, y añade una salida UDP a 127.0.0.1 en este puerto. Los marcadores desaparecen cuando ATAK indica que están caducados.';

  @override
  String get takLanReceiveIntro =>
      'Muestra marcadores que ATAK comparte por multidifusión en la red Wi-Fi local, como miembros del equipo y puntos del mapa.';

  @override
  String get takLanReceiveHowTo =>
      'En ATAK, abre Ajustes, luego Preferencias de red, luego Gestionar salidas, y añade una salida UDP Multicast al grupo 239.2.3.1 en este puerto. El puerto 6969 es el puerto multicast SA estándar de ATAK. Los marcadores desaparecen cuando ATAK indica que están caducados.';

  @override
  String get takClear => 'Borrar marcadores';

  @override
  String get takFriendly => 'Aliado';

  @override
  String get takHostile => 'Hostil';

  @override
  String get takNeutral => 'Neutral';

  @override
  String get takUnknown => 'Desconocido';

  @override
  String get takPoint => 'Punto del mapa';

  @override
  String mapTakPin(String kind, String callsign) {
    return 'ATAK $kind: $callsign';
  }

  @override
  String mapTakUpdated(String time, String stale) {
    return 'Desde ATAK, actualizado a las $time. Visible hasta las $stale.';
  }

  @override
  String get takSamePort =>
      'Usa un puerto distinto del que recibe las posiciones enviadas.';

  @override
  String get nodesFavoritesOnly => 'Solo favoritos';

  @override
  String get nodesNoFavorites => 'Aún no hay favoritos';

  @override
  String get nodesNoFavoritesHint =>
      'Abre un nodo y toca su estrella para confiar en él. Solo favoritos mostrará únicamente a las personas de confianza.';

  @override
  String get mapShowAllNodes => 'Mostrar todos los nodos';

  @override
  String get topologyTitle => 'Diagrama de red';

  @override
  String get topologyEmpty =>
      'Aún no hay nada que dibujar. Los nodos aparecen cuando tu radio sabe a cuántos saltos están o cuando un nodo envía Neighbor Info.';

  @override
  String get topologyHint =>
      'Tu radio está en el centro y cada anillo es un salto más. Las líneas son enlaces de los informes Neighbor Info (más gruesas = mejor señal) y nodos que tu radio oye directamente. Toca un punto para abrir el nodo.';

  @override
  String get topologyNoReports =>
      'Aún no hay informes Neighbor Info, así que solo tienen líneas los nodos oídos directamente. Activa el módulo Neighbor Info en tus radios para ver más enlaces.';

  @override
  String topologyRing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A $count saltos',
      one: 'A 1 salto',
      zero: 'Oídos directamente',
    );
    return '$_temp0';
  }

  @override
  String topologyLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enlaces',
      one: '1 enlace',
    );
    return '$_temp0';
  }

  @override
  String topologySemantics(int count, int rings) {
    return 'Diagrama de red: $count nodos en $rings anillos alrededor de tu radio.';
  }

  @override
  String get mapRouteWatchTitle => 'Alerta de salida de ruta';

  @override
  String get mapRouteWatchLimit => 'Avisar cuando alguien esté a más de';

  @override
  String get mapRouteWatchWho => 'Vigilar';

  @override
  String get mapRouteWatchHint =>
      'Cada persona vigilada que haya estado en la ruta avisa una vez al pasar el límite, y de nuevo solo tras volver. La alerta sigue funcionando aunque caduquen los puntos de la ruta. Una ruta a la vez.';

  @override
  String get mapRouteWatchStart => 'Vigilar';

  @override
  String get mapRouteWatchStop => 'Detener';

  @override
  String mapRouteWatching(String name, String distance) {
    return 'Vigilando $name • aviso a más de $distance';
  }

  @override
  String get njTitle => 'Diario de nodos';

  @override
  String get njToolSub =>
      'Cada nodo que este teléfono ha oído y cómo se comporta';

  @override
  String get njSubtitle =>
      'Se guarda en este teléfono para todas las radios. Las etiquetas son estimaciones según lo oído.';

  @override
  String get njStorageProblem =>
      'No se pudo leer el diario. Las entradas nuevas se conservan hasta cerrar la app.';

  @override
  String get njEmptyTitle => 'Aún no se ha oído nada';

  @override
  String get njEmptyDetail =>
      'Los nodos aparecen aquí la primera vez que una radio los oye.';

  @override
  String get njSearch => 'Buscar nombres, ID y etiquetas';

  @override
  String get njAll => 'Todos';

  @override
  String njCount(int shown, int total) {
    return 'Mostrando $shown de $total';
  }

  @override
  String get njNoMatch => 'Ningún nodo coincide.';

  @override
  String get njLearning => 'Aún aprendiendo';

  @override
  String njLastHeard(String time) {
    return 'Oído por última vez $time';
  }

  @override
  String njFirstHeard(String time) {
    return 'Oído por primera vez $time';
  }

  @override
  String njStats(int heard, int days) {
    return 'Oído $heard veces en $days días';
  }

  @override
  String get njSteadyRelay => 'Repetidor siempre activo';

  @override
  String get njRoamer => 'Itinerante';

  @override
  String get njRegular => 'Visitante habitual';

  @override
  String get njRarelyHeard => 'Rara vez oído';

  @override
  String get njNewcomer => 'Recién llegado';

  @override
  String get njGoneQuiet => 'En silencio';

  @override
  String get njInternetLinked => 'Vía internet';

  @override
  String get njConfLow => 'Confianza baja';

  @override
  String get njConfMedium => 'Confianza media';

  @override
  String get njConfHigh => 'Confianza alta';

  @override
  String njEvHoursOnAir(int a, int b) {
    return 'En el aire $a de las últimas $b horas';
  }

  @override
  String njEvPlacesSpread(int count, String distance) {
    return 'Informó $count lugares separados hasta $distance';
  }

  @override
  String njEvStaysPut(String distance) {
    return 'Las posiciones informadas quedan dentro de $distance';
  }

  @override
  String njEvExternalPower(int count) {
    return '$count actualizaciones indicaron alimentación externa';
  }

  @override
  String njEvDaysHeard(int count) {
    return 'Oído en $count días distintos';
  }

  @override
  String njEvFewHours(int hours, int days) {
    return 'Oído solo en $hours horas durante $days días';
  }

  @override
  String njEvFirstHeard(int hours) {
    return 'Oído por primera vez hace $hours horas';
  }

  @override
  String njEvSilentDays(int days) {
    return 'En silencio desde hace $days días';
  }

  @override
  String njEvViaInternet(int a, int b) {
    return '$a de $b actualizaciones llegaron por internet';
  }

  @override
  String get njWhy => 'Qué suele hacer';

  @override
  String get njNoLabels =>
      'Aún no se ha oído lo suficiente para describir este nodo.';

  @override
  String get njTags => 'Etiquetas';

  @override
  String get njAddTag => 'Añadir etiqueta';

  @override
  String njAddThisTag(String tag) {
    return 'Añadir etiqueta $tag';
  }

  @override
  String njRemoveTag(String tag) {
    return 'Quitar etiqueta $tag';
  }

  @override
  String get njNotes => 'Notas';

  @override
  String get njNoteHint => 'Lo que valga la pena recordar de este nodo';

  @override
  String get njSaveNote => 'Guardar nota';

  @override
  String get njSaved => 'Guardado';

  @override
  String get njSaveFailed =>
      'No se pudo guardar. El cambio se conserva hasta cerrar la app.';

  @override
  String get drTitle => 'Repetición del día';

  @override
  String get drToolSub => 'Reproduce por dónde fue tu equipo un día concreto';

  @override
  String get drSubtitle =>
      'Contactos del viaje y esta radio, guardados en este teléfono 14 días.';

  @override
  String get drEmptyTitle => 'Aún no hay días grabados';

  @override
  String get drEmptyDetail =>
      'Añade personas como contactos del viaje. Desde entonces sus posiciones se guardan por día.';

  @override
  String get drDay => 'Día';

  @override
  String get drNoPositions => 'No hay posiciones en este día.';

  @override
  String get drPlay => 'Reproducir';

  @override
  String get drPause => 'Pausa';

  @override
  String drAt(String time) {
    return 'A las $time';
  }

  @override
  String get drSpeed => 'Velocidad';

  @override
  String drSpeedTimes(int times) {
    return '$times×';
  }

  @override
  String get drWho => 'Equipo a esta hora';

  @override
  String drNotYet(String time) {
    return 'Primera posición a las $time';
  }

  @override
  String drMoving(String time) {
    return 'En movimiento, último informe $time';
  }

  @override
  String drStill(String time) {
    return 'Último informe $time';
  }

  @override
  String drCovered(String distance) {
    return 'Recorrido hasta ahora: $distance';
  }

  @override
  String drMapSummary(int count, String time) {
    return 'Mapa de $count miembros del equipo a las $time. Sus posiciones están abajo.';
  }

  @override
  String get clTitle => 'Listas de control';

  @override
  String get clToolSub =>
      'Listas reutilizables que funcionan sin conexión, con registros guardados';

  @override
  String get auTitle => 'Automatizaciones';

  @override
  String get auToolSub =>
      'Reglas que envían, avisan o cambian de canal cuando pasa algo';

  @override
  String get auSubtitle =>
      'Las reglas se ejecutan en este teléfono mientras hay una radio conectada. Los mensajes que envían empiezan por [auto] para que otras automatizaciones los ignoren. Cada regla respeta su espera y, entre todas, se ejecutan como mucho 30 veces por hora.';

  @override
  String get auNotReady =>
      'Las reglas solo se ejecutan con una radio conectada y lista.';

  @override
  String get auStorageProblem =>
      'No se pudieron leer o guardar las automatizaciones.';

  @override
  String get auWebhooks => 'Permitir solicitudes web';

  @override
  String get auWebhooksSub =>
      'Necesita internet. Las acciones de webhook envían lo ocurrido a la dirección que indiques. Desactivado hasta que lo actives.';

  @override
  String get auRules => 'Reglas';

  @override
  String get auEmpty => 'Aún no hay automatizaciones.';

  @override
  String get auNew => 'Nueva automatización';

  @override
  String get auEdit => 'Editar automatización';

  @override
  String auToggle(String name) {
    return '$name activada';
  }

  @override
  String auWhenAny(String list) {
    return 'Cuando ocurra alguno: $list';
  }

  @override
  String auWhenAll(String list) {
    return 'Cuando se cumplan todos: $list';
  }

  @override
  String auThen(String list) {
    return 'Entonces: $list';
  }

  @override
  String get auNeedsInternet => 'Necesita internet';

  @override
  String get auWebOffNote =>
      'Necesita internet. Las solicitudes web están desactivadas, así que no se ejecutará hasta que las permitas.';

  @override
  String get auActivity => 'Actividad reciente';

  @override
  String get auNoActivity => 'Aún no se ha ejecutado nada.';

  @override
  String auRunOk(String rule, String action) {
    return '$rule: $action';
  }

  @override
  String auRunFailed(String rule, String action, String problem) {
    return '$rule: $action (no se ejecutó: $problem)';
  }

  @override
  String get auProblemNotConnected => 'radio no conectada';

  @override
  String get auProblemWebOff => 'solicitudes web desactivadas';

  @override
  String auProblemHttp(int status) {
    return 'el servidor respondió $status';
  }

  @override
  String get auProblemFailed => 'falló';

  @override
  String get auName => 'Nombre';

  @override
  String get auNeedAll =>
      'Ponle un nombre, al menos un disparador y al menos una acción.';

  @override
  String get auMatch => 'Ejecutar cuando';

  @override
  String get auMatchAny => 'Cualquiera (O)';

  @override
  String get auMatchAll => 'Todos (Y)';

  @override
  String get auTriggers => 'Disparadores';

  @override
  String get auActions => 'Acciones';

  @override
  String get auAddTrigger => 'Añadir disparador';

  @override
  String get auAddAction => 'Añadir acción';

  @override
  String get auRemove => 'Quitar';

  @override
  String get auCooldown => 'Esperar al menos esto entre ejecuciones';

  @override
  String auMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String get auSave => 'Guardar';

  @override
  String get auDelete => 'Eliminar automatización';

  @override
  String get auCancel => 'Cancelar';

  @override
  String get auAdd => 'Añadir';

  @override
  String get auKindBattery => 'Batería baja';

  @override
  String get auKindTime => 'Hora del día';

  @override
  String get auKindZone => 'Zona de geovalla';

  @override
  String get auKindMessage => 'Mensaje recibido';

  @override
  String get auKindPresence => 'Nodo en línea o desconectado';

  @override
  String get auKindSend => 'Enviar mensaje';

  @override
  String get auKindAlert => 'Mostrar aviso';

  @override
  String get auKindChannel => 'Cambiar canal (añadir desde enlace)';

  @override
  String get auKindSound => 'Reproducir sonido de aviso';

  @override
  String get auKindWebhook => 'Webhook (necesita internet)';

  @override
  String auTrigBattery(String node, int percent) {
    return 'Batería de $node por debajo del $percent %';
  }

  @override
  String auTrigTime(String time) {
    return 'Cada día a las $time';
  }

  @override
  String auTrigTimeDays(String time, String days) {
    return 'A las $time los $days';
  }

  @override
  String auTrigZoneEnter(String who, String zone) {
    return '$who entra en $zone';
  }

  @override
  String auTrigZoneLeave(String who, String zone) {
    return '$who sale de $zone';
  }

  @override
  String get auZoneMissing => 'una zona eliminada';

  @override
  String get auAnyNode => 'Cualquier nodo';

  @override
  String get auTrigMessageAny => 'Cualquier mensaje recibido';

  @override
  String auTrigMessageHas(String text) {
    return 'Mensaje que contiene «$text»';
  }

  @override
  String auTrigOnline(String node, int minutes) {
    return '$node vuelve tras $minutes min en silencio';
  }

  @override
  String auTrigOffline(String node, int minutes) {
    return '$node en silencio $minutes min';
  }

  @override
  String auActSend(String target, String text) {
    return 'Enviar a $target: $text';
  }

  @override
  String auActAlert(String text) {
    return 'Aviso: $text';
  }

  @override
  String auActWebhook(String host) {
    return 'Solicitud web a $host';
  }

  @override
  String get auNode => 'Nodo';

  @override
  String get auBelow => 'Por debajo de';

  @override
  String get auTime => 'Hora';

  @override
  String get auDays => 'Días (ninguno significa todos los días)';

  @override
  String get auZone => 'Zona';

  @override
  String get auNoZones =>
      'Aún no hay zonas. Primero añade una geovalla en el mapa.';

  @override
  String get auEnters => 'Entra';

  @override
  String get auLeaves => 'Sale';

  @override
  String get auContains => 'Que contenga (opcional)';

  @override
  String get auDirect => 'Solo mensajes directos';

  @override
  String get auChannel => 'Canal';

  @override
  String auChannelN(int index) {
    return 'Canal $index';
  }

  @override
  String get auAnywhere => 'Cualquier canal';

  @override
  String get auGoesQuiet => 'Se queda en silencio';

  @override
  String get auComesBack => 'Vuelve';

  @override
  String get auAfter => 'Tras';

  @override
  String get auEveryone => 'Todos en un canal';

  @override
  String get auOneNode => 'Un nodo';

  @override
  String get auMessage => 'Mensaje';

  @override
  String get auAlertText => 'Texto del aviso';

  @override
  String auPlaceholders(String list) {
    return 'Puedes usar $list.';
  }

  @override
  String get auLink => 'Enlace para compartir canal';

  @override
  String get auLinkHint =>
      'Añade los canales del enlace a la radio y conserva los que ya tiene.';

  @override
  String get auBadLink => 'Eso no es un enlace para compartir canal.';

  @override
  String get auUrl => 'Dirección web (https://…)';

  @override
  String get auBadUrl => 'Escribe una dirección http o https completa.';

  @override
  String get clSubtitle =>
      'Todo queda en este teléfono. Cada recorrido terminado se guarda con sus horas y se puede exportar.';

  @override
  String get clStorageProblem =>
      'No se pudieron leer las listas guardadas. Los cambios se conservan hasta cerrar la app y no se sobrescribe nada.';

  @override
  String get clInProgress => 'En curso';

  @override
  String get clChecklists => 'Listas';

  @override
  String get clCompleted => 'Completadas';

  @override
  String get clEmptyTitle => 'Aún no hay listas';

  @override
  String get clEmptyDetail => 'Crea la tuya o empieza con dos habituales.';

  @override
  String get clAddStarters => 'Añadir listas de inicio';

  @override
  String get clStarterRadio => 'Comprobación de radio';

  @override
  String get clStarterRadio0 => 'Batería por encima de la mitad';

  @override
  String get clStarterRadio1 => 'Canal y región coinciden con el equipo';

  @override
  String get clStarterRadio2 =>
      'Compartir posición configurado según lo acordado';

  @override
  String get clStarterRadio3 => 'Mensaje de prueba entregado';

  @override
  String get clStarterRadio4 => 'Energía de repuesto guardada';

  @override
  String get clNew => 'Nueva lista';

  @override
  String get clEdit => 'Editar lista';

  @override
  String clEditNamed(String name) {
    return 'Editar $name';
  }

  @override
  String clStartNamed(String name) {
    return 'Empezar $name';
  }

  @override
  String clSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String clProgress(int done, int total) {
    return '$done de $total hechos';
  }

  @override
  String get clName => 'Nombre';

  @override
  String get clStepsLabel => 'Pasos';

  @override
  String clStepN(int n) {
    return 'Paso $n';
  }

  @override
  String clMoveUp(int n) {
    return 'Subir paso $n';
  }

  @override
  String clMoveDown(int n) {
    return 'Bajar paso $n';
  }

  @override
  String clRemoveStep(int n) {
    return 'Quitar paso $n';
  }

  @override
  String get clAddStep => 'Añadir paso';

  @override
  String get clNeedTitleAndStep =>
      'Pon un nombre a la lista y al menos un paso.';

  @override
  String get clSave => 'Guardar lista';

  @override
  String get clDelete => 'Eliminar';

  @override
  String get clCancel => 'Cancelar';

  @override
  String get clDeleteTitle => '¿Eliminar esta lista?';

  @override
  String get clDeleteBody =>
      'Los registros de recorridos anteriores se conservan.';

  @override
  String clStarted(String time) {
    return 'Empezada $time';
  }

  @override
  String clFinishedAt(String time) {
    return 'Terminada $time';
  }

  @override
  String clTickedAt(String time) {
    return 'Hecho $time';
  }

  @override
  String get clNote => 'Nota';

  @override
  String get clNoNote => 'Sin nota.';

  @override
  String get clNoteHint => 'Lo que convenga recordar de este recorrido';

  @override
  String get clFinish => 'Terminar y guardar registro';

  @override
  String get clFinishEarlyTitle => '¿Terminar con pasos pendientes?';

  @override
  String clFinishEarlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos sin hacer. Se guardarán como no hechos.',
      one: '1 paso sin hacer. Se guardará como no hecho.',
    );
    return '$_temp0';
  }

  @override
  String get clKeepGoing => 'Seguir';

  @override
  String get clExport => 'Exportar registro';

  @override
  String get clExportCsv => 'Hoja de cálculo (CSV)';

  @override
  String get clExportJson => 'Archivo de datos (JSON)';

  @override
  String get clExportFailed => 'No se pudo abrir el menú de compartir.';

  @override
  String nodesLookalike(String name) {
    return 'Nombre parecido a $name';
  }

  @override
  String chatsLookalikeBody(String name, String trusted) {
    return '$name es una radio distinta de $trusted, pero su nombre es casi igual. Cualquiera puede elegir cualquier nombre, así que consulta con el dueño de $trusted antes de confiar.';
  }

  @override
  String get tsShare => 'Compartir plan de salida';

  @override
  String get tsReturnPrompt => '¿Cuándo esperas volver? (opcional)';

  @override
  String get tsMyRadioUnknown => 'Mi radio: no conectada al crear esto';

  @override
  String get tsNotStarted => 'Salida aún no iniciada';

  @override
  String get tsContacts =>
      'Personas conmigo (contactos de salida) y sus radios:';

  @override
  String get tsNoContacts => 'ninguno';

  @override
  String get tsIfNoContact =>
      'Si no sabes de mí a la hora prevista de regreso, intenta contactarme a mí y a las personas de arriba. Si no lo logras, llama al número de emergencias local y entrégales este plan.';

  @override
  String get tsFooter =>
      'Hecho con NOTORYX Connect. Las radios sin red pueden estar fuera de alcance durante horas; el silencio por sí solo no significa que algo vaya mal.';

  @override
  String tsTitle(String name) {
    return 'Plan de salida: $name';
  }

  @override
  String tsMyRadio(String name, String id) {
    return 'Mi radio: $name ($id)';
  }

  @override
  String tsStarted(String time) {
    return 'Salida iniciada: $time';
  }

  @override
  String tsReturnBy(String when) {
    return 'Regreso previsto: $when';
  }

  @override
  String tsLastCheckIn(String label, String time) {
    return 'Último aviso: $label a las $time';
  }

  @override
  String tsLastPosition(String coords) {
    return 'Última posición conocida: $coords';
  }

  @override
  String tsOverdueRule(int minutes) {
    return 'Mi app avisa al grupo si alguien está en silencio $minutes minutos.';
  }

  @override
  String get ldTitle => 'Descubrimiento de malla local';

  @override
  String get ldPlanOnly =>
      'Solo planificación: el escaneo no está activado. No se cambia ningún ajuste de radio ni se transmite ningún paquete.';

  @override
  String get ldPresets => 'Preajustes LoRa';

  @override
  String ldListenPer(int minutes) {
    return 'Escucha por preajuste: $minutes minutos';
  }

  @override
  String get ldSelectPreset => 'Elige al menos un preajuste.';

  @override
  String ldEstimate(int minutes) {
    return 'Tiempo de escucha estimado: $minutes minutos';
  }

  @override
  String get ldStartScan => 'Iniciar escaneo (aún no disponible)';

  @override
  String get ldAlreadyHeard => 'Ya oídos por la radio conectada';

  @override
  String ldObserved(int count) {
    return '$count nodos observados: solo datos de radio existentes, no se ha iniciado ningún escaneo.';
  }

  @override
  String ldLastHeard(String date, String time) {
    return 'Oído por última vez: $date $time';
  }

  @override
  String get lpHeightRange =>
      'Las alturas de antena deben estar entre 0 y 300 m.';

  @override
  String lpTerrainFailed(String error) {
    return 'No se pudieron obtener las alturas del terreno. Revisa tu conexión a internet. ($error)';
  }

  @override
  String get lpTitle => 'Planificador de enlace';

  @override
  String get lpIntro =>
      'Comprueba si dos nodos pueden alcanzarse a pesar del relieve entre ellos.';

  @override
  String get lpNeedPositions =>
      'Al menos dos nodos necesitan una posición conocida. Las posiciones llegan de la malla cuando hay una radio conectada.';

  @override
  String get lpLink => 'Enlace';

  @override
  String get lpFrom => 'Desde';

  @override
  String get lpTo => 'Hasta';

  @override
  String get lpFromAntenna => 'Antena de origen (m sobre el suelo)';

  @override
  String get lpToAntenna => 'Antena de destino (m sobre el suelo)';

  @override
  String get lpBand => 'Banda de frecuencia';

  @override
  String get lpChecking => 'Comprobando el terreno…';

  @override
  String get lpCheck => 'Comprobar línea de visión';

  @override
  String get lpPrivacy =>
      'Las alturas vienen del servicio de elevación de Open-Meteo, que recibe los puntos de esta línea. Necesita internet.';

  @override
  String get lpResult => 'Resultado';

  @override
  String get lpClearTitle => 'Línea de visión despejada';

  @override
  String get lpMarginalTitle => 'Línea de visión, pero cerca del suelo';

  @override
  String get lpBlockedTitle => 'Bloqueado por el terreno';

  @override
  String get lpClearBody =>
      'El trayecto pasa holgadamente sobre el terreno. El enlace debería funcionar si ambas radios están al alcance.';

  @override
  String get lpMarginalBody =>
      'El suelo se acerca al trayecto y debilita la señal. Subir una antena unos metros puede ayudar.';

  @override
  String lpBlockedBody(String distance) {
    return 'El terreno estorba a unos $distance del inicio. Un relé en un punto alto o antenas más altas pueden evitarlo.';
  }

  @override
  String get lpDistance => 'Distancia';

  @override
  String get lpPathLoss => 'Pérdida de trayecto';

  @override
  String get lpBlockedBy => 'Bloqueado por';

  @override
  String get lpLowestClearance => 'Margen mínimo';

  @override
  String get lpProfile => 'Perfil de altura';

  @override
  String lpProfileLabel(int low, int high) {
    return 'Perfil de altura. Suelo de $low a $high metros.';
  }

  @override
  String get lpProfileLegend =>
      'Sombreado: el suelo, incluida la curvatura de la Tierra. Línea: el trayecto directo entre antenas. Discontinua: borde inferior de la zona de Fresnel; conviene que casi todo el espacio sobre ella esté despejado.';

  @override
  String get lpEstimateNote =>
      'Es una estimación con datos de terreno de 90 m. No incluye árboles ni edificios.';

  @override
  String get mhGood => 'Bien';

  @override
  String get mhBusy => 'Ocupado';

  @override
  String get mhOverloaded => 'Saturado';

  @override
  String get mhNotReported => 'Sin datos';

  @override
  String get mhTitle => 'Estado de la malla';

  @override
  String get mhConnect =>
      'Conecta una radio para ver datos en vivo. Las cifras de abajo pueden estar desactualizadas.';

  @override
  String get mhNeedsRoom => 'La malla necesita espacio';

  @override
  String get mhPlentyRoom =>
      'El canal tiene mucho espacio. Los mensajes deberían llegar con normalidad.';

  @override
  String get mhAirtime => 'Tiempo de aire';

  @override
  String get mhChannelBusy => 'Canal ocupado';

  @override
  String get mhChannelBusyHelp =>
      'Cuánto tiempo transmite alguien, según lo que oye tu radio.';

  @override
  String get mhYourTx => 'Tu tiempo de transmisión';

  @override
  String get mhYourTxHelp =>
      'Parte de la última hora que tu radio pasó transmitiendo. Muchas regiones permiten alrededor del 10 %.';

  @override
  String get mhTraffic => 'Tráfico';

  @override
  String get mhMsgsHour => 'Mensajes, última hora';

  @override
  String get mhSentReached => 'Tus mensajes que llegaron a la malla (24 h)';

  @override
  String get mhMessageHops => 'Qué tan lejos viajan los mensajes (24 h)';

  @override
  String get mhMessageHopsHelp =>
      'Mensajes recibidos, según cuántos repetidores pasaron.';

  @override
  String get mhViaInternet => 'Internet';

  @override
  String mhOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String mhBarNodes(String label, int count, int total) {
    return '$label: $count de $total nodos';
  }

  @override
  String mhBarMessages(String label, int count, int total) {
    return '$label: $count de $total mensajes';
  }

  @override
  String get mhMsgsDay => 'Mensajes, último día';

  @override
  String get mhNodes => 'Nodos';

  @override
  String get mhHeard2h => 'Oídos en las últimas 2 h';

  @override
  String get mhQuiet => 'Callados más tiempo';

  @override
  String get mhHopDistance => 'Distancia en saltos';

  @override
  String get mhHopUnknown => 'Desconocido';

  @override
  String get mhHopDirect => 'Directo';

  @override
  String mhHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos',
      one: '1 salto',
    );
    return '$_temp0';
  }

  @override
  String get mhLastSignal => 'Señal del último paquete';

  @override
  String get mhBusiest => 'Transmisores más activos';

  @override
  String get mhYourRadio => 'Tu radio';

  @override
  String get mhFootnote =>
      'Las cifras vienen de la telemetría que los nodos envían de vez en cuando, así que pueden ir unos minutos atrasadas.';

  @override
  String mhMarks(String busy, String limit) {
    return 'Marcas en $busy % ocupado y $limit % de límite';
  }

  @override
  String get mtTitle => 'Herramientas de malla';

  @override
  String get mtLocalDiscovery => 'Descubrimiento de malla local';

  @override
  String get mtRangeTest => 'Prueba de alcance';

  @override
  String get mtStoreForward => 'Almacenar y reenviar';

  @override
  String get mtRangeHelp =>
      'Configura una radio como emisora de la prueba de alcance (Ajustes → Cambiar ajustes de radio → Rangetest: activado, intervalo de envío). Aléjate con esta radio; cada paquete recibido aparece aquí con señal y distancia. Los saltos en el número de secuencia son paquetes perdidos.';

  @override
  String mtPacketsHeard(int count) {
    return '$count paquetes recibidos';
  }

  @override
  String get mtClear => 'Borrar';

  @override
  String mtLastMinutes(int n) {
    return 'Últimos $n minutos';
  }

  @override
  String mtLastHours(int n) {
    return 'Últimas $n horas';
  }

  @override
  String get mtStoreForwardHelp =>
      'Un enrutador de almacenar y reenviar guarda los mensajes recientes y puede reenviar los que te perdiste fuera de alcance. Aparecen en Chats.';

  @override
  String get mtCatchUp => 'Ponerse al día automáticamente';

  @override
  String get mtCatchUpHelp =>
      'Tras 15 minutos o más sin conexión, pedir una vez por conexión a un enrutador lo que te perdiste';

  @override
  String get mtReplayFrom => 'Reenviar mensajes desde';

  @override
  String get mtNoRouters =>
      'Aún no se oye ningún enrutador de almacenar y reenviar. Se anuncian cada pocos minutos si tienen el latido activado.';

  @override
  String mtHeardAt(String time) {
    return 'Oído a las $time';
  }

  @override
  String get mtHistoryRequested => 'Historial solicitado.';

  @override
  String mtRequestFailed(String error) {
    return 'La solicitud falló: $error';
  }

  @override
  String get mtReplay => 'Reenviar';

  @override
  String get smsTitle => 'Relé de SMS';

  @override
  String get smsAllowFirst =>
      'Permite los SMS cuando se pida y vuelve a activar el relé.';

  @override
  String get smsUnsupported => 'Este teléfono no puede enviar SMS.';

  @override
  String get smsBadContact =>
      'Usa un nombre corto (letras, números, - o _) y un número de teléfono.';

  @override
  String get smsHelp =>
      'Permite que los nodos que elijas envíen un SMS a través de este teléfono. Envían un mensaje directo como \"SMS base: on our way\". Se aplican las tarifas normales de SMS de tu operador. No es un servicio de emergencia, y solo se confirma la entrega a la red telefónica.';

  @override
  String get smsEnable => 'Reenviar mensajes por SMS';

  @override
  String get smsContacts => 'Contactos';

  @override
  String smsRemove(String name) {
    return 'Quitar $name';
  }

  @override
  String get smsAlias => 'Nombre corto, p. ej. base';

  @override
  String get smsNumber => 'Número de teléfono';

  @override
  String get smsAdd => 'Añadir contacto';

  @override
  String get smsAllowedNodes => 'Nodos con permiso para enviar';

  @override
  String get smsNoNodes => 'Aún no se ha oído ningún nodo.';

  @override
  String get trcTitle => 'Traza de ruta';

  @override
  String get trcThisRadio => 'Esta radio';

  @override
  String get trcDestination => 'Nodo de destino';

  @override
  String get trcRunning => 'Trazando… hasta 60 s';

  @override
  String get trcHistTitle => 'Trazas anteriores';

  @override
  String get trcHistClear => 'Borrar';

  @override
  String get trcHistNoAnswer => 'Sin respuesta';

  @override
  String get trcHistChanged => 'ruta cambiada';

  @override
  String trcHistAnswered(int answered, int total) {
    return 'Respondió $answered de $total veces.';
  }

  @override
  String trcHistSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get trcRun => 'Trazar ruta';

  @override
  String get trcFindingBreak => 'Buscando dónde se corta la ruta…';

  @override
  String trcPathStops(int hops, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Los últimos $hops de $total saltos no respondieron.',
      one: 'El último salto de $total no respondió.',
    );
    return 'El nodo no respondió, así que se trazó su última ruta repetidor por repetidor. $_temp0 Arriba está la parte que aún funciona.';
  }

  @override
  String get trcHelp =>
      'El firmware limita la frecuencia de las trazas. Cada una usa tiempo de aire en cada relé, así que evita repetirlas seguido.';

  @override
  String get trcConnectFirst => 'Conecta una radio y espera a READY.';

  @override
  String get trcNoNodes => 'Aún no se ha oído ningún otro nodo.';

  @override
  String get trcDirect => 'Directo, sin relés';

  @override
  String trcRelays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relés',
      one: '1 relé',
    );
    return '$_temp0';
  }

  @override
  String get trcRouteThere => 'Ida';

  @override
  String get trcRouteBack => 'Vuelta';

  @override
  String get trcNoRouteBack => 'Este firmware no lo informa';

  @override
  String get trcNoMap => 'No hay posiciones suficientes para el mapa';

  @override
  String get trcNoMapHelp =>
      'Al menos dos nodos de la ruta necesitan una posición conocida.';

  @override
  String get trcSnrUnknown => 'SNR desconocido';

  @override
  String trcStep(String from, String to, String signal) {
    return 'de $from a $to, señal $signal';
  }

  @override
  String get omTitle => 'Mapa sin conexión';

  @override
  String get omHelp =>
      'Importa un archivo de mapa MBTiles ráster (por ejemplo, exportado de una app de mapas que tengas derecho a usar). Se dibuja sobre el mapa en línea y funciona sin internet. Los archivos vectoriales (pbf) no son compatibles.';

  @override
  String get omNone => 'No hay mapa sin conexión importado.';

  @override
  String get omRemove => 'Quitar mapa sin conexión';

  @override
  String get omImport => 'Importar archivo MBTiles';

  @override
  String get omReplace => 'Sustituir por otro archivo';

  @override
  String omZooms(int min, int max) {
    return 'Zoom $min a $max';
  }

  @override
  String omAdded(String name, int min, int max) {
    return 'Mapa sin conexión listo: $name, zoom $min a $max';
  }

  @override
  String omUnreadable(String reason) {
    return 'No se pudo usar ese archivo: $reason';
  }

  @override
  String get deliveryHeld => 'Retenido: revísalo antes de enviar';

  @override
  String get chatsHeldExplain =>
      'No se envió automáticamente. Tiene más de un día, o el envío se interrumpió y puede que ya haya salido.';

  @override
  String get chatsSendHeld => 'Enviar ahora';

  @override
  String get chatsDeleteQueued => 'Eliminar sin enviar';

  @override
  String get chatsReplayed => 'del historial';

  @override
  String get chatsReplayedFull =>
      'Reenviado desde el historial de un router de almacenamiento y reenvío: se envió antes, no ahora.';

  @override
  String chatsReplayedAt(String time) {
    return 'Recibido a las $time.';
  }

  @override
  String get deliveryProven => 'Entregado • recibo verificado';

  @override
  String get deliveryUnproven => 'Entregado • recibo sin verificar';

  @override
  String get deliveryNoKey =>
      'Entregado • no se pudo comprobar el recibo (sin clave)';

  @override
  String get deliveryForged => 'un recibo no pasó la comprobación y se ignoró';

  @override
  String get chatsSigned => 'Tu radio comprobó la firma del remitente';

  @override
  String get chatsPkiEncrypted => 'Cifrado solo para ti';

  @override
  String get gateExcluded => 'No incluido en el firmware de esta radio';

  @override
  String get gateNoHardware => 'Esta radio no tiene el hardware para esto';

  @override
  String formNewerValue(String value) {
    return 'Definido por un firmware más nuevo (valor $value). Se deja sin cambios.';
  }

  @override
  String omArea(String area) {
    return 'Cubre $area (contorno discontinuo en el mapa). Fuera de él no hay teselas sin conexión.';
  }

  @override
  String omDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count teselas de este archivo están dañadas y se verán en blanco.',
      one: '1 tesela de este archivo está dañada y se verá en blanco.',
    );
    return '$_temp0';
  }

  @override
  String get ikTitle => 'Clave de identidad (copia aparte)';

  @override
  String get ikIntro =>
      'La clave privada hace que esta radio sea el mismo nodo para todos. Haz una copia para llevar tu identidad a una radio de reemplazo. Mantenla en secreto y nunca la pongas en dos radios activas a la vez. Usa la contraseña de arriba.';

  @override
  String get ikBackup => 'Copiar la clave de identidad';

  @override
  String get ikRestore => 'Poner la clave de identidad en esta radio';

  @override
  String get ikText => 'Clave de identidad cifrada';

  @override
  String get ikNeedsLock =>
      'Primero configura un bloqueo de pantalla. La clave solo se muestra o reemplaza cuando el teléfono confirma que eres tú.';

  @override
  String get ikAuthReason =>
      'Confirma que eres tú para usar la clave de identidad de la radio';

  @override
  String get ikAuthFailed => 'No confirmado. No se leyó ni cambió nada.';

  @override
  String ikReady(String fingerprint) {
    return 'Clave de identidad copiada (huella $fingerprint). Copia el texto y guárdalo en un lugar seguro.';
  }

  @override
  String ikRestored(String fingerprint) {
    return 'Clave de identidad puesta en esta radio y confirmada al leerla (huella $fingerprint). Puede que los contactos necesiten un nuevo anuncio antes de que funcionen los mensajes directos.';
  }

  @override
  String get ikConfirmQ => '¿Reemplazar la identidad de esta radio?';

  @override
  String ikConfirmBody(String fingerprint, String from, String to) {
    return 'La clave $fingerprint, copiada de $from, reemplazará la clave de $to. La clave anterior se pierde si no hiciste copia.';
  }

  @override
  String ikDuplicate(String nodes) {
    return 'Aviso: $nodes en la malla ya usa esta clave. Apaga esa radio definitivamente primero, o dos radios compartirán una identidad.';
  }

  @override
  String get ikNoKey =>
      'Esta radio no tiene un par de claves que copiar. Su firmware puede ser demasiado antiguo o tener las claves públicas desactivadas.';

  @override
  String get ikMismatch =>
      'Las claves privada y pública no se corresponden, así que no se cambió nada. La copia puede estar dañada.';

  @override
  String get ikNotApplied =>
      'La radio no informó la clave restaurada después. Revisa su configuración de seguridad antes de confiar en ella.';

  @override
  String get ikBadFormat => 'Eso no es una copia de la clave de identidad.';

  @override
  String get mlTitle => 'Mapa como lista';

  @override
  String get mlIntro =>
      'Todo lo del mapa en palabras, lo más cercano primero. Las direcciones son desde la última posición de tu radio.';

  @override
  String get mlNodes => 'Nodos';

  @override
  String get mlWaypoints => 'Puntos de ruta';

  @override
  String get mlWeakAreas => 'Zonas de cobertura débil';

  @override
  String get mlWeakArea => 'Zona de señal débil';

  @override
  String get mlNone => 'Ninguno';

  @override
  String get mlTeam => 'Contactos del viaje';

  @override
  String get mlSearch => 'Buscar nodos y puntos de referencia';

  @override
  String mlNoMatch(String query) {
    return 'Nada coincide con «$query»';
  }

  @override
  String mlLastReading(String ago) {
    return 'última lectura $ago';
  }

  @override
  String get mlNoOwnPosition =>
      'Distancia desconocida: tu radio no tiene posición';

  @override
  String mlDistanceDir(String distance, String dir) {
    String _temp0 = intl.Intl.selectLogic(dir, {
      'n': 'norte',
      'ne': 'noreste',
      'e': 'este',
      'se': 'sureste',
      's': 'sur',
      'sw': 'suroeste',
      'w': 'oeste',
      'nw': 'noroeste',
      'other': '',
    });
    return '$distance al $_temp0';
  }

  @override
  String mlHeard(String ago) {
    return 'escuchado $ago';
  }

  @override
  String mlPositionAge(String ago) {
    return 'posición de $ago';
  }

  @override
  String mlReadings(int count, String snr) {
    return '$count lecturas, SNR medio $snr dB';
  }

  @override
  String get chatsManageChannels => 'Gestionar canales';

  @override
  String get chatsNewChat => 'Nuevo chat';

  @override
  String get chatsPinnedSection => 'Fijados';

  @override
  String get chatsChannelsSection => 'Canales';

  @override
  String get chatsDirectSection => 'Mensajes directos';

  @override
  String get chatsNoMessagesYet => 'Aún no hay mensajes';

  @override
  String chatsYouPrefix(String text) {
    return 'Tú: $text';
  }

  @override
  String chatsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin leer',
      one: '1 sin leer',
    );
    return '$_temp0';
  }

  @override
  String get chatsDirectSub => 'Mensaje directo';

  @override
  String get chatsPrimaryChannel => 'Canal principal';

  @override
  String get chatsNoChannels =>
      'Aún no hay canales. Conecta una radio o añade uno.';

  @override
  String get chatsNoDirect => 'Aún no hay mensajes directos';

  @override
  String get chatsNoDirectHint => 'Empieza uno con un nodo que oigas.';

  @override
  String get chatsSwitch => 'Cambiar de chat';

  @override
  String get chatsShareChannel => 'Compartir canal';

  @override
  String get chatsEditChannel => 'Editar canal';

  @override
  String get chatsNodeInfo => 'Detalles del nodo';

  @override
  String chatsPinnedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes fijados',
      one: '1 mensaje fijado',
    );
    return '$_temp0';
  }

  @override
  String get chatsThreadEmpty => 'Aún no hay mensajes aquí';

  @override
  String get chatsNewBelow => 'Mensajes nuevos';

  @override
  String get chatsNeedRadioChannels =>
      'Conecta una radio para añadir o editar canales.';

  @override
  String get chatsScheduleTypeFirst =>
      'Escribe primero un mensaje y luego elige cuándo enviarlo.';

  @override
  String get chChannelsTitle => 'Canales';

  @override
  String get chNew => 'Nuevo canal';

  @override
  String get chJoin => 'Unirse con código QR o enlace';

  @override
  String get chShare => 'Compartir mis canales';

  @override
  String chFreeSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count espacios libres',
      one: '1 espacio libre',
    );
    return '$_temp0';
  }

  @override
  String get chAllUsed => 'Los 8 espacios de canal están en uso.';

  @override
  String get nodesShowAllBluetooth =>
      'Mostrar todos los dispositivos Bluetooth';

  @override
  String nodesHiddenDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count dispositivos cercanos no son radios Meshtastic, así que están ocultos.',
      one:
          '1 dispositivo cercano no es una radio Meshtastic, así que está oculto.',
    );
    return '$_temp0';
  }

  @override
  String get nodesShowAllOn =>
      'Se muestra todo lo cercano. Solo hace falta si tu radio no aparece de otro modo.';

  @override
  String get nodesFindAnother => 'Buscar otra radio';

  @override
  String get nodesYourRadioHeading => 'Tu radio';

  @override
  String get nodesManage => 'Gestionar';

  @override
  String get nodesSearch => 'Buscar nodos';

  @override
  String get nodesActiveNow => 'Activos ahora';

  @override
  String get nodesOlder => 'Más antiguos';

  @override
  String get nodesNeverHeard => 'Aún no se ha oído';

  @override
  String get nodesFavorite => 'Favorito';

  @override
  String nodesNoMatch(String query) {
    return 'Ningún nodo coincide con «$query»';
  }

  @override
  String get nodesNoMatchHint => 'Busca por nombre, nombre corto o ID de nodo.';

  @override
  String get nodesNoMeshYet => 'Aún no hay nodos de la malla';

  @override
  String get nodesNoMeshYetBody =>
      'Los nodos aparecen aquí a medida que tu radio los oye.';

  @override
  String get chUse => 'Usar este canal';

  @override
  String get chUseOn => 'Activado: tu radio envía y escucha en este canal.';

  @override
  String get chUseOff => 'Desactivado: este espacio está vacío.';

  @override
  String get chMainAlwaysOn => 'Tu canal principal. Siempre está activado.';

  @override
  String get chWhoCanRead => 'Quién puede leerlo';

  @override
  String get chPrivate => 'Privado';

  @override
  String get chPrivateSub =>
      'Su propia clave aleatoria. Solo pueden leerlo las personas con quienes compartas el canal.';

  @override
  String get chPublic => 'Público';

  @override
  String get chPublicSub =>
      'La clave por defecto. Cualquiera con la configuración por defecto de Meshtastic puede leerlo.';

  @override
  String get chNone => 'Sin cifrado';

  @override
  String get chNoneSub => 'Cualquiera al alcance puede leerlo.';

  @override
  String get chNewKey => 'Crear una clave nueva';

  @override
  String get chAdded => 'Canal añadido. Compártelo para que otros se unan.';

  @override
  String get chShareAction => 'Compartir';

  @override
  String get setNoRadio => 'Ninguna radio conectada';

  @override
  String setChannelsInUse(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canales: $names',
      one: '1 canal: $names',
      zero: 'Ningún canal en uso',
    );
    return '$_temp0';
  }

  @override
  String get rsMainSettings => 'Ajustes principales';

  @override
  String get rsMore => 'Más';

  @override
  String get rsModulesSubtitle =>
      'Funciones opcionales como MQTT, telemetría y almacenar y reenviar';

  @override
  String get rsAdvanced => 'Avanzado';

  @override
  String get rsAdvancedSub =>
      'Todas las secciones de ajustes y una comprobación de lo que admite esta radio';

  @override
  String rsNotInFirmware(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count no incluidos en el firmware de esta radio',
      one: '1 no incluido en el firmware de esta radio',
    );
    return '$_temp0';
  }

  @override
  String get noticeKeyTitle => 'Aviso sobre la clave de seguridad';

  @override
  String get noticeKeyBody =>
      'Tu radio informa de un problema con su propia clave de seguridad. Los mensajes directos podrían no ser privados, o otros nodos podrían necesitar tu nueva clave.';

  @override
  String get noticeIdentityTitle => 'Cambio de nombre sin firma rechazado';

  @override
  String get noticeIdentityBody =>
      'Un nodo intentó cambiar el nombre o el rol de un nodo conocido sin una firma válida. Tu radio conservó los datos anteriores.';

  @override
  String get noticeAirtimeTitle => 'Límite de tiempo en el aire alcanzado';

  @override
  String get noticeAirtimeBody =>
      'Tu radio detuvo un envío para respetar su límite de tiempo en el aire. Inténtalo más tarde.';

  @override
  String get noticeGeneralTitle => 'Mensaje de tu radio';

  @override
  String noticeRadioSays(String message) {
    return 'Radio: $message';
  }

  @override
  String get noticeDismiss => 'Cerrar';

  @override
  String get trafficTitle => 'Tráfico';

  @override
  String get trafficShow => 'Mostrar tráfico en vivo';

  @override
  String get trafficHide => 'Ocultar tráfico en vivo';

  @override
  String get trafficLocate => 'Ubicar';

  @override
  String get trafficLocateNone => 'Tu radio aún no tiene posición.';

  @override
  String get trafficFilter => 'Filtro';

  @override
  String get trafficFilterTitle => 'Tipos de paquete a mostrar';

  @override
  String get trafficSearch => 'Buscar';

  @override
  String get trafficFit => 'Ver todo';

  @override
  String get trafficOptions => 'Opciones';

  @override
  String get trafficOptionsTitle => 'Opciones de tráfico';

  @override
  String get trafficLabels => 'Etiquetas de saltos';

  @override
  String get trafficLabelsHelp =>
      'Nombra cada salto mientras la ruta está en pantalla.';

  @override
  String get trafficClear => 'Borrar la tarjeta de ruta';

  @override
  String get trafficPathHelp =>
      'Solo los traceroutes nombran cada repetidor. Los demás paquetes muestran el remitente, el número de saltos y el último repetidor si la radio lo indica.';

  @override
  String get trafficAdvert => 'Info de nodo';

  @override
  String get trafficDirect => 'Mensaje directo';

  @override
  String get trafficChannel => 'Mensaje de canal';

  @override
  String get trafficAck => 'Confirmación';

  @override
  String get trafficTrace => 'Traceroute';

  @override
  String get trafficOther => 'Otro';

  @override
  String get trafficListening => 'Escuchando paquetes…';

  @override
  String get trafficDirectHop => 'Directo';

  @override
  String get trafficHopsUnknown => 'Saltos desconocidos';

  @override
  String get trafficUnnamedRelay => 'un repetidor sin nombre';

  @override
  String trafficHeardFrom(String name) {
    return 'Oído desde $name';
  }

  @override
  String trafficHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos',
      one: '1 salto',
    );
    return '$_temp0';
  }

  @override
  String trafficNotOnMapCount(int count) {
    return '$count fuera del mapa';
  }

  @override
  String trafficAge(int seconds) {
    return '$seconds s';
  }

  @override
  String trafficNotOnMap(String names) {
    return 'Fuera del mapa: $names';
  }

  @override
  String trafficUnnamed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repetidores sin nombre',
      one: '1 repetidor sin nombre',
    );
    return '$_temp0';
  }

  @override
  String get setStaleAfter => 'Marcar nodos como inactivos tras';

  @override
  String get setStaleAfterHelp =>
      'Los nodos que no se oyen durante este tiempo aparecen como inactivos en Nodos y Mapa. Siguen en la lista.';

  @override
  String get staleOff => 'Desactivado';

  @override
  String get stale1h => '1 hora';

  @override
  String get stale6h => '6 horas';

  @override
  String get stale24h => '24 horas';

  @override
  String get stale3d => '3 días';

  @override
  String get stale7d => '7 días';

  @override
  String nodesStale(String age) {
    return 'inactivo · $age';
  }

  @override
  String get mapShowRangeRings => 'Mostrar anillos de distancia';

  @override
  String get mapHideRangeRings => 'Ocultar anillos de distancia';

  @override
  String get mapRangeRingsNoPosition =>
      'Los anillos de distancia necesitan la posición de tu radio, y aún no tiene ninguna.';

  @override
  String get nodesHeardUnknown => 'Última vez oído: desconocido';

  @override
  String mapStackMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count nodos más aquí',
      one: 'y 1 nodo más aquí',
    );
    return '$_temp0';
  }

  @override
  String mapStackTitle(int count) {
    return '$count nodos en este punto';
  }

  @override
  String get setImportNodes => 'Importar nodos de Meshtastic';

  @override
  String get setImportNodesSub =>
      'Añade nodos de un archivo de base de datos de nodos guardado en la app Meshtastic';

  @override
  String get ndbTitle => 'Importar nodos';

  @override
  String get ndbIntro =>
      'Añade los nodos de una base de datos de la app Meshtastic a los nodos que recuerda este teléfono: nombres, hardware, cuándo se oyeron por última vez, posiciones y favoritos.';

  @override
  String get ndbHowTo =>
      'En la app Meshtastic, exporta la base de datos de nodos. Guarda un archivo llamado Meshtastic_nodedb_….json, normalmente en Descargas.';

  @override
  String get ndbChoose => 'Elegir archivo';

  @override
  String get ndbFileSummary => 'En este archivo';

  @override
  String ndbFileFrom(String name) {
    return 'Guardado desde $name';
  }

  @override
  String ndbHeardByRadio(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodos oídos por radio',
      one: '$count nodo oído por radio',
    );
    return '$_temp0';
  }

  @override
  String ndbFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoritos',
      one: '$count favorito',
    );
    return '$_temp0';
  }

  @override
  String ndbInternet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodos oídos solo por internet (MQTT)',
      one: '$count nodo oído solo por internet (MQTT)',
    );
    return '$_temp0';
  }

  @override
  String get ndbIncludeInternet => 'Añadir también nodos de internet (MQTT)';

  @override
  String ndbIncludeInternetSub(int limit) {
    return 'Solo los $limit más recientes. Suelen estar lejos y fuera del alcance de tu radio.';
  }

  @override
  String ndbAddsTo(String radio) {
    return 'Los añade a los nodos recordados para $radio.';
  }

  @override
  String get ndbNothingSent =>
      'No se envía nada a la radio. Los nodos que ya conoces conservan su historial, y solo se añade una clave de seguridad a los nodos que aún no tienen ninguna recordada.';

  @override
  String ndbImport(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importar $count nodos',
      one: 'Importar $count nodo',
    );
    return '$_temp0';
  }

  @override
  String ndbDone(int added, int updated, int keys, String radio) {
    return 'Hecho para $radio: $added nuevos, $updated ya conocidos. $keys claves de seguridad añadidas.';
  }

  @override
  String get ndbEmpty => 'Este archivo no tiene nodos que añadir.';

  @override
  String get ndbNotNodeDb =>
      'Eso no es un archivo de base de datos de nodos de Meshtastic.';

  @override
  String get ndbNewerVersion =>
      'Este archivo es de una versión más nueva de la app Meshtastic. Actualiza NOTORYX Connect para leerlo.';

  @override
  String get ndbTooLarge =>
      'Ese archivo es demasiado grande para ser una base de datos de nodos.';

  @override
  String get ndbNotSaved =>
      'No se pudieron guardar los nodos en este teléfono. No se cambió nada.';

  @override
  String ndbFailed(String error) {
    return 'La importación falló: $error';
  }

  @override
  String get rsDiscardBody => 'Tus cambios no se han guardado en la radio.';

  @override
  String get rsKeepEditing => 'Seguir editando';

  @override
  String get searchTooltip => 'Buscar';

  @override
  String get searchHint => 'Buscar nodos, mensajes, lugares…';

  @override
  String get searchStart =>
      'Busca en todo lo que hay en este teléfono: nodos, mensajes, canales, lugares, ajustes y herramientas. No se envía nada.';

  @override
  String searchNone(String query) {
    return 'Nada coincide con «$query».';
  }

  @override
  String get searchClear => 'Borrar búsqueda';

  @override
  String get searchNodes => 'Nodos';

  @override
  String get searchMessages => 'Mensajes';

  @override
  String get searchChannels => 'Canales';

  @override
  String get searchPlaces => 'Lugares';

  @override
  String get searchFeatures => 'Ajustes y herramientas';

  @override
  String get searchRemembered => 'Recordado';

  @override
  String get sarneg_title => 'Palabra clave SARNEG';

  @override
  String get sarneg_toolSubtitle =>
      'Envía cuadrículas y frecuencias como letras en clave';

  @override
  String get sarneg_intro =>
      'Acordad una palabra de 10 letras sin letras repetidas. La primera letra vale 0, la siguiente 1, y así sucesivamente, de modo que los números de un mensaje salen como letras.';

  @override
  String get sarneg_notEncryption =>
      'SARNEG oculta los números (cuadrículas, frecuencias, horas) a un oyente casual. No es cifrado: quien escuche unos cuantos mensajes puede deducir la palabra. Usa canales privados para lo importante.';

  @override
  String get sarneg_noWord => 'Aún no hay palabra clave en este teléfono.';

  @override
  String get sarneg_typeWord => 'Escribir una palabra';

  @override
  String get sarneg_scanOrPaste => 'Escanear o pegar';

  @override
  String get sarneg_change => 'Cambiar';

  @override
  String get sarneg_share => 'Compartir';

  @override
  String get sarneg_forget => 'Olvidar';

  @override
  String get sarneg_forgetTitle => '¿Olvidar las palabras clave?';

  @override
  String get sarneg_forgetBody =>
      'Los mensajes ya recibidos se quedan como están, pero este teléfono ya no podrá descifrarlos.';

  @override
  String get sarneg_cancel => 'Cancelar';

  @override
  String get sarneg_save => 'Guardar';

  @override
  String get sarneg_done => 'Listo';

  @override
  String get sarneg_todayWord => 'Palabra de hoy';

  @override
  String get sarneg_todayWordDated => 'Palabra de hoy (con fecha)';

  @override
  String get sarneg_show => 'Mostrar la palabra';

  @override
  String get sarneg_hide => 'Ocultar la palabra';

  @override
  String get sarneg_datedTitle => 'Palabras para días concretos';

  @override
  String get sarneg_datedHint =>
      'En esos días la palabra con fecha sustituye a la principal. Los días pasados se eliminan.';

  @override
  String get sarneg_addDay => 'Añadir un día';

  @override
  String sarneg_removeDay(String day) {
    return 'Quitar $day';
  }

  @override
  String get sarneg_dayPickerHelp => 'Día para esta palabra';

  @override
  String sarneg_wordForDay(String day) {
    return 'Palabra para $day';
  }

  @override
  String sarneg_maxDated(int count) {
    return 'Como máximo $count palabras con fecha';
  }

  @override
  String get sarneg_setTitle => 'Fijar la palabra clave';

  @override
  String get sarneg_changeTitle => 'Cambiar la palabra clave';

  @override
  String get sarneg_problemLength => 'Usa exactamente 10 letras';

  @override
  String get sarneg_problemLetters => 'Usa solo las letras de la A a la Z';

  @override
  String get sarneg_problemRepeats => 'Ninguna letra puede repetirse';

  @override
  String get sarneg_tryTitle => 'Codificar o decodificar a mano';

  @override
  String get sarneg_numbersToEncode => 'Números para codificar';

  @override
  String get sarneg_lettersToDecode => 'Letras para decodificar';

  @override
  String get sarneg_copy => 'Copiar';

  @override
  String get sarneg_copied => 'Copiado';

  @override
  String get sarneg_shareTitle => 'Compartir la palabra clave';

  @override
  String get sarneg_shareBody =>
      'Muéstralo a tu equipo en persona. Quien lo escanee podrá leer vuestros mensajes SARNEG.';

  @override
  String get sarneg_copyText => 'Copiar como texto';

  @override
  String get sarneg_copiedPrivate =>
      'Copiado. Pégalo solo en un sitio privado.';

  @override
  String get sarneg_importTitle => 'Obtener una palabra clave';

  @override
  String get sarneg_scanQr => 'Escanear código QR';

  @override
  String get sarneg_pasteLabel => 'O pega el texto';

  @override
  String get sarneg_useWord => 'Usar esta palabra';

  @override
  String get sarneg_saved => 'Palabra clave guardada';

  @override
  String get sarneg_badShare => 'No es una palabra clave SARNEG válida';

  @override
  String get sarneg_cameraOff => 'Cámara no disponible. Pega el texto abajo.';

  @override
  String get sarneg_composeTitle => 'Enviar números en SARNEG';

  @override
  String get sarneg_composeHint =>
      'Los dígitos salen como letras en clave. Las demás palabras se envían tal cual.';

  @override
  String get sarneg_numbersToSend => 'Números para enviar';

  @override
  String get sarneg_addPosition => 'Añadir mi posición';

  @override
  String get sarneg_goesOutAs => 'Se enviará como';

  @override
  String get sarneg_putInMessage => 'Poner en el mensaje';

  @override
  String get sarneg_needWord =>
      'Primero fija la palabra clave de tu equipo. Todos los que deban leer los números necesitan la misma palabra.';

  @override
  String get sarneg_locationOff =>
      'La ubicación está desactivada para esta app';

  @override
  String get sarneg_noFix =>
      'Aún no hay posición. Inténtalo de nuevo al aire libre.';

  @override
  String get sarneg_composeTooltip => 'Enviar números en SARNEG';

  @override
  String get sarneg_tapToDecode => 'SARNEG · toca para decodificar';

  @override
  String get sarneg_noWordSet => 'SARNEG · no hay palabra clave';

  @override
  String sarneg_decoded(String text) {
    return 'Decodificado: $text';
  }

  @override
  String get sarneg_decodeA11y => 'Decodificar números SARNEG';

  @override
  String get tabMore => 'Más';

  @override
  String get bgTitle => 'Fondo';

  @override
  String get bgKindTheme => 'Brillo del tema';

  @override
  String get bgKindSolid => 'Color';

  @override
  String get bgKindLinear => 'Degradado';

  @override
  String get bgKindMesh => 'Mezcla suave';

  @override
  String get bgKindPhoto => 'Foto';

  @override
  String get bgColor1 => 'Primer color';

  @override
  String get bgColor2 => 'Segundo color';

  @override
  String bgColorN(int index) {
    return 'Color $index';
  }

  @override
  String get bgDim => 'Atenuar';

  @override
  String get bgBlur => 'Desenfoque';

  @override
  String get bgChoosePhoto => 'Elegir foto';

  @override
  String get bgReset => 'Volver al fondo del tema';

  @override
  String get bgHint =>
      'Las tarjetas son de cristal esmerilado encima. Sube Atenuar si cuesta leer el texto.';

  @override
  String get bgPreviewTitle => 'Vista previa';

  @override
  String get bgPreviewBody => 'Así se ve el texto en una tarjeta de cristal.';

  @override
  String get bgPhotoNotBackedUp =>
      'La foto se queda en este teléfono y no se incluye en las copias de seguridad.';

  @override
  String get bgPhotoFailed => 'No se pudo usar esa foto. Prueba con otra.';

  @override
  String get nlMenu => 'Foto o color';

  @override
  String nlTitle(String name) {
    return 'Aspecto de $name';
  }

  @override
  String get nlHint => 'Solo en este teléfono. Nunca se envía por la malla.';

  @override
  String get nlChoosePhoto => 'Elegir foto';

  @override
  String get nlRemovePhoto => 'Quitar foto';

  @override
  String get nlClear => 'Usar el aspecto predeterminado';

  @override
  String nlColorN(int index) {
    return 'Color $index';
  }

  @override
  String get nlPhotoFailed => 'No se pudo usar esa foto. Prueba con otra.';

  @override
  String get snsTitle => 'Sensores';

  @override
  String get snsNone => 'Tu radio no da lecturas de sensores.';

  @override
  String get chatJumpLatest => 'Ir al último mensaje';

  @override
  String get pvSent9 =>
      'Peticiones de las páginas web enlazadas en los chats, solo si activas la vista previa de enlaces; el sitio ve tu dirección IP';

  @override
  String get tlgTitle => 'Registro de recorrido';

  @override
  String get tlgToolSub =>
      'Graba por dónde vas, expórtalo en GPX o recibe un aviso si te desvías';

  @override
  String get tlgSources =>
      'Los puntos vienen del GPS de tu radio mientras está conectada, y de la ubicación de este teléfono mientras la app está abierta. Los recorridos se quedan en este teléfono.';

  @override
  String get tlgStart => 'Empezar a grabar';

  @override
  String get tlgStop => 'Parar la grabación';

  @override
  String get tlgRecording => 'Grabando';

  @override
  String tlgStats(int points, String distance, String time) {
    return '$points puntos • $distance • $time';
  }

  @override
  String get tlgSaved => 'Recorridos guardados';

  @override
  String get tlgEmpty =>
      'Aún no hay recorridos. Empieza a grabar antes de salir.';

  @override
  String get tlgShowMap => 'Mostrar en el mapa';

  @override
  String get tlgOnMap => 'Añadido al mapa como capa.';

  @override
  String get tlgMapFailed => 'No se pudo añadir este recorrido al mapa.';

  @override
  String get tlgExport => 'Exportar GPX';

  @override
  String tlgWatchAt(String distance) {
    return 'Avísame si me desvío más de $distance';
  }

  @override
  String get tlgUnwatch => 'Quitar el aviso de desvío';

  @override
  String tlgWatching(String name, String distance) {
    return 'Vigilando $name: avisa a más de $distance';
  }

  @override
  String get tlgWaitingFix => 'Esperando una posición.';

  @override
  String tlgOffNow(String distance) {
    return 'Ahora estás a $distance.';
  }

  @override
  String get tlgDelete => 'Eliminar';

  @override
  String get tlgDeleteQ => '¿Eliminar este recorrido?';

  @override
  String tlgDefaultName(String date) {
    return 'Recorrido $date';
  }

  @override
  String tlgPhoneLocationOff(String reason) {
    return 'La ubicación del teléfono está desactivada ($reason). El GPS de la radio puede seguir grabando.';
  }

  @override
  String get tlgOffTitle => 'Fuera de tu ruta';

  @override
  String tlgOffBody(String distance, String name) {
    return 'Estás a $distance de $name.';
  }

  @override
  String get gdTitle => 'Guía de campo';

  @override
  String get gdToolSub =>
      'Lo básico de la malla, baterías con frío, solar y antenas';

  @override
  String get gdSecMesh => 'Entrar en la malla';

  @override
  String get gdMesh1 =>
      'Tu teléfono habla con tu radio por Bluetooth, USB o Wi-Fi; la radio habla con la malla por LoRa. Los mensajes funcionan sin cobertura móvil.';

  @override
  String get gdMesh2 =>
      'Cada radio que oye un mensaje puede reenviarlo. Cada reenvío es un salto, y el límite de saltos (3 por defecto) marca hasta dónde llega.';

  @override
  String get gdMesh3 =>
      'Deja el rol en Cliente salvo que tu radio esté en un sitio alto y siempre encendida. Demasiados routers empeoran la malla.';

  @override
  String get gdMesh4 =>
      'Escribe mensajes cortos y no satures canales ocupados: cada mensaje usa tiempo de aire compartido.';

  @override
  String get gdSecCold => 'Baterías con frío';

  @override
  String get gdCold1 =>
      'No cargues baterías de litio bajo cero (0 °C / 32 °F): se dañan para siempre.';

  @override
  String get gdCold2 =>
      'Lleva la radio dentro de la chaqueta. El frío reduce la capacidad, pero vuelve cuando la batería se calienta.';

  @override
  String get gdCold3 =>
      'En sitios fijos con frío, LiFePO4 aguanta mejor que el ion de litio; una caja aislada o calefactada ayuda a ambas.';

  @override
  String get gdSecSolar => 'Solar para nodos fijos';

  @override
  String get gdSolar1 =>
      'Un nodo gasta poco, pero dimensiona panel y batería para la semana más oscura del invierno, no para un día de verano.';

  @override
  String get gdSolar2 =>
      'Orienta el panel hacia el ecuador e inclínalo mucho en invierno; mantenlo sin nieve ni sombra.';

  @override
  String get gdSecAntenna => 'Antenas y ubicación';

  @override
  String get gdAnt1 =>
      'La altura gana a la potencia: una radio a unos metros del suelo llega mucho más lejos que una sobre la mesa.';

  @override
  String get gdAnt2 =>
      'Mantén la antena vertical y lejos del metal, y usa una hecha para tu banda (por ejemplo 915 MHz en EE. UU., 868 MHz en Europa). Nunca transmitas sin antena.';

  @override
  String get gdSecMore => 'Más información';

  @override
  String get gdMore => 'Documentación de Meshtastic: meshtastic.org/docs';

  @override
  String get tgSection => '¿Otro problema?';

  @override
  String get tgNoDelivery => 'Los mensajes no llegan';

  @override
  String get tgHearNobody => 'No oigo a nadie';

  @override
  String get tgStartHere => 'Empieza aquí';

  @override
  String get tgOk => 'Bien';

  @override
  String get tgProblem => 'Problema';

  @override
  String get tgUnchecked => 'No se puede comprobar';

  @override
  String get tgAllOk =>
      'Todas las comprobaciones pasaron. Si sigue sin funcionar, revisa los pasos de abajo.';

  @override
  String get tgConnected => 'Tu radio está conectada';

  @override
  String get tgConnectedAdvice =>
      'Conecta primero tu radio: Nodos → Buscar radios.';

  @override
  String get tgHeardRecently =>
      'Las personas a las que escribes se oyeron en el último día';

  @override
  String get tgHeardRecentlyAdvice =>
      'Alguien que no se oye hace tiempo puede estar fuera de alcance o apagado. Un mensaje directo no se confirma hasta que vuelva.';

  @override
  String get tgNeighbours => 'Tu radio oye otros nodos';

  @override
  String get tgNeighboursAdvice =>
      'No oír nada en la última hora significa que tu radio no llega a la malla desde aquí. Sube la antena, busca altura o acércate a otros nodos.';

  @override
  String get tgBusy => 'El canal no está saturado';

  @override
  String get tgBusyAdvice =>
      'Por encima del 40 % de uso, los mensajes chocan y se pierden. Envía menos y comprueba que nadie cerca esté saturando la malla.';

  @override
  String get tgSameChannel => 'Compartes canal con quienes escribes';

  @override
  String get tgSameChannelAdvice =>
      'Los mensajes de canal solo llegan a radios con el mismo nombre y clave de canal. Comparte el código QR del canal para asegurarte.';

  @override
  String get tgHops => 'Tu límite de saltos llega hasta ellos';

  @override
  String get tgHopsAdvice =>
      'Cada reenvío usa un salto. Si están lejos, sube el límite en Ajustes de la radio → LoRa; rara vez hace falta más de 3.';

  @override
  String get tgRegion => 'Tu radio tiene una región configurada';

  @override
  String get tgRegionAdvice =>
      'Una radio sin región no puede transmitir. Elige la región de tu país en Ajustes de la radio → LoRa.';

  @override
  String get tgPreset => 'Tu radio usa el mismo preajuste que la malla local';

  @override
  String get tgPresetAdvice =>
      'Las radios con otro preajuste de módem o canal de frecuencia no oyen a nadie. Long Fast es el predeterminado; pregunta qué usa tu malla local.';

  @override
  String get tgAntenna => 'La antena está puesta';

  @override
  String get tgAntennaAdvice =>
      'Asegúrate de que la antena está bien enroscada. Nunca transmitas sin ella; puede dañar la radio.';

  @override
  String get bwTitle => 'Vigilancia de baterías';

  @override
  String get bwToolSub =>
      'Todos los nodos que informan de su batería, primero los más preocupantes';

  @override
  String get bwEmpty => 'Ningún nodo ha informado aún de su batería.';

  @override
  String get bwPlugged => 'Con alimentación externa';

  @override
  String get bwSteady => 'Estable';

  @override
  String get bwNoTrend => 'Aún no hay lecturas suficientes para una tendencia';

  @override
  String bwRising(String rate) {
    return 'Sube un $rate % al día';
  }

  @override
  String bwDropping(String rate) {
    return 'Baja un $rate % al día';
  }

  @override
  String bwDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'quedan $days días aprox.',
      one: 'queda 1 día aprox.',
    );
    return '$_temp0';
  }

  @override
  String get bwUnderDay => 'queda menos de un día';

  @override
  String get bwPluggedShort => 'Enchufado';

  @override
  String svcFavBack(String name) {
    return '$name ha vuelto';
  }

  @override
  String svcFavBackBody(String time) {
    return 'Se ha oído de nuevo tras $time de silencio.';
  }

  @override
  String get setFavBack => 'Un favorito vuelve';

  @override
  String setFavBackSub(String time) {
    return 'Cuando un favorito se oye de nuevo tras $time o más de silencio';
  }

  @override
  String get setBackAfter => 'Vuelve tras al menos';

  @override
  String get lnkPrevTitle => 'Vista previa de enlaces';

  @override
  String get lnkPrevSub =>
      'Muestra el título de los enlaces web en los chats. Descarga la página de internet, así que el sitio ve la petición de tu teléfono.';

  @override
  String get teamTitle => 'Configuración de equipo';

  @override
  String get teamToolSub =>
      'Canales, ajustes de radio y contactos del viaje en un solo código QR';

  @override
  String get teamIntro =>
      'Todo lo que necesita un compañero en un solo escaneo: tus canales y sus claves, los ajustes de la radio y tus contactos del viaje, incluido tú.';

  @override
  String get teamChannels => 'Canales';

  @override
  String teamContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos del viaje',
      one: '1 contacto del viaje',
    );
    return '$_temp0';
  }

  @override
  String get teamHowTo =>
      'En el otro teléfono: Más → Ajustes → Canales → Unirse con código QR o enlace, y escanea este código.';

  @override
  String get teamAddContacts => 'Añadirlos como contactos del viaje';

  @override
  String teamAddContactsSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añade $count contactos nuevos a tu viaje.',
      one: 'Añade 1 contacto nuevo a tu viaje.',
      zero: 'Ya son tus contactos del viaje.',
    );
    return '$_temp0';
  }

  @override
  String teamAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos del viaje añadidos.',
      one: '1 contacto del viaje añadido.',
    );
    return '$_temp0';
  }

  @override
  String get teamShareButton => 'Compartir configuración de equipo';

  @override
  String get maTitle => 'Actividad de la malla';

  @override
  String get maToolSub =>
      'Estadísticas de campo, cambios en la red y registro de paquetes en vivo';

  @override
  String get maTabStats => 'Estadísticas';

  @override
  String get maTabChanges => 'Cambios';

  @override
  String get maTabPackets => 'Paquetes';

  @override
  String get maRealOnly =>
      'Se registra desde tu radio mientras está conectada. La radio de demostración no se registra.';

  @override
  String get maLastHour => 'Última hora';

  @override
  String get maPackets => 'Paquetes oídos';

  @override
  String get maSenders => 'Nodos oídos';

  @override
  String get maDirect => 'Oídos directamente';

  @override
  String get maAvgHops => 'Saltos de media';

  @override
  String get maSnrRange => 'Señal (SNR)';

  @override
  String get maMqtt => 'Por internet (MQTT)';

  @override
  String get maByKind => 'Por tipo';

  @override
  String get maBusiest => 'Más oídos';

  @override
  String get maNothing =>
      'Aún no se ha oído nada. Conecta tu radio y deja esto abierto un rato.';

  @override
  String get maNoChanges =>
      'Aún no hay cambios. Aquí aparecen nodos nuevos, que callan, que vuelven o que cambian de nombre.';

  @override
  String maAppeared(String name) {
    return 'Apareció $name';
  }

  @override
  String maQuiet(String name) {
    return '$name se quedó en silencio';
  }

  @override
  String maBack(String name) {
    return '$name ha vuelto';
  }

  @override
  String maRenamed(String old, String name) {
    return '$old ahora es $name';
  }

  @override
  String get maClear => 'Borrar cambios';

  @override
  String get maEveryone => 'todos';

  @override
  String maHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos',
      one: '1 salto',
      zero: 'directo',
    );
    return '$_temp0';
  }

  @override
  String get maViaMqtt => 'por MQTT';

  @override
  String maFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String get ahTitle => 'Búsqueda de antena';

  @override
  String get ahToolSub =>
      'Los clics se aceleran cuando mejora la señal de un nodo, para orientar una antena o buscar un sitio';

  @override
  String get ahPick => 'Elige un nodo que oigas directamente';

  @override
  String get ahNoneDirect =>
      'Aún no se oye ningún nodo directamente. La búsqueda necesita un nodo que tu radio oiga sin reenvíos.';

  @override
  String get ahStart => 'Empezar';

  @override
  String get ahStop => 'Parar';

  @override
  String get ahSound => 'Clics y vibración';

  @override
  String get ahPing => 'Pedirle respuesta cada 30 s';

  @override
  String get ahPingSub =>
      'Envía un traceroute cada vez. Usa tiempo de aire, así que déjalo apagado en una malla ocupada; sin él, cualquier paquete del nodo cuenta.';

  @override
  String ahWaiting(String name) {
    return 'Esperando a que $name transmita…';
  }

  @override
  String get ahYouHear => 'Tú lo oyes';

  @override
  String get ahTheyHear => 'Te oye';

  @override
  String get ahBest => 'Mejor hasta ahora';

  @override
  String ahAgo(int seconds) {
    return 'Oído hace $seconds s';
  }

  @override
  String get ahLost => 'Hace rato que no se oye: clics parados.';

  @override
  String get ahChange => 'Cambiar de nodo';

  @override
  String get srTitle => 'Reenviar SOS que la malla no puede llevar';

  @override
  String get srSub =>
      'Cuando un SOS de NOTORYX en un canal te llega sin saltos restantes, o tu radio está configurada para no retransmitir, reenvíalo una vez desde tu radio. Usa tiempo de aire; apagado por defecto.';

  @override
  String srCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SOS reenviados hasta ahora.',
      one: '1 SOS reenviado hasta ahora.',
    );
    return '$_temp0';
  }

  @override
  String get srRelayedTitle => 'Has reenviado un SOS';

  @override
  String srRelayedBody(String name) {
    return 'Tu radio reenvió el SOS de $name en el mismo canal.';
  }

  @override
  String get trlTitle => 'Rutas por senderos';

  @override
  String get trlToolSub =>
      'Planifica rutas a pie sin cobertura, por senderos que descargas antes';

  @override
  String get trlIntro =>
      'Descarga los senderos de tu zona mientras tienes cobertura. Después, planifica rutas a pie por ellos en cualquier punto de esa zona, sin cobertura.';

  @override
  String get trlPlanSection => 'Planificar una ruta desde donde estás';

  @override
  String get trlTo =>
      'Hasta: una cima, refugio, inicio de sendero o waypoint guardado';

  @override
  String get trlNoAreas => 'Primero descarga una zona, abajo.';

  @override
  String get trlAreasSection => 'Zonas descargadas';

  @override
  String get trlDownloadHint =>
      'Los senderos y lugares vienen de OpenStreetMap. Al descargar se envían los límites de la zona al servicio Overpass, que ve tu dirección IP.';

  @override
  String trlWithin(String distance) {
    return 'A $distance';
  }

  @override
  String get trlDownload => 'Descargar senderos a mi alrededor';

  @override
  String get trlSaved => 'Zona guardada. Ya funciona sin cobertura.';

  @override
  String trlAreaName(String date) {
    return 'Senderos cercanos, $date';
  }

  @override
  String get trlNoPosition =>
      'Aún no hay posición. Conecta una radio con GPS o permite la ubicación del teléfono.';

  @override
  String get trlTooLarge =>
      'Esa zona es demasiado grande para descargarla de una vez.';

  @override
  String get trlFull => 'No hay espacio: elimina antes una zona.';

  @override
  String get trlNoTrails => 'No se encontraron senderos ni lugares ahí.';

  @override
  String get trlFailed =>
      'No se pudo descargar. Comprueba la conexión a internet e inténtalo de nuevo.';

  @override
  String get trlNoArea =>
      'Tú y ese lugar no estáis en la misma zona descargada.';

  @override
  String get trlStartFar =>
      'Estás a más de 500 m de cualquier sendero descargado.';

  @override
  String get trlEndFar =>
      'Ese lugar está a más de 500 m de cualquier sendero descargado.';

  @override
  String get trlNotConnected =>
      'Ningún sendero de esta zona te lleva hasta ese lugar.';

  @override
  String get trlDamaged =>
      'Los datos de esta zona están dañados. Elimínala y descárgala de nuevo.';

  @override
  String trlRouteTo(String name) {
    return 'Ruta a $name';
  }

  @override
  String trlRouteStats(String distance, String time) {
    return '$distance • unos $time a paso tranquilo';
  }

  @override
  String get trlNoClimb =>
      'El tiempo no incluye la subida; cuenta con más en terreno con desnivel.';

  @override
  String get trlKindPeak => 'Cima';

  @override
  String get trlKindPass => 'Collado';

  @override
  String get trlKindSpring => 'Fuente';

  @override
  String get trlKindHut => 'Refugio';

  @override
  String get trlKindCampsite => 'Camping';

  @override
  String get trlKindViewpoint => 'Mirador';

  @override
  String get trlKindShelter => 'Abrigo';

  @override
  String get trlKindTrailhead => 'Inicio de sendero';

  @override
  String get trlKindTown => 'Pueblo';

  @override
  String get trlKindLocality => 'Lugar';

  @override
  String get trlKindWaypoint => 'Waypoint guardado';

  @override
  String get pvSent10 =>
      'Los límites de una zona al servicio Overpass de OpenStreetMap, solo cuando descargas senderos; ve tu dirección IP';

  @override
  String get homeFieldTools => 'Herramientas de campo';

  @override
  String get sarneg_wordHidden => 'Palabra clave oculta';

  @override
  String get sarneg_randomWord => 'Palabra aleatoria';

  @override
  String get sarneg_wellKnownWord =>
      'Esta palabra aparece en guías públicas, así que cualquiera puede probarla. Una palabra aleatoria es más segura.';

  @override
  String get sarneg_clipboardClears =>
      'El portapapeles se vacía en 1 minuto. Algunos teclados guardan su propio historial del portapapeles; bórralo en el teclado si hace falta.';

  @override
  String get sarneg_autoClear => 'Se borra tras 1 minuto sin escribir.';

  @override
  String get sarneg_optionsTitle => 'Opciones';

  @override
  String get sarneg_keepZone => 'Dejar la zona de cuadrícula sin codificar';

  @override
  String get sarneg_keepZoneHint =>
      '17S 4823 sale como 17s KSAC. La zona rara vez es secreta y otras herramientas SARNEG la leen así.';

  @override
  String get sarneg_noMarker => 'Enviar sin la marca [SARNEG]';

  @override
  String get sarneg_noMarkerHint =>
      'Quien escuche no sabrá que hay números ocultos. Tu equipo debe activar «Decodificar mensajes sin marca».';

  @override
  String get sarneg_readUnmarked => 'Decodificar mensajes sin marca';

  @override
  String get sarneg_readUnmarkedHint =>
      'Un mensaje sin marca muestra una línea para decodificar cuando todas sus mayúsculas pertenecen a la palabra del día.';

  @override
  String get sarneg_wipeAfter => 'Borrar todas las palabras después de un día';

  @override
  String get sarneg_wipeAfterOff =>
      'Desactivado. Las palabras con fecha se borran cuando pasa su día.';

  @override
  String sarneg_wipeAfterSet(String day) {
    return 'Todas las palabras se borran después del $day.';
  }

  @override
  String get sarneg_remove => 'Quitar';

  @override
  String get sarneg_sardotTitle => 'Punto de referencia SARDOT';

  @override
  String get sarneg_sardotHint =>
      'Envía un rumbo y una distancia desde un punto secreto en lugar de una posición. Acordad el punto en persona: nunca se envía.';

  @override
  String get sarneg_sardotSet => 'Punto de referencia fijado';

  @override
  String get sarneg_sardotNone => 'Sin punto de referencia';

  @override
  String get sarneg_useMyPosition => 'Usar mi posición';

  @override
  String get sarneg_typePoint => 'Escribir un punto';

  @override
  String get sarneg_pointLabel => 'Latitud, longitud';

  @override
  String get sarneg_pointInvalid =>
      'Escribe latitud, longitud, por ejemplo 41.33, -73.09';

  @override
  String get sarneg_addSardot => 'Añadir SARDOT desde mi posición';

  @override
  String get sarneg_showOnMap => 'Ver en el mapa';

  @override
  String get sarneg_mapTitle => 'Posición decodificada';

  @override
  String get sarneg_authTitle => 'Número y letra del día';

  @override
  String get sarneg_authHint =>
      'Desafío y respuesta: te dicen un número y respondes el que, sumado, da el número del día. Solo se guarda en este teléfono.';

  @override
  String get sarneg_numberOfDay => 'Número del día (0 a 99)';

  @override
  String get sarneg_letterOfDay => 'Letra del día';

  @override
  String get sarneg_notSet => 'Sin definir';

  @override
  String get sarneg_numberInvalid => 'Usa un número del 0 al 99';

  @override
  String get sarneg_letterInvalid => 'Usa una letra de la A a la Z';

  @override
  String get sarneg_challenge => 'Número que dijeron';

  @override
  String sarneg_reply(int number) {
    return 'Respuesta: $number';
  }

  @override
  String get sarneg_noReply =>
      'No hay respuesta válida: ese número es mayor que el número del día.';

  @override
  String get sarneg_maybeUnmarked => 'Quizá SARNEG · toca para decodificar';

  @override
  String get sarneg_guideTitle => '¿SARNEG o cifrado real?';

  @override
  String get sarneg_guideBody =>
      'SARNEG cambia dígitos por letras con una palabra compartida. Cualquiera que oiga unos cuantos mensajes puede averiguar la palabra, así que solo oculta los números a un oyente casual. No es cifrado.\n\nPara un secreto real, usa un canal privado con su propia clave. La radio cifra todo lo que va por él y solo quien tiene la clave puede leerlo.\n\nAun así, SARNEG suma protección: en canales compartidos o públicos, a través de repetidores y puentes, en registros y capturas de pantalla, y frente a alguien que tiene la clave del canal pero no la palabra clave.';

  @override
  String get frHopDirect => 'directo';

  @override
  String get frHopRelayed => 'retransmitido';

  @override
  String get frHopUnknown => 'saltos desconocidos';

  @override
  String frDriveReading(String node, String hops, String snr, String rssi) {
    return 'Nodo $node • $hops • SNR $snr • RSSI $rssi';
  }

  @override
  String get drvTitle => 'Recorrido';

  @override
  String get drvToolSub => 'Mapea hasta dónde llega la malla mientras conduces';

  @override
  String get drvOpen => 'Abrir pantalla de recorrido';

  @override
  String get drvName => 'Nombre del recorrido (opcional)';

  @override
  String get drvStart => 'Iniciar recorrido';

  @override
  String get drvStop => 'Detener recorrido';

  @override
  String get drvPausedTitle => 'Recorrido en pausa';

  @override
  String get drvPausedRadio =>
      'La radio se desconectó. El recorrido sigue solo cuando vuelva a conectarse.';

  @override
  String get drvPausedLocation =>
      'La ubicación se detuvo. Abre la pantalla del recorrido para seguir.';

  @override
  String drvPausedName(String name) {
    return 'En pausa: $name';
  }

  @override
  String get drvPausedBanner =>
      'No se guarda nada hasta que vuelva la radio. El recorrido sigue solo cuando esta radio se vuelva a conectar, o termínalo ahora.';

  @override
  String get drvResume => 'Seguir recorrido';

  @override
  String get drvFinish => 'Terminar recorrido';

  @override
  String get drvRecording => 'Grabando';

  @override
  String get drvScreenOff =>
      'El GPS sigue funcionando con la pantalla apagada hasta que detengas el recorrido.';

  @override
  String get drvNotConnected => 'Conecta una radio para iniciar un recorrido.';

  @override
  String drvShowing(String name) {
    return 'En el mapa: $name';
  }

  @override
  String get drvMapEmpty =>
      'Aún no hay lecturas de cobertura en este recorrido.';

  @override
  String drvBands(int strong, int fair, int weak) {
    return 'Cuadros: $strong fuertes, $fair regulares, $weak débiles';
  }

  @override
  String get drvSquareSize => 'Tamaño del cuadro';

  @override
  String get drvShowRelayed => 'Mostrar lecturas retransmitidas';

  @override
  String get drvShowRelayedSub =>
      'Un paquete retransmitido solo prueba que la señal llegó al nodo que lo reenvió.';

  @override
  String get drvFollow => 'Seguirme';

  @override
  String drvStats(String distance, String duration, int readings) {
    return '$distance • $duration • $readings lecturas';
  }

  @override
  String drvNodes(int nodes, int direct, int fresh) {
    return 'Nodos oídos: $nodes • directos: $direct • nuevos: $fresh';
  }

  @override
  String drvSquares(int squares, String snr) {
    return 'Cuadros de 300 m con cobertura directa: $squares • mejor SNR: $snr';
  }

  @override
  String get drvAlert => 'Aviso de nodo nuevo';

  @override
  String get drvAlertOff => 'Desactivado';

  @override
  String get drvAlertTrip => 'Primera vez en este recorrido';

  @override
  String get drvAlertEver => 'Primera vez en cualquier recorrido';

  @override
  String drvNewNode(String node) {
    return 'Oído por primera vez en este recorrido: $node';
  }

  @override
  String drvNewNodeEver(String node) {
    return 'Nunca oído antes en un recorrido: $node';
  }

  @override
  String get drvSettingsUnknown => 'Ajustes de radio no guardados';

  @override
  String drvSlot(int slot) {
    return 'ranura $slot';
  }

  @override
  String get drvSettingsAll => 'Todos los ajustes';

  @override
  String get drvSettingsFilter => 'Mostrar recorridos grabados con';

  @override
  String get drvDrivingView => 'Vista de conducción';

  @override
  String get drvDrivingNone => 'No hay ningún recorrido en curso.';

  @override
  String get drvDrivingAwake =>
      'La pantalla se mantiene encendida mientras esta vista está abierta.';

  @override
  String get drvStatTime => 'Tiempo';

  @override
  String get drvStatDistance => 'Distancia';

  @override
  String get drvStatReadings => 'Lecturas';

  @override
  String get drvStatNodes => 'Nodos oídos';

  @override
  String get drvStatNew => 'Nodos nuevos';

  @override
  String get drvStatBestSnr => 'Mejor SNR';

  @override
  String get drvOpacity => 'Opacidad de los cuadrados';

  @override
  String get drvRecenter => 'Centrar';

  @override
  String get drvSpotTitle => 'Probar la señal aquí';

  @override
  String get drvSpotSub =>
      'Envía un paquete pequeño que no se puede retransmitir a un nodo que elijas y espera hasta 30 s su respuesta. Una respuesta directa demuestra que ambas radios se alcanzan desde donde estás. Con o sin recorrido.';

  @override
  String get drvSpotNotConnected => 'Conecta una radio para probar la señal.';

  @override
  String get drvSpotNone =>
      'Ningún nodo oído directamente en las últimas 2 horas.';

  @override
  String drvSpotTwoWay(String node) {
    return '$node respondió directamente: en ambos sentidos aquí.';
  }

  @override
  String drvSpotRelayed(String node) {
    return '$node respondió a través de otro nodo.';
  }

  @override
  String drvSpotNoAnswer(String node) {
    return 'Sin respuesta de $node.';
  }

  @override
  String get drvAutoStart => 'Iniciar un recorrido al conectar la radio';

  @override
  String get drvAutoStartSub =>
      'Desactivado por defecto. Necesita acceso a la ubicación. Si ya hay un recorrido abierto, continúa ese.';

  @override
  String get drvSaved => 'Recorridos guardados';

  @override
  String get drvEmpty => 'Aún no hay recorridos guardados.';

  @override
  String get drvShowOnMap => 'Mostrar en el mapa';

  @override
  String get drvRename => 'Renombrar';

  @override
  String get drvSave => 'Guardar';

  @override
  String get drvDelete => 'Eliminar';

  @override
  String drvDeleteQ(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get drvDeleteBody =>
      'Sus lecturas y su trazado se borran de este teléfono. No se puede deshacer.';

  @override
  String get drvDeleted => 'Recorrido eliminado.';

  @override
  String get drvGuide => 'Cómo funcionan los recorridos';

  @override
  String get drvGuideDirectTitle => 'Directo y retransmitido';

  @override
  String get drvGuideDirect =>
      'Un paquete directo llegó sin intermediarios desde el nodo que lo envió, así que prueba que tu radio y ese nodo se alcanzan desde aquí. Un paquete retransmitido pasó por otro nodo y solo prueba que alcanzas a ese retransmisor. El mapa cuenta las lecturas directas y las lecturas antiguas guardadas antes de registrar saltos. Los paquetes llegados por internet nunca cuentan.';

  @override
  String get drvGuideListenTitle => 'Solo escuchar';

  @override
  String get drvGuideListen =>
      'Un recorrido solo escucha: tu radio no envía nada extra, así que no añade tráfico a la malla. Los nodos aparecen cuando envían algo por su cuenta.';

  @override
  String get drvGuideAntennaTitle => 'Antena';

  @override
  String get drvGuideAntenna =>
      'Coloca la radio lo más alto posible con la antena vertical, idealmente fuera del coche o junto a una ventana. Una radio en el suelo o en un bolsillo oye mucho menos, y el mapa lo reflejará.';

  @override
  String get drvGuidePrivacyTitle => 'Privacidad';

  @override
  String get drvGuidePrivacy =>
      'Los recorridos se quedan en este teléfono. Las posiciones son siempre las de tu teléfono, nunca las de otro nodo. No se sube nada; compartir un archivo de recorrido es decisión tuya.';

  @override
  String get drvExport => 'Exportar este recorrido';

  @override
  String get drvTrim => 'Omitir los primeros y últimos 500 m';

  @override
  String get drvTrimSub =>
      'Así el archivo no muestra dónde empezaste y terminaste, como tu casa o tu trabajo.';

  @override
  String get drvDriveFile => 'Archivo de recorrido';

  @override
  String get drvExportEmpty =>
      'No queda nada que exportar. Desactiva la omisión de 500 m en un recorrido corto.';

  @override
  String get drvImport => 'Importar';

  @override
  String drvImportedName(String name) {
    return '$name (importado)';
  }

  @override
  String drvImported(int count) {
    return 'Recorrido importado con $count lecturas.';
  }

  @override
  String drvImportBad(String reason) {
    return 'Ese archivo no se puede importar: $reason';
  }

  @override
  String get drvImportUnreadable => 'No se pudo leer el archivo.';

  @override
  String get drvCheck => 'Comprobación bidireccional (transmite)';

  @override
  String get drvCheckSub =>
      'Desactivado por defecto. Como mucho cada 30 s y 25 m, envía un paquete pequeño que no se puede retransmitir a un nodo que elijas y espera su respuesta. Una respuesta directa prueba que ambas radios se alcanzan aquí. Omite lugares con una lectura directa en los últimos 7 días y se pausa si el canal está ocupado. Nunca difunde a todos.';

  @override
  String get drvCheckNoCandidates =>
      'Aún no se ha oído ningún nodo directamente en este recorrido.';

  @override
  String get drvCheckTarget => 'Nodo a comprobar (oído directamente)';

  @override
  String get drvCheckPickTarget => 'Elige un nodo para empezar a comprobar.';

  @override
  String get drvCheckWaiting => 'Esperando respuesta…';

  @override
  String drvCheckBusy(int percent) {
    return 'En pausa: el canal está ocupado más de un $percent %.';
  }

  @override
  String get drvCheckReady =>
      'Las comprobaciones se envían mientras te mueves.';

  @override
  String drvCheckResults(int twoWay, int relayed, int none) {
    return 'Respuesta directa: $twoWay • por otro nodo: $relayed • sin respuesta: $none';
  }

  @override
  String get deliveryWhyNoKey =>
      'Tu radio aún no tiene su clave. Abre su nodo, pide la info del nodo y vuelve a enviar.';

  @override
  String get deliveryWhyTheyLackYourKey =>
      'Su radio aún no tiene tu clave. Pídele que solicite tu info de nodo y vuelve a enviar.';

  @override
  String get deliveryWhyKeyMismatch =>
      'Su radio no pudo descifrarlo; puede que uno de los dos tenga una clave nueva. Pide la info de nodo en ambas radios.';

  @override
  String get deliveryWhyNoRoute =>
      'Tu radio no puede llegar a su nodo ahora. Prueba desde un lugar más alto o cuando esté activo.';

  @override
  String get deliveryWhyNoReply =>
      'Sin respuesta tras varios intentos. Puede estar fuera de alcance o apagado. Prueba más tarde.';

  @override
  String get deliveryWhyTooLong =>
      'Demasiado largo para un paquete de radio. Acórtalo y vuelve a enviar.';

  @override
  String get deliveryWhyAirtimeLimit =>
      'Tu radio alcanzó su límite legal de tiempo de emisión. Espera unos minutos y vuelve a enviar.';

  @override
  String get deliveryWhyNoChannel =>
      'Una de las radios no tiene este canal. Comprueba que compartís el mismo canal.';

  @override
  String get deliveryWhyRateLimited =>
      'Enviado demasiado rápido. Espera un momento y vuelve a enviar.';

  @override
  String get deliveryWhyRejected => 'Su radio rechazó el mensaje.';

  @override
  String get deliveryWhyRadioError =>
      'Tu radio no pudo transmitirlo. Revisa la radio y vuelve a enviar.';

  @override
  String deliveryWhyUnknown(int code) {
    return 'La radio informó del error $code.';
  }

  @override
  String get ndPointTo => 'Apúntame hacia él';

  @override
  String get ndCheckTerrain => 'Comprobar terreno';

  @override
  String get ndNoPositionTools =>
      'Aún no ha compartido su posición, así que Apúntame hacia él y Comprobar terreno están desactivados.';

  @override
  String get ndPositionApprox => 'Posición compartida';

  @override
  String ndPositionApproxValue(String distance) {
    return 'Aproximada, a unos $distance';
  }

  @override
  String lpApproximate(String name, String distance) {
    return '$name solo comparte una posición aproximada (a unos $distance), así que esta comprobación es orientativa.';
  }

  @override
  String get ncTitle => 'Apúntame hacia él';

  @override
  String get ncPoints => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String get ncOnTarget => 'Justo delante';

  @override
  String ncTurnLeft(int degrees) {
    return 'Gira $degrees° a la izquierda';
  }

  @override
  String ncTurnRight(int degrees) {
    return 'Gira $degrees° a la derecha';
  }

  @override
  String ncBearing(int degrees, String point) {
    return 'Rumbo $degrees° $point';
  }

  @override
  String ncNoTarget(String name) {
    return '$name aún no ha compartido su posición.';
  }

  @override
  String get ncNoPosition =>
      'No hay posición desde la que apuntar. Usa la ubicación del teléfono o espera a que esta radio tenga señal GPS.';

  @override
  String get ncNoCompass =>
      'Este dispositivo no tiene brújula, así que el norte está arriba. Gira hasta mirar hacia el rumbo indicado.';

  @override
  String get ncCalibrate =>
      'La brújula necesita calibrarse: mueve el teléfono dibujando un ocho.';

  @override
  String get ncFromPhone => 'Medido desde la ubicación de este teléfono.';

  @override
  String get ncFromRadio => 'Medido desde la posición de esta radio.';

  @override
  String get ncUsePhone => 'Usar la ubicación del teléfono';

  @override
  String get ncPrivacy =>
      'La ubicación y la brújula del teléfono solo se usan en este teléfono mientras esta página está abierta. No se envía nada.';

  @override
  String ncApproximate(String name, String distance) {
    return '$name solo comparte una posición aproximada (a unos $distance). Usa la flecha como dirección general.';
  }

  @override
  String ncRadioApproximate(String distance) {
    return 'La posición de tu radio es solo aproximada (a unos $distance), así que la flecha puede desviarse. Toca Usar la ubicación del teléfono para mejorarla.';
  }

  @override
  String get inboundTracesTitle => 'Trazas de ruta hacia esta radio';

  @override
  String get inboundTracesEmpty =>
      'Ninguna aún. Cuando otro nodo trace una ruta hacia ti, aparecerá aquí con los repetidores por los que pasó.';

  @override
  String inboundTracesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trazas',
      one: '1 traza',
    );
    return '$_temp0';
  }

  @override
  String get inboundTracesDirect => 'directa';

  @override
  String get regionSetupTitle => 'Configurar esta radio';

  @override
  String get regionSetupIntro =>
      'Esta radio aún no tiene región, así que no puede transmitir. Elige la región donde estás; fija las frecuencias y la potencia legales. La radio se reinicia al guardar.';

  @override
  String get regionSetupSuggested =>
      'Sugerida para el país de tu teléfono. Comprueba que sea la correcta para donde estás.';

  @override
  String get regionSetupCheckLaw =>
      'Usa la región donde se usa la radio; una incorrecta puede ser ilegal.';

  @override
  String get regionSetupSave => 'Guardar y reiniciar la radio';

  @override
  String regionSetupFailed(String error) {
    return 'No se pudo guardar: $error';
  }

  @override
  String get regionSetupDone => 'Región guardada';

  @override
  String get regionSetupRestart =>
      'La radio se está reiniciando y se volverá a conectar sola.';

  @override
  String get regionSetupFindMeshes => 'Buscar redes cercanas';

  @override
  String get regionSetupBannerTitle => 'Sin región';

  @override
  String get regionSetupBannerBody =>
      'Esta radio no puede transmitir hasta tener una región.';

  @override
  String get regionSetupBannerAction => 'Configurar';

  @override
  String get homePosOffTitle => 'Position broadcast is off';

  @override
  String get homePosOffBody =>
      'Firmware 2.8 turns off position broadcasts by default. Enable them in Position settings if you want other nodes to see your location.';

  @override
  String get homePosOffAction => 'Settings';

  @override
  String get linkScanCode => 'Escanear código';

  @override
  String get linkNotConnect =>
      'Ese código no es un enlace de conexión de radio.';

  @override
  String get linkSerialUnsupported =>
      'Ese enlace es para un cable USB. Conecta la radio y usa USB.';

  @override
  String get linkConnectTitle => '¿Conectar con esta radio?';

  @override
  String get linkDisconnectTitle => '¿Desconectar la radio?';

  @override
  String get linkDisconnectBody =>
      'Un enlace pidió desconectar la radio actual.';

  @override
  String linkTargetBluetooth(String address) {
    return 'Radio Bluetooth $address';
  }

  @override
  String linkTargetNetwork(String address) {
    return 'Radio en red $address';
  }

  @override
  String linkPinBody(String pin) {
    return 'Su PIN de emparejamiento es $pin. Se copiará para que puedas pegarlo cuando el teléfono lo pida.';
  }

  @override
  String get linkPinCopied =>
      'PIN copiado. Pégalo en el aviso de emparejamiento.';

  @override
  String get linkConnect => 'Conectar';

  @override
  String get linkDisconnect => 'Desconectar';

  @override
  String get localNameTitle => 'Nombre en este teléfono';

  @override
  String get localNameNone => 'Sin definir. Se usa el nombre propio del nodo.';

  @override
  String localNameOwn(String name) {
    return 'Su nombre propio: $name';
  }

  @override
  String localNameHint(String name) {
    return 'Se muestra en lugar de «$name» en toda la app. Solo en este teléfono; no se envía nada al nodo.';
  }

  @override
  String get localNameClear => 'Usar su nombre propio';

  @override
  String get cpExactNeedsKey => 'solo canales privados';

  @override
  String get drvCovTitle => 'Compartir con el mapa de cobertura';

  @override
  String get drvCovSwitch => 'Compartir cobertura';

  @override
  String get drvCovSwitchOff =>
      'Desactivado. No se envía nada de tus recorridos.';

  @override
  String get drvCovSwitchOn =>
      'Activado. Un recorrido solo se envía cuando pulsas Subir.';

  @override
  String get drvCovConsentTitle => '¿Activar compartir cobertura?';

  @override
  String get drvCovConsentSends =>
      'Se envía al subir un recorrido: zonas de aproximadamente 1 km donde tu radio escuchó un nodo directamente, el cuarto de hora en que ocurrió, la intensidad de la señal y el número de ese nodo.';

  @override
  String get drvCovConsentNever =>
      'Nunca se envía: tu ruta, posiciones exactas, mensajes ni la identidad de tu radio.';

  @override
  String drvCovConsentEnds(int count) {
    return 'Las primeras y las últimas $count zonas de cada recorrido se omiten, para que el lugar donde empiezas y terminas no aparezca en el mapa.';
  }

  @override
  String get drvCovConsentPublic =>
      'El mapa es público. Puedes borrar todo lo que subiste en cualquier momento.';

  @override
  String get drvCovTurnOn => 'Activar';

  @override
  String get drvCovNotNow => 'Ahora no';

  @override
  String drvCovReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zonas listas para enviar.',
      one: '1 zona lista para enviar.',
    );
    return '$_temp0';
  }

  @override
  String get drvCovNothing =>
      'No hay nada que enviar de este recorrido. Puede ser demasiado corto, demasiado antiguo, o no se escuchó nada directamente.';

  @override
  String drvCovLeftOut(int ends, int relayed) {
    return 'Omitido: $ends lecturas al inicio y al final, $relayed retransmitidas por otros nodos.';
  }

  @override
  String get drvCovUnavailable =>
      'No se pueden calcular las zonas de cobertura en este dispositivo.';

  @override
  String get drvCovName => 'Nombre de cartógrafo (opcional)';

  @override
  String get drvCovNameHelp =>
      'Se muestra a los miembros del mapa junto a lo que subes. Déjalo vacío para no tener nombre.';

  @override
  String get drvCovUpload => 'Subir este recorrido';

  @override
  String drvCovUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Subido. El mapa guardó $count lecturas.',
      one: 'Subido. El mapa guardó 1 lectura.',
    );
    return '$_temp0';
  }

  @override
  String drvCovSent(String date) {
    return 'Última subida: $date';
  }

  @override
  String get drvCovOffline =>
      'No se pudo conectar con el mapa. Revisa tu conexión a internet e inténtalo de nuevo.';

  @override
  String get drvCovRefused =>
      'El mapa no aceptó la subida. Inténtalo más tarde.';

  @override
  String get drvCovCopyLink => 'Copiar dirección del mapa';

  @override
  String get drvCovLinkCopied => 'Dirección del mapa copiada';

  @override
  String get drvCovErase => 'Borrar lo que subí';

  @override
  String get drvCovEraseQ => '¿Borrar todo lo que subiste?';

  @override
  String get drvCovEraseBody =>
      'Esto elimina todas las lecturas que este teléfono envió al mapa de cobertura. No se puede deshacer.';

  @override
  String drvCovErased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se borraron $count lecturas del mapa.',
      one: 'Se borró 1 lectura del mapa.',
      zero: 'No había nada tuyo en el mapa.',
    );
    return '$_temp0';
  }

  @override
  String get drvCovEraseFailed =>
      'No se pudo borrar. Revisa tu conexión a internet e inténtalo de nuevo.';

  @override
  String get drvCovSwitchOnAuto =>
      'Activado. Cada recorrido se envía al terminar.';

  @override
  String get drvCovAuto => 'Subir siempre al terminar un recorrido';

  @override
  String get drvCovAutoSub =>
      'Sin pregunta después de cada recorrido. El inicio y el final se siguen omitiendo.';

  @override
  String drvCovUploadAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Subir $count recorridos sin enviar',
      one: 'Subir 1 recorrido sin enviar',
    );
    return '$_temp0';
  }

  @override
  String drvCovAllUploaded(int drives, int count) {
    return 'Listo. Recorridos subidos: $drives. Lecturas guardadas: $count.';
  }

  @override
  String get drvCovAskTitle => '¿Subir este recorrido al mapa de cobertura?';

  @override
  String get drvCovAskBody => 'El inicio y el final del recorrido se omiten.';

  @override
  String get drvCovAskUpload => 'Subir';

  @override
  String get pdCoverage => 'Compartir cobertura';

  @override
  String get pdCoverageSub =>
      'Cuando subes un recorrido, las zonas de aproximadamente 1 km donde se escuchó la malla van al mapa de cobertura de NOTORYX. Tu ruta y tus posiciones exactas nunca se envían. Se activa en la pantalla Recorrido.';
}
