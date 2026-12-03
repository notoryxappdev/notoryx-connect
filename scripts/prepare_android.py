# Run after flutter create to add BLE permissions and app label.
# Pass --sms only for sideload builds: Google Play restricts SMS permissions.
import re
import sys
from pathlib import Path
p=Path('android/app/src/main/AndroidManifest.xml')
s=p.read_text()
if 'android.permission.BLUETOOTH_SCAN' not in s:
    permissions = '''    <uses-permission android:name="android.permission.BLUETOOTH" android:maxSdkVersion="30" />
    <uses-permission android:name="android.permission.BLUETOOTH_ADMIN" android:maxSdkVersion="30" />
    <uses-permission android:name="android.permission.BLUETOOTH_SCAN" android:usesPermissionFlags="neverForLocation" />
    <uses-permission android:name="android.permission.BLUETOOTH_CONNECT" />
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_CONNECTED_DEVICE" />
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
    <uses-permission android:name="android.permission.INTERNET" />
'''
    s=s.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n'+permissions)
# A drive keeps phone GPS running with the screen off through the location
# plugin's own foreground service (type location, declared by the plugin).
# Android 14+ refuses to start it without this permission.
if 'android.permission.FOREGROUND_SERVICE_LOCATION' not in s:
    s=s.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n'
                '    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_LOCATION" />')
# USB radios are optional: phones without USB host support still install.
if 'android.hardware.usb.host' not in s:
    s=s.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n'
                '    <uses-feature android:name="android.hardware.usb.host" android:required="false" />')
s=s.replace('android:label="bastion"', 'android:label="NOTORYX Connect"')
# Read aloud (flutter_tts) must see the phone's text-to-speech engines on
# Android 11+.
if 'android.intent.action.TTS_SERVICE' not in s:
    s=s.replace('</manifest>', '''    <queries>
        <intent>
            <action android:name="android.intent.action.TTS_SERVICE" />
        </intent>
    </queries>
</manifest>''', 1)
# Foreground service that keeps the BLE link alive in the background.
if 'flutter_foreground_task.service.ForegroundService' not in s:
    service = '''        <service
            android:name="com.pravera.flutter_foreground_task.service.ForegroundService"
            android:foregroundServiceType="connectedDevice"
            android:stopWithTask="true"
            android:exported="false" />
    </application>'''
    s=s.replace('    </application>', service, 1)
# Notification actions: reply from the phone or a paired Wear OS watch.
if 'ActionBroadcastReceiver' not in s:
    s=s.replace('    </application>', '''        <receiver
            android:exported="false"
            android:name="com.dexterous.flutterlocalnotifications.ActionBroadcastReceiver" />
    </application>''', 1)
# Home-screen status widget.
if 'StatusWidgetProvider' not in s:
    receiver = '''        <receiver
            android:name="com.bastionmesh.bastion.StatusWidgetProvider"
            android:label="NOTORYX status"
            android:exported="true">
            <intent-filter>
                <action android:name="android.appwidget.action.APPWIDGET_UPDATE" />
            </intent-filter>
            <meta-data
                android:name="android.appwidget.provider"
                android:resource="@xml/status_widget_info" />
        </receiver>
    </application>'''
    s=s.replace('    </application>', receiver, 1)
# Clears SARNEG text off the clipboard on a system alarm, even after the
# app has been frozen or killed (SecretClipboardChannel.kt).
if 'ClipboardClearReceiver' not in s:
    s=s.replace('    </application>', '''        <receiver
            android:name="com.bastionmesh.bastion.ClipboardClearReceiver"
            android:exported="false" />
    </application>''', 1)
# Quick Settings tile showing the radio link.
if 'RadioTileService' not in s:
    tile = '''        <service
            android:name="com.bastionmesh.bastion.RadioTileService"
            android:label="@string/radio_tile_label"
            android:icon="@drawable/ic_radio_tile"
            android:permission="android.permission.BIND_QUICK_SETTINGS_TILE"
            android:exported="true">
            <intent-filter>
                <action android:name="android.service.quicksettings.action.QS_TILE" />
            </intent-filter>
        </service>
    </application>'''
    s=s.replace('    </application>', tile, 1)
# NFC write requires the NFC permission (reading via NDEF_DISCOVERED intents
# does not, but writing with nfc_manager does).
if 'android.permission.NFC' not in s:
    s=s.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n'
                '    <uses-permission android:name="android.permission.NFC" />\n'
                '    <uses-feature android:name="android.hardware.nfc" android:required="false" />')
# Meshtastic connect links (QR code, web link or NFC tag) open the app:
# meshtastic://meshtastic/connections?... and https://meshtastic.org/connections?...
# Also handles channel URLs: https://meshtastic.org/e/#...
if 'android:scheme="meshtastic"' not in s:
    filters = '''            <intent-filter>
                <action android:name="android.intent.action.VIEW" />
                <category android:name="android.intent.category.DEFAULT" />
                <category android:name="android.intent.category.BROWSABLE" />
                <data android:scheme="meshtastic" android:host="meshtastic" android:pathPrefix="/connections" />
                <data android:scheme="https" android:host="meshtastic.org" android:pathPrefix="/connections" />
            </intent-filter>
            <intent-filter>
                <action android:name="android.nfc.action.NDEF_DISCOVERED" />
                <category android:name="android.intent.category.DEFAULT" />
                <data android:scheme="meshtastic" android:host="meshtastic" android:pathPrefix="/connections" />
                <data android:scheme="https" android:host="meshtastic.org" android:pathPrefix="/connections" />
            </intent-filter>
            <intent-filter>
                <action android:name="android.nfc.action.NDEF_DISCOVERED" />
                <category android:name="android.intent.category.DEFAULT" />
                <data android:scheme="https" android:host="meshtastic.org" android:pathPrefix="/e/" />
            </intent-filter>
        </activity>'''
    if s.count('        </activity>') < 1:
        raise SystemExit('Could not add connect-link intent filters')
    s=s.replace('        </activity>', filters, 1)
p.write_text(s)

# Native files the generated project doesn't have (the widget).
import shutil
overlay=Path('android_overlay')
if overlay.is_dir():
    for src in overlay.rglob('*'):
        if src.is_file():
            dest=Path('android')/src.relative_to(overlay)
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dest)

g=Path('android/app/build.gradle.kts')
gradle=g.read_text()

# flutter create derives com.bastionmesh.bastion, which is NOTORYX Core's ID.
gradle, n=re.subn(r'applicationId = "[^"]*"', 'applicationId = "com.bastionmesh.connect"', gradle)
if n != 1:
    raise SystemExit('Could not set applicationId in build.gradle.kts')
g.write_text(gradle)

# flutter_local_notifications 23 (and the androidx.core it brings) needs
# compileSdk 37; Flutter's template default is still 36. This only changes
# the SDK the app is compiled against, not targetSdk or runtime behaviour.
gradle, n=re.subn(r'compileSdk = flutter\.compileSdkVersion', 'compileSdk = maxOf(flutter.compileSdkVersion, 37)', gradle)
if n != 1 and 'compileSdk = maxOf(' not in gradle:
    raise SystemExit('Could not set compileSdk in build.gradle.kts')
g.write_text(gradle)

# flutter_local_notifications needs core library desugaring.
if 'isCoreLibraryDesugaringEnabled' not in gradle:
    gradle=gradle.replace('    compileOptions {\n', '    compileOptions {\n        isCoreLibraryDesugaringEnabled = true\n', 1)
    gradle=gradle.replace('\nflutter {', '\ndependencies {\n    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")\n}\n\nflutter {', 1)
    if 'isCoreLibraryDesugaringEnabled' not in gradle or 'desugar_jdk_libs' not in gradle:
        raise SystemExit('Could not enable desugaring in build.gradle.kts')
    g.write_text(gradle)

# Keep the launcher icon used for notifications through R8 resource shrinking.
keep=Path('android/app/src/main/res/raw/keep.xml')
keep.parent.mkdir(parents=True, exist_ok=True)
keep.write_text('<?xml version="1.0" encoding="utf-8"?>\n'
    '<resources xmlns:tools="http://schemas.android.com/tools"\n'
    '    tools:keep="@mipmap/ic_launcher" />\n')
print('Prepared Android manifest and Gradle')

# Keep one Flutter engine for the whole process instead of one per activity.
# The Bluetooth link lives in the engine, and FlutterActivity destroys its
# engine when the activity is destroyed (Back on the home screen, or Android
# reclaiming a backgrounded activity), which closed the radio connection even
# though the foreground service kept the process alive.
activity=Path('android/app/src/main/kotlin/com/bastionmesh/bastion/MainActivity.kt')
if not activity.exists():
    raise SystemExit(f'{activity} not found; was flutter create run with --org com.bastionmesh --project-name bastion?')
activity.write_text("""package com.bastionmesh.bastion

import android.content.Context
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

// FragmentActivity because the system fingerprint prompt needs it.
class MainActivity : FlutterFragmentActivity() {
    // The engine must be in the cache before the fragment is created. A new
    // activity reattaches to it, so the radio link and app state survive the
    // activity being destroyed.
    override fun onCreate(savedInstanceState: Bundle?) {
        ensureEngine(this)
        super.onCreate(savedInstanceState)
        applySecure()
        applyKeepOn()
        LinkChannel.handle(intent, initial = true)
    }

    // Screens that show a secret (the SARNEG code word) ask for FLAG_SECURE,
    // which keeps them out of screenshots, screen recording and the recent
    // apps preview. The flag is kept here so a new activity on the same
    // engine starts with it. The driving view asks the same way to keep the
    // screen on (FLAG_KEEP_SCREEN_ON) while it is open.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SECURE_CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "setSecure") {
                secure = call.arguments == true
                applySecure()
                result.success(null)
            } else if (call.method == "setKeepOn") {
                keepOn = call.arguments == true
                applyKeepOn()
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
        // The compass for "Point me to it" (HeadingStream.kt, from android_overlay).
        HeadingStream.attach(this, flutterEngine.dartExecutor.binaryMessenger)
        // SARNEG clipboard: sensitive copy and a real clear (SecretClipboardChannel.kt).
        SecretClipboardChannel.register(this, flutterEngine.dartExecutor.binaryMessenger)
        // Connect links from QR codes, the web or NFC tags (LinkChannel.kt).
        LinkChannel.register(flutterEngine.dartExecutor.binaryMessenger)
        // "Save to phone" for backups: the system Save dialog (SaveFileChannel.kt).
        SaveFileChannel.register(this, flutterEngine.dartExecutor.binaryMessenger)
    }

    // The Save dialog answers here; anything else goes on to Flutter's plugins.
    @Suppress("DEPRECATION", "OVERRIDE_DEPRECATION")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: android.content.Intent?) {
        if (SaveFileChannel.onActivityResult(this, requestCode, resultCode, data)) return
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onNewIntent(intent: android.content.Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        LinkChannel.handle(intent, initial = false)
    }

    private fun applySecure() {
        if (secure) {
            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
        }
    }

    private fun applyKeepOn() {
        if (keepOn) {
            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        }
    }

    // FlutterFragmentActivity honors shouldDestroyEngineWithHost only for an
    // engine named here. Provided any other way, the engine is destroyed with
    // the activity but stays cached, and the next activity crashes on it.
    override fun getCachedEngineId(): String = ENGINE_ID

    override fun shouldDestroyEngineWithHost(): Boolean = false

    private fun ensureEngine(context: Context) {
        val cache = FlutterEngineCache.getInstance()
        if (cache.get(ENGINE_ID) != null) return
        val engine = FlutterEngine(context.applicationContext)
        engine.dartExecutor.executeDartEntrypoint(DartExecutor.DartEntrypoint.createDefault())
        cache.put(ENGINE_ID, engine)
    }

    private companion object {
        const val ENGINE_ID = "notoryx"
        const val SECURE_CHANNEL = "notoryx/secure_screen"
        var secure = false
        var keepOn = false
    }
}
""")
print('Kept one Flutter engine across activities')

# Optional SMS relay. Off unless asked for, so no Play build can carry it.
if '--sms' in sys.argv[1:]:
    source=activity.read_text()
    anchor='        super.configureFlutterEngine(flutterEngine)\n'
    if anchor not in source:
        raise SystemExit('Could not add the SMS relay to MainActivity')
    activity.write_text(source.replace(anchor, anchor + '        SmsRelayChannel.attach(this, flutterEngine)\n', 1))
    for src in Path('android_sms_overlay').rglob('*'):
        if src.is_file():
            dest=Path('android')/src.relative_to('android_sms_overlay')
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dest)
    manifest=p.read_text()
    p.write_text(manifest.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
        '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n    <uses-permission android:name="android.permission.SEND_SMS" />', 1))
    print('Added the sideload SMS relay')
