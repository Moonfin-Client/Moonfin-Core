package org.moonfin.androidtv

import android.app.Activity
import android.app.ActivityManager
import android.app.KeyguardManager
import android.app.PendingIntent
import android.app.PictureInPictureParams
import android.app.RemoteAction
import android.content.ActivityNotFoundException
import android.content.BroadcastReceiver
import android.content.ClipData
import android.content.ComponentCallbacks2
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.drawable.BitmapDrawable
import android.graphics.drawable.Drawable
import android.content.res.Configuration
import android.graphics.drawable.Icon
import android.hardware.display.DisplayManager
import android.media.AudioDeviceCallback
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.Process
import android.os.PowerManager
import android.os.SystemClock
import android.util.Rational
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.WindowManager
import androidx.mediarouter.media.MediaRouteSelector
import androidx.mediarouter.media.MediaRouter
import com.google.android.gms.cast.CastMediaControlIntent
import com.google.android.gms.cast.MediaInfo
import com.google.android.gms.cast.MediaLoadRequestData
import com.google.android.gms.cast.MediaQueueData
import com.google.android.gms.cast.MediaQueueItem
import com.google.android.gms.cast.MediaMetadata
import com.google.android.gms.cast.MediaSeekOptions
import com.google.android.gms.cast.MediaStatus
import com.google.android.gms.cast.framework.media.RemoteMediaClient
import com.google.android.gms.cast.framework.CastContext
import com.google.android.gms.cast.framework.CastSession
import com.google.android.gms.cast.framework.SessionManagerListener
import com.google.android.gms.common.api.PendingResult
import com.google.android.gms.common.images.WebImage
import com.ryanheise.audioservice.AudioServiceActivity
import com.ryanheise.audioservice.AudioServicePlugin
import com.ryanheise.audioservice.AudioServiceState
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import kotlin.concurrent.thread

import android.hardware.input.InputManager
import org.flame_engine.gamepads_android.GamepadsCompatibleActivity

class MainActivity : AudioServiceActivity(), GamepadsCompatibleActivity {

    // Never invoked: kept only so the gamepads_android plugin's
    // GamepadsCompatibleActivity.registerKeyEventHandler call below has
    // somewhere to store its callback. See dispatchKeyEvent's comment for why
    // calling it per key event was removed.
    private var keyHandler: ((KeyEvent) -> Boolean)? = null
    private var motionHandler: ((MotionEvent) -> Boolean)? = null

    override fun registerInputDeviceListener(listener: InputManager.InputDeviceListener, handler: Handler?) {
        val inputManager = getSystemService(Context.INPUT_SERVICE) as InputManager
        inputManager.registerInputDeviceListener(listener, handler)
    }

    override fun registerKeyEventHandler(handler: (KeyEvent) -> Boolean) {
        keyHandler = handler
    }

    override fun registerMotionEventHandler(handler: (MotionEvent) -> Boolean) {
        motionHandler = handler
    }

    private var methodChannel: MethodChannel? = null
    private var discoveryMulticastLock: android.net.wifi.WifiManager.MulticastLock? = null
    private var castChannel: MethodChannel? = null
    private var castEventsChannel: EventChannel? = null
    private var castEventsSink: EventChannel.EventSink? = null
    private var audioCapsEventsChannel: EventChannel? = null
    private var audioCapsSink: EventChannel.EventSink? = null
    private var audioDeviceCallback: AudioDeviceCallback? = null
    private var displayCapsEventsChannel: EventChannel? = null
    private var displayCapsSink: EventChannel.EventSink? = null
    private var displayListener: DisplayManager.DisplayListener? = null
    private var castStatusListener: SessionManagerListener<CastSession>? = null
    // The TV UI has no cast buttons, so a TV never starts the Cast SDK.
    private val castSdkEnabled by lazy { !isTelevision(this) }
    // Only a definite answer is kept: the TV check can't answer while
    // system_server is busy (after boot or wake), and caching that as "no"
    // would leave the remote's OK unmapped until the app restarts.
    private var remapsRemoteOk: Boolean? = null

    private fun remapsRemoteOk(): Boolean =
        remapsRemoteOk ?: isTelevisionOrNull(this)?.also { remapsRemoteOk = it } ?: false
    // The Cast SDK reports to Google once it starts, so it waits until it's needed.
    private var castStarted = false
    private val castPrefs by lazy { getSharedPreferences("moonfin_cast", Context.MODE_PRIVATE) }
    private var castWasActive: Boolean
        get() = castPrefs.getBoolean("wasActive", false)
        set(value) = castPrefs.edit().putBoolean("wasActive", value).apply()
    private var castDiscoveryCallback: MediaRouter.Callback? = null
    private val castRouteKeepAlive = object : MediaRouter.Callback() {}

    // A receiver is published by both the MediaRouter and the MediaRouter2
    // provider service, so it arrives once per provider under ids that differ
    // only in their provider prefix. Keyed on the receiver itself, the picker
    // lists each device once.
    private val emittedCastReceivers = mutableSetOf<String>()
    private var dlnaChannel: MethodChannel? = null
    private var dlnaEventsChannel: EventChannel? = null
    private var dlnaController: DlnaController? = null
    private var externalPlayerChannel: MethodChannel? = null
    private var externalPlayerPendingResult: MethodChannel.Result? = null
    private var gamepadChannel: MethodChannel? = null
    private var libretroBridge: LibretroBridge? = null
    // Native path: constructed alongside libretroBridge in configureFlutterEngine
    // (it needs that instance to reach nativeSetMask). Nullable rather than
    // lateinit since dispatchKeyEvent can run before the engine is configured.
    private var nativePad: NativePadInput? = null
    // GameInputRouter is deliberately Android-free, so the Activity owns the
    // registration and forwards.
    private val gameInputManager by lazy {
        getSystemService(Context.INPUT_SERVICE) as? InputManager
    }

    private val gameInputDeviceListener = object : InputManager.InputDeviceListener {
        override fun onInputDeviceAdded(deviceId: Int) {}

        override fun onInputDeviceRemoved(deviceId: Int) =
            gameInputRouter.onDeviceRemoved(deviceId)

        override fun onInputDeviceChanged(deviceId: Int) =
            gameInputRouter.onDeviceChanged(deviceId)
    }

    private val gameInputRouter = GameInputRouter(object : GameInputRouter.Callbacks {
        override fun onEmulatorButton(label: String, pressed: Boolean, device: Map<String, String>?) {
            sendGamepadButton(label, pressed, device)
        }

        override fun onEmulatorKeyboard(keyCode: Int) = sendEmulatorKeyboardKey(keyCode)

        override fun onNavigate(axis: String, direction: String) = sendGamepadNavigate(axis, direction)
    })
    private var watchNextChannel: MethodChannel? = null
    private var watchNextPublisher: WatchNextPublisher? = null
    private var previewChannelPublisher: PreviewChannelPublisher? = null
    private var pendingDeepLink: String? = null
    private var pipEnabled = false
    private val handler = Handler(Looper.getMainLooper())
    private var dismissRunnable: Runnable? = null
    private var pendingCastTimeout: Runnable? = null
    private var pendingCastListener: SessionManagerListener<CastSession>? = null
    private var castMediaListener: RemoteMediaClient.Listener? = null
    private var castProgressListener: RemoteMediaClient.ProgressListener? = null
    private var castErrorReported = false

    // The Handler half of a BurstCoalescer: one pending runnable, replaced on
    // every event, so the trigger that reaches the emit is the burst's last.
    private inner class DebouncedEmit(
        private val coalescer: BurstCoalescer,
        private val emit: (String) -> Unit,
    ) {
        private var pending: Runnable? = null

        fun schedule(trigger: String) {
            val at = coalescer.onEvent(SystemClock.uptimeMillis())
            pending?.let { handler.removeCallbacks(it) }
            val runnable = Runnable {
                pending = null
                coalescer.fired()
                emit(trigger)
            }
            pending = runnable
            handler.postAtTime(runnable, at)
        }

        fun cancel() {
            pending?.let { handler.removeCallbacks(it) }
            pending = null
            coalescer.fired()
        }
    }

    private val displayEmit = DebouncedEmit(
        BurstCoalescer(DISPLAY_EMIT_DEBOUNCE_MS, DISPLAY_EMIT_MAX_WAIT_MS),
    ) { trigger -> emitDisplayCapabilities(trigger) }

    private val audioEmit = DebouncedEmit(
        BurstCoalescer(AUDIO_EMIT_DEBOUNCE_MS, AUDIO_EMIT_MAX_WAIT_MS),
    ) { emitAudioCapabilities() }

    private fun emitAudioCapabilities() {
        audioCapsSink?.success(AudioCapabilities.query(this))
    }

    private fun unregisterAudioDeviceCallback() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            audioDeviceCallback?.let { callback ->
                (getSystemService(Context.AUDIO_SERVICE) as? AudioManager)
                    ?.unregisterAudioDeviceCallback(callback)
            }
        }
        audioDeviceCallback = null
        audioEmit.cancel()
    }

    companion object {
        private var engineHandedToActivity: FlutterEngine? = null
        private const val CHANNEL = "org.moonfin.androidtv/pip"
        private const val CAST_CHANNEL = "com.moonfin/native_cast"
        private const val CAST_EVENTS_CHANNEL = "com.moonfin/native_cast_events"
        private const val DLNA_CHANNEL = "com.moonfin/native_dlna"
        private const val DLNA_EVENTS_CHANNEL = "com.moonfin/native_dlna_events"
        private const val EXTERNAL_PLAYER_CHANNEL = "moonfin/external_player"
        private const val ACTION_PLAY_PAUSE = "org.moonfin.androidtv.ACTION_PIP_PLAY_PAUSE"
        private const val DISMISS_DELAY_MS = 300L
        private const val PLATFORM_CHANNEL = "org.moonfin.androidtv/platform"
        private const val GAMEPAD_CHANNEL = "org.moonfin.androidtv/gamepad"
        private const val WATCH_NEXT_CHANNEL = WatchNextWorker.CHANNEL
        private const val AUDIO_CAPS_EVENTS_CHANNEL =
            "org.moonfin.androidtv/audioCapabilitiesEvents"
        private const val DISPLAY_CAPS_EVENTS_CHANNEL =
            "org.moonfin.androidtv/displayCapabilitiesEvents"
        private const val DISPLAY_EMIT_DEBOUNCE_MS = 750L
        private const val DISPLAY_EMIT_MAX_WAIT_MS = 3_000L
        // The HDMI audio route drops and returns between 1.8 and 3.2 s apart
        // when the link renegotiates at playback start and stop, so the
        // debounce has to outlast that gap or the removal escapes on its own
        // as a stereo, no-passthrough answer.
        private const val AUDIO_EMIT_DEBOUNCE_MS = 4_000L
        private const val AUDIO_EMIT_MAX_WAIT_MS = 12_000L
        private const val EXTERNAL_PLAYER_PROXY_REQUEST_CODE = 17115
        private const val EXTRA_EXTERNAL_PLAYER_LAUNCH_INTENT = "moonfin.external_player.launch_intent"
        private const val EXTRA_EXTERNAL_PLAYER_ERROR_CODE = "moonfin.external_player.error_code"
        private const val EXTRA_EXTERNAL_PLAYER_ERROR_MESSAGE = "moonfin.external_player.error_message"
        private const val EXTERNAL_PLAYER_CHOOSER_TITLE = "Play with"
        private const val EXTERNAL_PLAYER_SAMPLE_URL = "http://127.0.0.1/sample.mp4"

        private const val API_MX_RESULT_ID = "com.mxtech.intent.result.VIEW"
        private const val API_MX_RESULT_END_BY = "end_by"
        private const val API_MX_RESULT_END_BY_PLAYBACK_COMPLETION = "playback_completion"
        private const val API_MX_RESULT_POSITION = "position"

        private const val API_VLC_RESULT_POSITION = "extra_position"

        private const val API_VIMU_RESULT_ID = "net.gtvbox.videoplayer.result"
        private const val API_VIMU_RESULT_ERROR = 4
        private const val API_VIMU_RESULT_PLAYBACK_COMPLETED = 1

        private const val API_MPV_RESULT_ID = "is.xyz.mpv.MPVActivity.result"
    }

    // Both facts are fixed for the life of the device, unlike availMem, which
    // would make a feature come and go between launches. totalMem stays a Long
    // on the wire: narrowing it to Int overflows to negative above 2 GB.
    private fun deviceMemory(): Map<String, Any> {
        val activityManager = getSystemService(ACTIVITY_SERVICE) as ActivityManager
        val info = ActivityManager.MemoryInfo()
        activityManager.getMemoryInfo(info)
        return mapOf(
            "totalMem" to info.totalMem,
            "lowRam" to activityManager.isLowRamDevice,
        )
    }

    @Suppress("UNCHECKED_CAST")
    private fun getDisplayHdrTypes(): List<String> {
        return DisplayCapabilities.query(this, "pull")["types"] as? List<String>
            ?: emptyList()
    }

    private fun emitDisplayCapabilities(trigger: String) {
        displayCapsSink?.success(DisplayCapabilities.query(this, trigger))
    }

    private fun unregisterDisplayListener() {
        displayListener?.let { listener ->
            (getSystemService(Context.DISPLAY_SERVICE) as? DisplayManager)
                ?.unregisterDisplayListener(listener)
        }
        displayListener = null
        displayEmit.cancel()
    }

    private val pipReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent?.action == ACTION_PLAY_PAUSE) {
                methodChannel?.invokeMethod("onPiPAction", "playPause")
            }
        }
    }

    private val screenReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            when (intent?.action) {
                Intent.ACTION_SCREEN_OFF ->
                    methodChannel?.invokeMethod("onScreenLock", true)
                Intent.ACTION_USER_PRESENT ->
                    methodChannel?.invokeMethod("onScreenLock", false)
                // A device without a lock screen, like most TVs, never sends
                // USER_PRESENT, so the screen coming on is its unlock.
                Intent.ACTION_SCREEN_ON -> {
                    val keyguard =
                        getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
                    if (keyguard?.isKeyguardLocked == false) {
                        methodChannel?.invokeMethod("onScreenLock", false)
                    }
                }
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        // Before super.onCreate, which starts the engine and picks its renderer.
        rememberLeanbackLaunch(this, intent)
        discardHeadlessEngine()
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            // The theme's defaultFocusHighlightEnabled doesn't reach the
            // FlutterView on Android 17, so each view loses it on focus.
            window.decorView.viewTreeObserver.addOnGlobalFocusChangeListener { _, focused ->
                focused?.defaultFocusHighlightEnabled = false
            }
        }
        // Android 14 and older keep a fullscreen landscape window clear of the
        // camera cutout, which leaves a black strip beside the video. Android
        // 15 draws under it already.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            window.attributes = window.attributes.apply {
                layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
            }
        }
        deepLinkFrom(intent)?.let { pendingDeepLink = it }
        gameInputManager?.registerInputDeviceListener(gameInputDeviceListener, null)
    }

    // Left on, the engine hands the router the raw moonfin:// URI right after
    // DeepLinkService opens its route. The manifest switch for this is read
    // from the launcher alias the app was opened with, so it's set here.
    override fun shouldHandleDeeplinking() = false

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        deepLinkFrom(intent)?.let { watchNextChannel?.invokeMethod("onDeepLink", it) }
    }

    private fun deepLinkFrom(intent: Intent?): String? {
        val itemId = intent?.getStringExtra(WatchNextPublisher.EXTRA_ITEM_ID) ?: return null
        val serverId = intent.getStringExtra(WatchNextPublisher.EXTRA_SERVER_ID)
        val query = if (serverId.isNullOrEmpty()) {
            "id=${Uri.encode(itemId)}"
        } else {
            "id=${Uri.encode(itemId)}&serverId=${Uri.encode(serverId)}"
        }
        return "moonfin://item?$query"
    }

    // audio_service boots the app on an engine of its own whenever something
    // binds the media service with no Activity around, a car head unit or a
    // media button for instance, then hands that engine to the next Activity.
    // By then TV detection, the codec probes and the screensaver timer have
    // all settled for an Activity that wasn't there, so unless it's busy
    // playing the launch starts over on a fresh engine. The media service
    // keeps answering until the new engine configures it.
    private fun discardHeadlessEngine() {
        val cache = FlutterEngineCache.getInstance()
        val id = AudioServicePlugin.getFlutterEngineId()
        val cached = cache.get(id) ?: return
        if (cached === engineHandedToActivity || AudioServiceState.isPlaying()) return
        cache.remove(id)
        cached.destroy()
        // The next engine is built synchronously in super.onCreate, so no car
        // call can land between this and its attach.
        AudioServiceState.markFlutterNotReady()
    }

    // Null travels back to Dart as "ask again" rather than as "not a TV".
    private fun isTvDevice(): Boolean? = isTelevisionOrNull(this)

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        engineHandedToActivity = flutterEngine

        val bridge = LibretroBridge(
            flutterEngine,
            onActiveChanged = { active -> nativePad?.setActive(active) },
            onBeforeResume = { nativePad?.releaseHeldInput() },
            onControllerTypeChanged = { nativePad?.onControllerTypeChanged() },
        )
        libretroBridge = bridge
        nativePad = NativePadInput(
            bridge,
            handler,
            this,
            object : NativePadInput.Callbacks {
                override fun onControllerMappingKey(keyCode: Int, device: Map<String, Any?>) =
                    sendControllerMappingKey(keyCode, device)

                override fun onControllerDiagnosticsAxes(payload: Map<String, Any?>) =
                    sendControllerDiagnosticsAxes(payload)

                override fun onControllerDiagnosticsButton(payload: Map<String, Any?>) =
                    sendControllerDiagnosticsButton(payload)
            },
            remapsKeypadEnter = { remapsRemoteOk() },
        )

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            MediaStoreHelper.CHANNEL,
        ).setMethodCallHandler(MediaStoreHelper(this))
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DeviceStorageHelper.CHANNEL,
        ).setMethodCallHandler(DeviceStorageHelper())
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            AppIconSwitcher.CHANNEL,
        ).setMethodCallHandler(AppIconSwitcher(applicationContext))

        val exitHistory = ProcessExitHistory.get(this)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            PLATFORM_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                // Reading a crash record can mean parsing its tombstone, so it
                // stays off the main thread.
                "previousExits" -> thread(name = "moonfin-exit-history") {
                    val exits = exitHistory.takeUnreportedExits()
                    handler.post { result.success(exits) }
                }
                "setProcessState" -> {
                    exitHistory.setAppState(call.argument<String>("state") ?: "")
                    result.success(null)
                }
                "isTvDevice" -> {
                    result.success(isTvDevice())
                }
                "supportsTouchLayout" -> result.success(supportsTouchLayoutOrNull(this))
                "displayHdrTypes" -> result.success(getDisplayHdrTypes())
                "displayCapabilities" -> {
                    // The caller stamps why it asked, so the probe log can tell
                    // a launch answer from a resume or retry one.
                    val trigger = call.argument<String>("trigger") ?: "pull"
                    result.success(DisplayCapabilities.query(this, trigger))
                }
                // Server discovery's mDNS browse (Silo's _silo._tcp): Wi-Fi
                // drops multicast packets unless a lock is held.
                "acquireMulticastLock" -> {
                    val lock = discoveryMulticastLock
                        ?: (applicationContext.getSystemService(Context.WIFI_SERVICE)
                            as android.net.wifi.WifiManager)
                            .createMulticastLock("moonfin_server_discovery")
                            .also {
                                it.setReferenceCounted(false)
                                discoveryMulticastLock = it
                            }
                    lock.acquire()
                    result.success(null)
                }
                "releaseMulticastLock" -> {
                    discoveryMulticastLock?.let { if (it.isHeld) it.release() }
                    result.success(null)
                }
                "buildFingerprint" -> result.success(Build.FINGERPRINT)
                "uptimeMillis" -> result.success(SystemClock.uptimeMillis())
                "renderer" -> result.success(MoonfinApplication.rendererSummary)
                "dolbyVisionCodecCapabilities" -> {
                    result.success(MediaCodecCapabilities.queryDolbyVisionCapabilities())
                }
                "mediaCodecCapabilities" -> {
                    val includeSoftwareDecoders =
                        call.argument<Boolean>("includeSoftwareDecoders") ?: false
                    result.success(
                        MediaCodecCapabilities.query(
                            includeSoftwareDecoders = includeSoftwareDecoders,
                        ),
                    )
                }
                "audioCapabilities" -> {
                    result.success(AudioCapabilities.query(this))
                }
                "deviceMemory" -> {
                    result.success(deviceMemory())
                }
                "exitApp" -> {
                    result.success(true)
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                        finishAndRemoveTask()
                    } else {
                        finishAffinity()
                    }
                }
                else -> result.notImplemented()
            }
        }

        gamepadChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            GAMEPAD_CHANNEL,
        )
        gamepadChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "setActive" -> {
                    gameInputRouter.setGameActive(call.argument<Boolean>("active") ?: false)
                    result.success(true)
                }
                "setEmulatorControlsActive" -> {
                    gameInputRouter.setEmulatorControlsActive(call.argument<Boolean>("active") ?: false)
                    result.success(true)
                }
                "setNavigationEnabled" -> {
                    gameInputRouter.setNavigationEnabled(call.argument<Boolean>("enabled") ?: false)
                    result.success(true)
                }
                "setControllerMapping" -> {
                    nativePad?.setControllerMappings(call.argument<String>("mapping") ?: "{}")
                    result.success(true)
                }
                "setControllerAssignments" -> {
                    nativePad?.setControllerAssignments(call.argument<String>("assignments") ?: "{}")
                    result.success(true)
                }
                "setStickSnap" -> {
                    val modes = call.argument<Map<String, String>>("modes") ?: emptyMap()
                    nativePad?.setStickSnap(modes)
                    result.success(true)
                }
                "setControllerMappingCapture" -> {
                    nativePad?.setCapture(
                        call.argument<Boolean>("active") ?: false,
                        call.argument<String>("connectionId") ?: call.argument<String>("deviceId"),
                    )
                    result.success(true)
                }
                "setControllerDiagnostics" -> {
                    nativePad?.setDiagnostics(
                        call.argument<Boolean>("active") ?: false,
                        call.argument<String>("connectionId"),
                    )
                    result.success(true)
                }
                "setOverlayOpen" -> {
                    libretroBridge?.overlayOpen = call.argument<Boolean>("open") ?: false
                    result.success(true)
                }
                "getGamepadDevices" -> result.success(gameInputRouter.gamepadDevices())
                "getNativeGamepadDevices" -> result.success(nativePad?.nativeGamepadDevices() ?: emptyList<Any>())
                else -> result.notImplemented()
            }
        }

        externalPlayerChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            EXTERNAL_PLAYER_CHANNEL,
        )
        externalPlayerChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "listPlayers" -> result.success(listExternalPlayerApps())
                "launch" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    launchExternalPlayer(args, result)
                }
                "chooseAndLaunch" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    chooseAndLaunchExternalPlayer(args, result)
                }
                else -> result.notImplemented()
            }
        }

        methodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL,
        )
        methodChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "enableAutoPiP" -> {
                    pipEnabled = call.argument<Boolean>("enabled") ?: false
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        setPictureInPictureParams(buildPiPParams(true))
                    }
                    result.success(true)
                }
                "updatePiPActions" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
                        isInPictureInPictureMode
                    ) {
                        setPictureInPictureParams(
                            buildPiPParams(
                                call.argument<Boolean>("isPlaying") ?: true,
                            ),
                        )
                    }
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }

        castChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CAST_CHANNEL,
        )
        castChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "discoverGoogleCastTargets" -> {
                    result.success(discoverGoogleCastTargets())
                }
                "startGoogleCastDiscovery" -> {
                    startGoogleCastDiscovery()
                    result.success(null)
                }
                "stopGoogleCastDiscovery" -> {
                    stopGoogleCastDiscovery()
                    result.success(null)
                }
                "startGoogleCastSession" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    startGoogleCastSession(args, result)
                }
                "showAirPlayRoutePicker" -> {
                    result.error(
                        "UNSUPPORTED",
                        "AirPlay is only available on iOS.",
                        null,
                    )
                }
                "pauseGoogleCast" -> {
                    withRemoteMediaClient(result) { remoteClient ->
                        remoteClient.pause()
                        result.success(null)
                    }
                }
                "playGoogleCast" -> {
                    withRemoteMediaClient(result) { remoteClient ->
                        remoteClient.play()
                        result.success(null)
                    }
                }
                "seekGoogleCast" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    val positionTicks = (args["positionTicks"] as? Number)?.toLong()
                    if (positionTicks == null || positionTicks < 0L) {
                        result.error("BAD_ARGS", "Missing or invalid positionTicks", null)
                        return@setMethodCallHandler
                    }

                    withRemoteMediaClient(result) { remoteClient ->
                        val positionMs = positionTicks / 10000L
                        val seekOptions = MediaSeekOptions.Builder()
                            .setPosition(positionMs)
                            .build()
                        remoteClient.seek(seekOptions)
                        result.success(null)
                    }
                }
                "stopGoogleCastSession" -> {
                    // Stopping only the media leaves the session up, and with it the
                    // receiver, the cast icon and the notification.
                    runCatching { castContext()?.sessionManager?.endCurrentSession(true) }
                    result.success(null)
                }
                "getGoogleCastVolume" -> {
                    val session = getCurrentCastSession()
                    if (session == null) {
                        result.error("NO_CAST_SESSION", "No active Google Cast session", null)
                        return@setMethodCallHandler
                    }
                    result.success(session.volume.toDouble())
                }
                "setGoogleCastVolume" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    val volume = (args["volume"] as? Number)?.toDouble()
                    if (volume == null || volume.isNaN()) {
                        result.error("BAD_ARGS", "Missing or invalid volume", null)
                        return@setMethodCallHandler
                    }
                    val session = getCurrentCastSession()
                    if (session == null) {
                        result.error("NO_CAST_SESSION", "No active Google Cast session", null)
                        return@setMethodCallHandler
                    }
                    val clamped = volume.coerceIn(0.0, 1.0)
                    session.setVolume(clamped)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        castEventsChannel = EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CAST_EVENTS_CHANNEL,
        )
        castEventsChannel?.setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                castEventsSink = events
                emitGoogleCastEvent(
                    state = if (getCurrentCastSession() != null) "connected" else "disconnected",
                )
                emitCurrentGoogleCastStatus()
            }

            override fun onCancel(arguments: Any?) {
                castEventsSink = null
            }
        })

        // Starting it here lets a cast that was still running when the app
        // closed reconnect.
        if (castSdkEnabled && castWasActive) {
            runCatching { startCast() }
            castWasActive = getCurrentCastSession() != null
        }

        dlnaController = DlnaController(this)

        dlnaChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DLNA_CHANNEL,
        )
        dlnaChannel?.setMethodCallHandler { call, result ->
            val ctrl = dlnaController
            if (ctrl == null) {
                result.error("DLNA_UNAVAILABLE", "DLNA controller not initialized", null)
                return@setMethodCallHandler
            }
            when (call.method) {
                "discoverDlnaTargets" -> ctrl.discoverTargets(result)
                "startDlnaDiscovery" -> {
                    ctrl.startContinuousDiscovery()
                    result.success(null)
                }
                "stopDlnaDiscovery" -> {
                    ctrl.stopContinuousDiscovery()
                    result.success(null)
                }
                "playToDlnaDevice" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    ctrl.playToDevice(args, result)
                }
                "pauseDlna" -> ctrl.pause(result)
                "playDlna" -> ctrl.play(result)
                "seekDlna" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    ctrl.seek(args, result)
                }
                "stopDlna" -> ctrl.stop(result)
                "getDlnaVolume" -> ctrl.getVolume(result)
                "setDlnaVolume" -> {
                    val args = call.arguments as? Map<*, *> ?: emptyMap<String, Any>()
                    ctrl.setVolume(args, result)
                }
                else -> result.notImplemented()
            }
        }

        dlnaEventsChannel = EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DLNA_EVENTS_CHANNEL,
        )
        dlnaEventsChannel?.setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                dlnaController?.setEventSink(events)
            }

            override fun onCancel(arguments: Any?) {
                dlnaController?.setEventSink(null)
            }
        })

        // Re-probe audio capabilities whenever the audio route changes (e.g. an
        // AVR is powered on after launch) and push the fresh result to Dart so
        // the device profile self-heals without an app restart. A link
        // renegotiating mid-playback reports the sink removed and then added
        // again, and answering the removal would tell Dart the box has stereo
        // speakers, so only the trailing edge of a burst is probed.
        audioCapsEventsChannel = EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            AUDIO_CAPS_EVENTS_CHANNEL,
        )
        audioCapsEventsChannel?.setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                audioCapsSink = events
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                    val audioManager =
                        getSystemService(Context.AUDIO_SERVICE) as? AudioManager
                    val callback = object : AudioDeviceCallback() {
                        override fun onAudioDevicesAdded(
                            addedDevices: Array<out AudioDeviceInfo>?,
                        ) = audioEmit.schedule("added")

                        override fun onAudioDevicesRemoved(
                            removedDevices: Array<out AudioDeviceInfo>?,
                        ) = audioEmit.schedule("removed")
                    }
                    audioDeviceCallback = callback
                    audioManager?.registerAudioDeviceCallback(
                        callback,
                        Handler(Looper.getMainLooper()),
                    )
                }
            }

            override fun onCancel(arguments: Any?) {
                unregisterAudioDeviceCallback()
                audioCapsSink = null
            }
        })

        // The display side of the same self-healing story. A box that launched
        // before its TV or AVR woke up has no way to learn the panel does HDR
        // after all, so without this it keeps forcing a transcode on every
        // Dolby Vision item until the app is restarted.
        displayCapsEventsChannel = EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DISPLAY_CAPS_EVENTS_CHANNEL,
        )
        displayCapsEventsChannel?.setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                displayCapsSink = events
                val displayManager =
                    getSystemService(Context.DISPLAY_SERVICE) as? DisplayManager
                // No display id filter. A sink waking up can arrive as a remove
                // and re-add under a brand new id, which is exactly the event
                // worth reacting to, so anything the system reports is probed.
                // onDisplayChanged also fires for rotation, refresh rate and
                // brightness, so a waking chain arrives as a burst and only
                // the trailing edge of it describes settled hardware.
                val listener = object : DisplayManager.DisplayListener {
                    override fun onDisplayAdded(displayId: Int) =
                        displayEmit.schedule("added")

                    override fun onDisplayRemoved(displayId: Int) =
                        displayEmit.schedule("removed")

                    override fun onDisplayChanged(displayId: Int) =
                        displayEmit.schedule("changed")
                }
                displayListener = listener
                displayManager?.registerDisplayListener(
                    listener,
                    Handler(Looper.getMainLooper()),
                )
            }

            override fun onCancel(arguments: Any?) {
                unregisterDisplayListener()
                displayCapsSink = null
            }
        })

        val publisher = watchNextPublisher ?: WatchNextPublisher(applicationContext)
            .also { watchNextPublisher = it }
        val channelPublisher = previewChannelPublisher
            ?: PreviewChannelPublisher(applicationContext).also { previewChannelPublisher = it }
        watchNextChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            WATCH_NEXT_CHANNEL,
        )
        watchNextChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "publish" -> {
                    @Suppress("UNCHECKED_CAST")
                    val items = call.argument<List<Map<String, Any?>>>("items") ?: emptyList()
                    publisher.publish(items)
                    result.success(null)
                }
                "clear" -> {
                    publisher.clear()
                    result.success(null)
                }
                "publishChannels" -> {
                    @Suppress("UNCHECKED_CAST")
                    val channels = call.argument<List<Map<String, Any?>>>("channels")
                        ?: emptyList()
                    channelPublisher.publishChannels(channels)
                    result.success(null)
                }
                "clearChannels" -> {
                    channelPublisher.clearChannels()
                    result.success(null)
                }
                "getInitialDeepLink" -> {
                    result.success(pendingDeepLink)
                    pendingDeepLink = null
                }
                "schedulePeriodic" -> {
                    WatchNextWorker.schedule(applicationContext)
                    result.success(null)
                }
                "cancelPeriodic" -> {
                    WatchNextWorker.cancel(applicationContext)
                    result.success(null)
                }
                "runRefreshNow" -> {
                    WatchNextWorker.runNow(applicationContext)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // Shared with iOS: Dart drives the periodic auto-download check
        // through this channel; the worker answers on the same one.
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            AutoDownloadWorker.REFRESH_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "configure" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    val wifiOnly = call.argument<Boolean>("wifiOnly") ?: false
                    if (enabled && !isTelevision(applicationContext)) {
                        AutoDownloadWorker.schedule(applicationContext, wifiOnly)
                    } else {
                        AutoDownloadWorker.cancel(applicationContext)
                    }
                    result.success(null)
                }
                "refreshStatus" ->
                    result.success(AutoDownloadWorker.refreshStatus(applicationContext))
                else -> result.notImplemented()
            }
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(
                pipReceiver,
                IntentFilter(ACTION_PLAY_PAUSE),
                Context.RECEIVER_EXPORTED,
            )
        } else {
            @Suppress("UnspecifiedRegisterReceiverFlag")
            registerReceiver(pipReceiver, IntentFilter(ACTION_PLAY_PAUSE))
        }

        val screenFilter = IntentFilter().apply {
            addAction(Intent.ACTION_SCREEN_OFF)
            addAction(Intent.ACTION_SCREEN_ON)
            addAction(Intent.ACTION_USER_PRESENT)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(screenReceiver, screenFilter, Context.RECEIVER_EXPORTED)
        } else {
            @Suppress("UnspecifiedRegisterReceiverFlag")
            registerReceiver(screenReceiver, screenFilter)
        }
    }

    // Native libretro sessions are checked first and own the pad end-to-end:
    // no binder IPC, no boxing, no Dart channel crossing per event (see
    // NativePadInput). Everything else -- home screen navigation and
    // EmulatorJS's WebView, which owns key focus but can't reliably read the
    // Gamepad API -- goes through GameInputRouter, captured here at the top
    // of the dispatch chain before any view sees it.
    override fun dispatchKeyEvent(rawEvent: KeyEvent): Boolean {
        // Remapped before the game paths too, so the remote's OK is A in games.
        val event = RemoteOkKeyPolicy.remap(rawEvent, remapsRemoteOk())
        val pad = nativePad
        if (pad != null && pad.active && pad.onKey(event)) return true
        if (gameInputRouter.onKeyEvent(event)) return true
        // A native session decides for itself what a pad button does, so the
        // gate waits for it to finish.
        if (pad?.active != true && gameInputRouter.blocksNavigation(event)) return true
        // keyHandler is the gamepads_android plugin's registration
        // (GamepadsCompatibleActivity.registerKeyEventHandler), which forwards
        // to the xyz.luan/gamepads channel's Gamepads.normalizedEvents stream.
        // Verified before deleting the call: nothing in this app subscribes to
        // that stream on Android -- GamepadNavigationScope.isSupported and
        // native_game_player_screen's _readsGamepadsInDart both exclude
        // Android (that path is Windows/Linux only; Android reads pad buttons
        // as real key events here and the stick via registerMotionEventHandler
        // below, whose return value IS consulted). Its own return value was
        // already discarded unconditionally, so invoking it per key event was
        // pure dead work. The registration method itself stays: the plugin
        // casts this Activity to GamepadsCompatibleActivity and calls it
        // unconditionally, so the interface member must remain implemented.
        return super.dispatchKeyEvent(ModifierScanCodePolicy.forFlutter(event))
    }

    override fun dispatchGenericMotionEvent(event: MotionEvent): Boolean {
        val pad = nativePad
        if (pad != null && pad.active && pad.onMotion(event)) return true
        if (gameInputRouter.onMotionEvent(event)) return true
        if (motionHandler?.invoke(event) == true) {
            return true
        }
        return super.dispatchGenericMotionEvent(event)
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (!hasFocus) nativePad?.releaseHeldInput()
    }

    override fun onPause() {
        // Both before super, and both required. releaseHeldInput drops buttons
        // physically held as the app goes away, so they cannot fire on resume.
        // onHostPause pauses the core and drops the surface while the consumer
        // is still alive, rather than after it has gone away - see
        // LibretroBridge.onHostPause.
        nativePad?.releaseHeldInput()
        libretroBridge?.onHostPause()
        super.onPause()
    }

    // The axis is "h" or "v" so Dart can tell which one a "none" recentre came
    // from. Without it, releasing a diagonal is ambiguous.
    private fun sendGamepadNavigate(axis: String, direction: String) {
        runOnUiThread {
            gamepadChannel?.invokeMethod(
                "onNavigate",
                mapOf("axis" to axis, "direction" to direction),
            )
        }
    }

    private fun sendGamepadButton(label: String, pressed: Boolean, device: Map<String, String>?) {
        runOnUiThread {
            gamepadChannel?.invokeMethod(
                "onButton",
                mapOf(
                    "label" to label,
                    "pressed" to pressed,
                    "device" to device,
                ),
            )
        }
    }

    private fun sendControllerMappingKey(keyCode: Int, device: Map<String, Any?>) {
        runOnUiThread {
            gamepadChannel?.invokeMethod(
                "onControllerMappingKey",
                mapOf(
                    "keyCode" to keyCode,
                    "device" to device,
                ),
            )
        }
    }

    private fun sendControllerDiagnosticsAxes(payload: Map<String, Any?>) {
        runOnUiThread {
            gamepadChannel?.invokeMethod("onControllerDiagnosticsAxes", payload)
        }
    }

    private fun sendControllerDiagnosticsButton(payload: Map<String, Any?>) {
        runOnUiThread {
            gamepadChannel?.invokeMethod("onControllerDiagnosticsButton", payload)
        }
    }

    private fun sendEmulatorKeyboardKey(keyCode: Int) {
        runOnUiThread {
            gamepadChannel?.invokeMethod("onKeyboard", mapOf("keyCode" to keyCode))
        }
    }

    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        // A dream or a call taking the foreground never reaches here, which
        // is what separates walking away from the screensaver coming on. PiP
        // keeps the player on screen, so that is not walking away either.
        if (!requestEnterPiPIfEligible()) {
            methodChannel?.invokeMethod("onUserLeftApp", null)
        }
    }

    override fun onPictureInPictureRequested(): Boolean {
        return requestEnterPiPIfEligible()
    }

    private fun requestEnterPiPIfEligible(): Boolean {
        val hasPiPFeature = packageManager.hasSystemFeature(
            android.content.pm.PackageManager.FEATURE_PICTURE_IN_PICTURE,
        )
        if (!pipEnabled) return false
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        if (!hasPiPFeature) return false
        if (isInPictureInPictureMode) return true
        if (isFinishing || isDestroyed) return false
        val result = enterPictureInPictureMode(buildPiPParams(true))
        return result
    }

    override fun onPictureInPictureModeChanged(
        isInPiP: Boolean,
        newConfig: Configuration,
    ) {
        super.onPictureInPictureModeChanged(isInPiP, newConfig)
        dispatchPiPMethod("onPiPChanged", isInPiP)

        dismissRunnable?.let {
            handler.removeCallbacks(it)
            dismissRunnable = null
        }

        if (!isInPiP) {
            val power = getSystemService(Context.POWER_SERVICE) as PowerManager
            if (!power.isInteractive) return

            dismissRunnable = Runnable {
                dispatchPiPMethod("onPiPAction", "dismissed")
                dismissRunnable = null
            }
            handler.postDelayed(dismissRunnable!!, DISMISS_DELAY_MS)
        }
    }

    override fun onResume() {
        super.onResume()
        // Re-attach the emulator's output surface on devices where Flutter's
        // SurfaceProducer callbacks never fire (API 24-28). A no-op everywhere
        // else - the bridge stands down as soon as it sees a real callback.
        libretroBridge?.onHostResume()
        if (isInPictureInPictureMode) return
        dismissRunnable?.let {
            handler.removeCallbacks(it)
            dismissRunnable = null
        }
    }

    private fun dispatchPiPMethod(method: String, argument: Any) {
        val channel = methodChannel
        if (channel != null) {
            channel.invokeMethod(method, argument)
            return
        }
        handler.post {
            methodChannel?.invokeMethod(method, argument)
        }
    }

    private fun buildPiPParams(isPlaying: Boolean): PictureInPictureParams {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            throw IllegalStateException("PiP requires API 26+")
        }

        val builder = PictureInPictureParams.Builder()
            .setAspectRatio(Rational(16, 9))

        val icon = if (isPlaying) {
            Icon.createWithResource(this, android.R.drawable.ic_media_pause)
        } else {
            Icon.createWithResource(this, android.R.drawable.ic_media_play)
        }
        val label = if (isPlaying) "Pause" else "Play"
        val intent = PendingIntent.getBroadcast(
            this,
            0,
            Intent(ACTION_PLAY_PAUSE).apply { setPackage(packageName) },
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val action = RemoteAction(icon, label, label, intent)
        builder.setActions(listOf(action))

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            builder.setAutoEnterEnabled(pipEnabled)
            builder.setSeamlessResizeEnabled(true)
        }

        return builder.build()
    }

    override fun onTrimMemory(level: Int) {
        // Hiding the UI isn't memory pressure. Passing it on would drop
        // Flutter's image and GPU caches on every trip to the background,
        // to be rebuilt on return. Real pressure levels still go through.
        if (level == ComponentCallbacks2.TRIM_MEMORY_UI_HIDDEN) return
        super.onTrimMemory(level)
    }

    override fun onDestroy() {
        discoveryMulticastLock?.let { if (it.isHeld) it.release() }
        val shouldTerminateProcess = isFinishing && !isChangingConfigurations
        // Process-wide InputManager registration: without this the listener
        // keeps this Activity alive across every recreation.
        gameInputManager?.unregisterInputDeviceListener(gameInputDeviceListener)
        // A native game may still be running. When the process also dies below
        // this is redundant but harmless; when it doesn't - e.g. the system
        // destroys this stopped activity to reclaim memory while a foreground
        // service (AudioService) keeps the process alive.
        // Without it they leak into the next activity instance.
        // stop() is idempotent, so calling it here even when nothing is loaded,
        // or when killProcess() runs moments later, is safe.
        libretroBridge?.stop()
        // After stop(), so its onActiveChanged(false) can still reach
        // setActive(false) on a live pad.
        nativePad?.dispose()
        nativePad = null
        dismissRunnable?.let { handler.removeCallbacks(it) }
        pendingCastTimeout?.let { handler.removeCallbacks(it) }
        val sessionManager = runCatching { castContext()?.sessionManager }.getOrNull()
        pendingCastListener?.let { listener ->
            sessionManager?.removeSessionManagerListener(listener, CastSession::class.java)
        }
        castStatusListener?.let { listener ->
            sessionManager?.removeSessionManagerListener(listener, CastSession::class.java)
        }
        unregisterCastMediaCallback()
        stopGoogleCastDiscovery()
        MediaRouter.getInstance(this).removeCallback(castRouteKeepAlive)
        try { unregisterReceiver(pipReceiver) } catch (_: Exception) {}
        try { unregisterReceiver(screenReceiver) } catch (_: Exception) {}
        castChannel?.setMethodCallHandler(null)
        castEventsChannel?.setStreamHandler(null)
        unregisterAudioDeviceCallback()
        audioCapsEventsChannel?.setStreamHandler(null)
        // DisplayManagerGlobal holds registrations process wide, so without
        // this the listener keeps this Activity alive across every recreation.
        unregisterDisplayListener()
        displayCapsEventsChannel?.setStreamHandler(null)
        dlnaController?.onDestroy()
        dlnaChannel?.setMethodCallHandler(null)
        dlnaEventsChannel?.setStreamHandler(null)
        externalPlayerChannel?.setMethodCallHandler(null)
        gamepadChannel?.setMethodCallHandler(null)
        watchNextChannel?.setMethodCallHandler(null)
        externalPlayerPendingResult?.error(
            "ACTIVITY_DESTROYED",
            "Main activity was destroyed before external playback returned.",
            null,
        )
        externalPlayerPendingResult = null
        super.onDestroy()

        if (shouldTerminateProcess) {
            // Recents-close can destroy activity while native callbacks from the old
            // engine lifetime are still in flight. Terminating this process prevents
            // a new engine from attaching to stale native callback state.
            Process.killProcess(Process.myPid())
        }
    }

    private fun discoverGoogleCastTargets(): List<Map<String, Any>> {
        val selector = castRouteSelector()
        val mediaRouter = MediaRouter.getInstance(this)
        val routes = dedupedCastRoutes(mediaRouter.routes, selector)

        return routes.map { route ->
            mapOf(
                "id" to route.id,
                "title" to route.name,
                "subtitle" to (route.description?.toString() ?: "Google Cast"),
            )
        }
    }

    private fun castRouteSelector(): MediaRouteSelector =
        MediaRouteSelector.Builder()
            .addControlCategory(
                CastMediaControlIntent.categoryForCast(
                    CastMediaControlIntent.DEFAULT_MEDIA_RECEIVER_APPLICATION_ID,
                ),
            )
            .build()

    // MediaRouter only actively scans for Cast devices while a callback with an
    // active-scan flag is registered; reading routes without one returns a stale
    // (often empty) list. Register an active-scan callback while the picker is
    // open and emit each matching route as a `deviceFound` event.
    private fun startGoogleCastDiscovery() {
        runOnUiThread {
            val mediaRouter = MediaRouter.getInstance(this)
            val selector = castRouteSelector()
            // The picker's scan ends when it closes, and without a callback left
            // behind the picked route is gone before the cast starts.
            mediaRouter.addCallback(
                selector,
                castRouteKeepAlive,
                MediaRouter.CALLBACK_FLAG_REQUEST_DISCOVERY,
            )
            emittedCastReceivers.clear()
            if (castDiscoveryCallback == null) {
                val callback = object : MediaRouter.Callback() {
                    override fun onRouteAdded(router: MediaRouter, route: MediaRouter.RouteInfo) {
                        emitCastRouteFound(route, selector)
                    }

                    override fun onRouteChanged(router: MediaRouter, route: MediaRouter.RouteInfo) {
                        emitCastRouteFound(route, selector)
                    }
                }
                castDiscoveryCallback = callback
                mediaRouter.addCallback(
                    selector,
                    callback,
                    MediaRouter.CALLBACK_FLAG_PERFORM_ACTIVE_SCAN,
                )
            }
            dedupedCastRoutes(mediaRouter.routes, selector).forEach {
                emitCastRouteFound(it, selector)
            }
        }
    }

    private fun stopGoogleCastDiscovery() {
        runOnUiThread {
            val callback = castDiscoveryCallback ?: return@runOnUiThread
            MediaRouter.getInstance(this).removeCallback(callback)
            castDiscoveryCallback = null
            emittedCastReceivers.clear()
        }
    }

    // Route ids carry the publishing provider ahead of a colon and the receiver
    // after it, so the receiver alone is what tells two devices apart.
    private fun castReceiverKey(routeId: String): String =
        routeId.substringAfterLast(':', routeId)

    // Filtering before the dedupe matters: distinctBy keeps whichever route it
    // meets first, so a route that fails the selector would otherwise take the
    // slot for a receiver and leave the matching one unlisted.
    private fun dedupedCastRoutes(
        routes: List<MediaRouter.RouteInfo>,
        selector: MediaRouteSelector,
    ): List<MediaRouter.RouteInfo> = routes
        .filter { it.isEnabled && it.matchesSelector(selector) }
        .distinctBy { castReceiverKey(it.id) }

    private fun emitCastRouteFound(route: MediaRouter.RouteInfo, selector: MediaRouteSelector) {
        if (!route.isEnabled || !route.matchesSelector(selector)) return
        if (!emittedCastReceivers.add(castReceiverKey(route.id))) return
        castEventsSink?.success(
            mapOf(
                "kind" to "googleCast",
                "state" to "deviceFound",
                "id" to route.id,
                "title" to route.name,
                "subtitle" to (route.description?.toString() ?: "Google Cast"),
            ),
        )
    }

    private fun startGoogleCastSession(args: Map<*, *>, result: MethodChannel.Result) {
        val targetId = args["targetId"] as? String
        val streamUrl = args["streamUrl"] as? String
        val contentType = args["contentType"] as? String
        val title = args["title"] as? String ?: "Moonfin"
        val subtitle = args["subtitle"] as? String
        val posterUrl = args["posterUrl"] as? String
        val queueItems = parseQueueItems(args["queueItems"])
        val startTicks = (args["startPositionTicks"] as? Number)?.toLong()

        if (targetId.isNullOrEmpty() || streamUrl.isNullOrEmpty()) {
            result.error("BAD_ARGS", "Missing targetId or streamUrl", null)
            return
        }

        emitGoogleCastEvent("connecting")

        val mediaRouter = MediaRouter.getInstance(this)
        val route = mediaRouter.routes.firstOrNull { it.id == targetId }
        if (route == null) {
            result.error("NOT_FOUND", "Google Cast route not found", null)
            return
        }

        val castContext = try {
            startCast()
        } catch (t: Throwable) {
            result.error("CAST_INIT_FAILED", t.message, null)
            return
        }

        val sessionManager = castContext.sessionManager
        val currentSession = sessionManager.currentCastSession
        if (currentSession != null) {
            loadOnCastSession(
                session = currentSession,
                streamUrl = streamUrl,
                contentType = contentType,
                title = title,
                subtitle = subtitle,
                posterUrl = posterUrl,
                queueItems = queueItems,
                startTicks = startTicks,
                result = result,
            )
            return
        }

        pendingCastTimeout?.let { handler.removeCallbacks(it) }
        pendingCastListener?.let { listener ->
            sessionManager.removeSessionManagerListener(listener, CastSession::class.java)
        }

        val listener = object : SessionManagerListener<CastSession> {
            override fun onSessionStarted(session: CastSession, sessionId: String) {
                cleanupPendingCast(sessionManager, this)
                loadOnCastSession(session, streamUrl, contentType, title, subtitle, posterUrl, queueItems, startTicks, result)
            }

            override fun onSessionResumed(session: CastSession, wasSuspended: Boolean) {
                cleanupPendingCast(sessionManager, this)
                loadOnCastSession(session, streamUrl, contentType, title, subtitle, posterUrl, queueItems, startTicks, result)
            }

            override fun onSessionStartFailed(session: CastSession, error: Int) {
                cleanupPendingCast(sessionManager, this)
                result.error("CAST_START_FAILED", "Failed to start cast session: $error", null)
            }

            override fun onSessionEnded(session: CastSession, error: Int) {}
            override fun onSessionEnding(session: CastSession) {}
            override fun onSessionResumeFailed(session: CastSession, error: Int) {}
            override fun onSessionResuming(session: CastSession, sessionId: String) {}
            override fun onSessionStarting(session: CastSession) {}
            override fun onSessionSuspended(session: CastSession, reason: Int) {}
        }

        pendingCastListener = listener
        sessionManager.addSessionManagerListener(listener, CastSession::class.java)

        pendingCastTimeout = Runnable {
            cleanupPendingCast(sessionManager, listener)
            emitGoogleCastEvent("error", "Timed out waiting for cast session")
            result.error("CAST_TIMEOUT", "Timed out waiting for cast session", null)
        }.also { handler.postDelayed(it, 15000L) }

        mediaRouter.selectRoute(route)
    }

    private fun cleanupPendingCast(
        sessionManager: com.google.android.gms.cast.framework.SessionManager,
        listener: SessionManagerListener<CastSession>,
    ) {
        pendingCastTimeout?.let { handler.removeCallbacks(it) }
        pendingCastTimeout = null
        sessionManager.removeSessionManagerListener(listener, CastSession::class.java)
        pendingCastListener = null
    }

    private fun loadOnCastSession(
        session: CastSession,
        streamUrl: String,
        contentType: String?,
        title: String,
        subtitle: String?,
        posterUrl: String?,
        queueItems: List<Map<String, Any>>,
        startTicks: Long?,
        result: MethodChannel.Result,
    ) {
        val remoteClient = session.remoteMediaClient
        if (remoteClient == null) {
            result.error("NO_REMOTE_CLIENT", "No cast remote media client", null)
            return
        }

        castErrorReported = false
        val startMs = startTicks?.div(10000L) ?: 0L
        val effectiveQueueItems = if (queueItems.isEmpty()) {
            listOf(
                mapOf(
                    "streamUrl" to streamUrl,
                    "contentType" to (contentType ?: ""),
                    "title" to title,
                    "subtitle" to (subtitle ?: ""),
                    "posterUrl" to (posterUrl ?: ""),
                ),
            )
        } else {
            queueItems
        }

        if (effectiveQueueItems.size > 1) {
            val castQueueItems = effectiveQueueItems.mapNotNull { entry ->
                buildQueueItem(
                    streamUrl = entry["streamUrl"] as? String,
                    contentType = entry["contentType"] as? String,
                    title = entry["title"] as? String,
                    subtitle = entry["subtitle"] as? String,
                    posterUrl = entry["posterUrl"] as? String,
                )
            }
            if (castQueueItems.isEmpty()) {
                result.error("BAD_ARGS", "Queue items are invalid", null)
                return
            }

            val queueData = MediaQueueData.Builder()
                .setItems(castQueueItems)
                .setStartIndex(0)
                .build()

            val loadRequest = MediaLoadRequestData.Builder()
                .setQueueData(queueData)
                .setAutoplay(true)
                .setCurrentTime(startMs)
                .build()

            watchCastLoadResult(remoteClient.load(loadRequest))
        } else {
            val single = effectiveQueueItems.first()
            val mediaInfo = buildMediaInfo(
                streamUrl = single["streamUrl"] as? String ?: streamUrl,
                contentType = single["contentType"] as? String ?: contentType,
                title = single["title"] as? String ?: title,
                subtitle = single["subtitle"] as? String ?: subtitle,
                posterUrl = single["posterUrl"] as? String ?: posterUrl,
            )
            val loadRequest = MediaLoadRequestData.Builder()
                .setMediaInfo(mediaInfo)
                .setAutoplay(true)
                .setCurrentTime(startMs)
                .build()
            watchCastLoadResult(remoteClient.load(loadRequest))
        }

        registerCastMediaListeners(remoteClient)
        emitCurrentGoogleCastStatus(remoteClient)
        result.success(null)
    }

    // The Flutter result already reported success when the load was issued,
    // so a rejected load can only reach the user through an error event.
    private fun watchCastLoadResult(
        pending: PendingResult<RemoteMediaClient.MediaChannelResult>,
    ) {
        pending.setResultCallback { mediaResult ->
            if (!mediaResult.status.isSuccess) {
                emitCastPlaybackError(
                    "Receiver rejected the media (status ${mediaResult.status.statusCode})",
                )
            }
        }
    }

    // A failed receiver keeps repeating the same status, so only the first
    // report is worth showing until the next load.
    private fun emitCastPlaybackError(message: String) {
        if (castErrorReported) return
        castErrorReported = true
        emitGoogleCastEvent("error", message)
    }

    private fun parseQueueItems(raw: Any?): List<Map<String, Any>> {
        val entries = raw as? List<*> ?: return emptyList()
        return entries.mapNotNull { entry ->
            val map = entry as? Map<*, *> ?: return@mapNotNull null
            val streamUrl = map["streamUrl"] as? String ?: return@mapNotNull null
            val title = map["title"] as? String ?: "Moonfin"
            buildMap<String, Any> {
                put("streamUrl", streamUrl)
                put("title", title)
                (map["contentType"] as? String)?.let { put("contentType", it) }
                (map["subtitle"] as? String)?.let { put("subtitle", it) }
                (map["posterUrl"] as? String)?.let { put("posterUrl", it) }
            }
        }
    }

    private fun buildMediaInfo(
        streamUrl: String,
        contentType: String?,
        title: String,
        subtitle: String?,
        posterUrl: String?,
    ): MediaInfo {
        val metadata = MediaMetadata(MediaMetadata.MEDIA_TYPE_MOVIE).apply {
            putString(MediaMetadata.KEY_TITLE, title)
            if (!subtitle.isNullOrBlank()) {
                putString(MediaMetadata.KEY_SUBTITLE, subtitle)
            }
            if (!posterUrl.isNullOrBlank()) {
                runCatching {
                    addImage(WebImage(Uri.parse(posterUrl)))
                }
            }
        }

        return MediaInfo.Builder(streamUrl)
            .setStreamType(MediaInfo.STREAM_TYPE_BUFFERED)
            .setContentType(contentType?.takeIf { it.isNotBlank() } ?: "video/mp4")
            .setMetadata(metadata)
            .build()
    }

    private fun buildQueueItem(
        streamUrl: String?,
        contentType: String?,
        title: String?,
        subtitle: String?,
        posterUrl: String?,
    ): MediaQueueItem? {
        val url = streamUrl ?: return null
        val mediaInfo = buildMediaInfo(
            streamUrl = url,
            contentType = contentType,
            title = title ?: "Moonfin",
            subtitle = subtitle,
            posterUrl = posterUrl,
        )
        return MediaQueueItem.Builder(mediaInfo).build()
    }

    private fun withRemoteMediaClient(
        result: MethodChannel.Result,
        action: (com.google.android.gms.cast.framework.media.RemoteMediaClient) -> Unit,
    ) {
        val session = getCurrentCastSession()
        if (session == null) {
            result.error("NO_CAST_SESSION", "No active Google Cast session", null)
            return
        }

        val remoteClient = session.remoteMediaClient
        if (remoteClient == null) {
            result.error("NO_REMOTE_CLIENT", "No cast remote media client", null)
            return
        }

        action(remoteClient)
    }

    private fun registerCastStatusListener() {
        val sessionManager = runCatching { castContext()?.sessionManager }.getOrNull()
            ?: return

        castStatusListener?.let { listener ->
            sessionManager.removeSessionManagerListener(listener, CastSession::class.java)
        }

        val listener = object : SessionManagerListener<CastSession> {
            override fun onSessionStarted(session: CastSession, sessionId: String) {
                castWasActive = true
                registerCastMediaListeners(session.remoteMediaClient)
                emitCurrentGoogleCastStatus(session.remoteMediaClient)
                emitGoogleCastEvent("connected")
            }

            override fun onSessionResumed(session: CastSession, wasSuspended: Boolean) {
                castWasActive = true
                registerCastMediaListeners(session.remoteMediaClient)
                emitCurrentGoogleCastStatus(session.remoteMediaClient)
                emitGoogleCastEvent("connected")
            }

            override fun onSessionEnded(session: CastSession, error: Int) {
                castWasActive = false
                unregisterCastMediaCallback()
                emitGoogleCastEvent("disconnected")
            }

            override fun onSessionSuspended(session: CastSession, reason: Int) {
                unregisterCastMediaCallback()
                emitGoogleCastEvent("disconnected")
            }

            override fun onSessionStartFailed(session: CastSession, error: Int) {
                emitGoogleCastEvent("error", "Failed to start cast session: $error")
            }

            // The SDK tries to resume the last session on launch, and failing that
            // just means there's nothing left to rejoin.
            override fun onSessionResumeFailed(session: CastSession, error: Int) {
                castWasActive = false
                emitGoogleCastEvent("disconnected")
            }

            override fun onSessionEnding(session: CastSession) {}
            override fun onSessionResuming(session: CastSession, sessionId: String) {}
            override fun onSessionStarting(session: CastSession) {}
        }

        castStatusListener = listener
        sessionManager.addSessionManagerListener(listener, CastSession::class.java)
    }

    private fun emitGoogleCastEvent(state: String, message: String? = null, positionTicks: Long? = null) {
        val payload = mutableMapOf<String, Any>(
            "kind" to "googleCast",
            "state" to state,
        )
        if (!message.isNullOrBlank()) {
            payload["message"] = message
        }
        if (positionTicks != null && positionTicks > 0L) {
            payload["positionTicks"] = positionTicks
        }
        runOnUiThread {
            castEventsSink?.success(payload)
        }
    }

    private fun registerCastMediaListeners(remoteClient: RemoteMediaClient?) {
        if (remoteClient == null) return
        unregisterCastMediaCallback()

        val listener = object : RemoteMediaClient.Listener {
            override fun onStatusUpdated() {
                emitCurrentGoogleCastStatus(remoteClient)
            }

            override fun onMetadataUpdated() {}
            override fun onQueueStatusUpdated() {
                emitCurrentGoogleCastStatus(remoteClient)
            }
            override fun onPreloadStatusUpdated() {}
            override fun onSendingRemoteMediaRequest() {}
            override fun onAdBreakStatusUpdated() {}
        }

        val progressListener = RemoteMediaClient.ProgressListener { progressMs, _ ->
            val status = remoteClient.mediaStatus ?: return@ProgressListener
            val state = when (status.playerState) {
                MediaStatus.PLAYER_STATE_PLAYING -> "playing"
                MediaStatus.PLAYER_STATE_PAUSED -> "paused"
                MediaStatus.PLAYER_STATE_BUFFERING -> "buffering"
                MediaStatus.PLAYER_STATE_IDLE -> "idle"
                else -> return@ProgressListener
            }
            val ticks = if (progressMs > 0) progressMs * 10000L else 0L
            emitGoogleCastEvent(state, positionTicks = ticks)
        }

        castMediaListener = listener
        castProgressListener = progressListener
        remoteClient.addListener(listener)
        remoteClient.addProgressListener(progressListener, 1000)
    }

    private fun unregisterCastMediaCallback() {
        val remoteClient = getCurrentCastSession()?.remoteMediaClient
        castMediaListener?.let { listener ->
            remoteClient?.removeListener(listener)
        }
        castProgressListener?.let { listener ->
            remoteClient?.removeProgressListener(listener)
        }
        castMediaListener = null
        castProgressListener = null
    }

    private fun emitCurrentGoogleCastStatus(remoteClient: RemoteMediaClient? = getCurrentCastSession()?.remoteMediaClient) {
        val client = remoteClient ?: return
        val status = client.mediaStatus ?: return
        // Without the reason an errored idle looks like an ordinary one and the
        // failure never reaches the app.
        if (status.playerState == MediaStatus.PLAYER_STATE_IDLE &&
            status.idleReason == MediaStatus.IDLE_REASON_ERROR
        ) {
            emitCastPlaybackError("Receiver failed to play the media")
        }
        val state = when (status.playerState) {
            MediaStatus.PLAYER_STATE_PLAYING -> "playing"
            MediaStatus.PLAYER_STATE_PAUSED -> "paused"
            MediaStatus.PLAYER_STATE_BUFFERING -> "buffering"
            MediaStatus.PLAYER_STATE_IDLE -> "idle"
            else -> return
        }
        val positionMs = client.approximateStreamPosition
        val ticks = if (positionMs > 0) positionMs * 10000L else 0L
        emitGoogleCastEvent(state, positionTicks = ticks)
    }

    private fun listExternalPlayerApps(): List<Map<String, Any>> {
        val queryIntent = Intent(Intent.ACTION_VIEW).apply {
            setDataAndType(Uri.parse(EXTERNAL_PLAYER_SAMPLE_URL), "video/*")
        }
        val activities = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            packageManager.queryIntentActivities(
                queryIntent,
                android.content.pm.PackageManager.ResolveInfoFlags.of(
                    android.content.pm.PackageManager.MATCH_DEFAULT_ONLY.toLong(),
                ),
            )
        } else {
            @Suppress("DEPRECATION")
            packageManager.queryIntentActivities(
                queryIntent,
                android.content.pm.PackageManager.MATCH_DEFAULT_ONLY,
            )
        }

        return activities
            .mapNotNull { info ->
                val packageName = info.activityInfo?.packageName ?: return@mapNotNull null
                if (packageName == this.packageName) {
                    return@mapNotNull null
                }
                if (info.priority < 0) {
                    return@mapNotNull null
                }
                val categoryMatch = info.match and IntentFilter.MATCH_CATEGORY_MASK
                if (categoryMatch < IntentFilter.MATCH_CATEGORY_TYPE) {
                    return@mapNotNull null
                }
                if (!hasExplicitVideoMimeType(info.filter)) {
                    return@mapNotNull null
                }
                var activityName = info.activityInfo?.name ?: return@mapNotNull null
                if (activityName.startsWith(".")) {
                    activityName = "$packageName$activityName"
                }
                val component = "$packageName/$activityName"
                val label = info.loadLabel(packageManager)?.toString()?.takeIf { it.isNotBlank() }
                    ?: activityName
                val entry = mutableMapOf<String, Any>(
                    "component" to component,
                    "packageName" to packageName,
                    "activityName" to activityName,
                    "label" to label,
                )
                iconToPngBytes(info.loadIcon(packageManager))?.let { iconBytes ->
                    entry["iconPngBytes"] = iconBytes
                }
                entry
            }
            .distinctBy { it["component"] }
                .sortedBy { (it["label"] as? String)?.lowercase() ?: "" }
    }

    private fun hasExplicitVideoMimeType(filter: IntentFilter?): Boolean {
        if (filter == null) {
            return true
        }

        val typeCount = filter.countDataTypes()
        if (typeCount <= 0) {
            return true
        }

        var hasVideoType = false
        for (index in 0 until typeCount) {
            val mimeType = filter.getDataType(index)?.lowercase() ?: continue
            if (mimeType == "*/*") {
                continue
            }
            if (mimeType == "video/*" || mimeType.startsWith("video/")) {
                hasVideoType = true
                break
            }
        }

        return hasVideoType
    }

    private fun launchExternalPlayer(args: Map<*, *>, result: MethodChannel.Result) {
        val launchIntent = createExternalPlayerIntent(args, requireComponent = true)
        if (launchIntent == null) {
            result.error("BAD_ARGS", "Missing or invalid external player launch arguments.", null)
            return
        }

        if (launchIntent.resolveActivity(packageManager) == null) {
            result.error("PLAYER_NOT_FOUND", "Selected external player is unavailable.", null)
            return
        }

        startExternalPlayer(launchIntent, args, result)
    }

    private fun chooseAndLaunchExternalPlayer(args: Map<*, *>, result: MethodChannel.Result) {
        val baseIntent = createExternalPlayerIntent(args, requireComponent = false)
        if (baseIntent == null) {
            result.error("BAD_ARGS", "Missing or invalid external player launch arguments.", null)
            return
        }

        val hasTarget = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            packageManager.queryIntentActivities(
                baseIntent,
                android.content.pm.PackageManager.ResolveInfoFlags.of(
                    android.content.pm.PackageManager.MATCH_DEFAULT_ONLY.toLong(),
                ),
            ).isNotEmpty()
        } else {
            @Suppress("DEPRECATION")
            packageManager.queryIntentActivities(
                baseIntent,
                android.content.pm.PackageManager.MATCH_DEFAULT_ONLY,
            ).isNotEmpty()
        }
        if (!hasTarget) {
            result.error("PLAYER_NOT_FOUND", "No compatible external player was found.", null)
            return
        }

        val chooserIntent = Intent.createChooser(baseIntent, EXTERNAL_PLAYER_CHOOSER_TITLE)
        startExternalPlayer(chooserIntent, args, result)
    }

    // A player that relaunches itself, as VLC does for a live stream, answers
    // a waiting proxy at once and brings Moonfin back over it. A detached
    // launch runs in its own task instead and the app waits for the viewer
    // to come back.
    private fun startExternalPlayer(
        intent: Intent,
        args: Map<*, *>,
        result: MethodChannel.Result,
    ) {
        if (args["detached"] != true) {
            startExternalPlayerProxy(intent, result)
            return
        }
        try {
            startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
            result.success(
                mapOf(
                    "completed" to false,
                    "hasError" to false,
                    "resultCode" to Activity.RESULT_OK,
                ),
            )
        } catch (error: ActivityNotFoundException) {
            result.error("PLAYER_NOT_FOUND", error.message, null)
        } catch (error: Exception) {
            result.error("LAUNCH_FAILED", error.message, null)
        }
    }

    private fun startExternalPlayerProxy(
        launchIntent: Intent,
        result: MethodChannel.Result,
    ) {
        if (externalPlayerPendingResult != null) {
            result.error(
                "IN_PROGRESS",
                "An external player launch is already in progress.",
                null,
            )
            return
        }

        externalPlayerPendingResult = result
        try {
            val proxyIntent = Intent(this, ExternalPlayerProxyActivity::class.java).apply {
                putExtra(EXTRA_EXTERNAL_PLAYER_LAUNCH_INTENT, launchIntent)
            }
            startActivityForResult(proxyIntent, EXTERNAL_PLAYER_PROXY_REQUEST_CODE)
        } catch (error: ActivityNotFoundException) {
            externalPlayerPendingResult = null
            result.error("PLAYER_NOT_FOUND", error.message, null)
        } catch (error: Exception) {
            externalPlayerPendingResult = null
            result.error("LAUNCH_FAILED", error.message, null)
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == EXTERNAL_PLAYER_PROXY_REQUEST_CODE) {
            val pendingResult = externalPlayerPendingResult
            externalPlayerPendingResult = null
            pendingResult?.success(buildExternalPlayerResultPayload(data, resultCode))
            return
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    private fun externalPlayerUri(url: String): Uri? =
        if (url.startsWith("/")) DownloadFileProvider.uriFor(this, url) else Uri.parse(url)

    internal fun createExternalPlayerIntent(
        args: Map<*, *>,
        requireComponent: Boolean,
    ): Intent? {
        val url = (args["url"] as? String)?.trim().orEmpty()
        if (url.isEmpty()) return null
        val mediaUri = externalPlayerUri(url) ?: return null
        val isDownload = mediaUri.scheme == ContentResolver.SCHEME_CONTENT

        val componentRaw = (args["component"] as? String)?.trim().orEmpty()
        val component = splitComponent(componentRaw)
        if (requireComponent && component == null) {
            return null
        }

        val mimeType = (args["mimeType"] as? String)?.trim().takeUnless { it.isNullOrEmpty() }
            ?: "video/*"
        val title = (args["title"] as? String)?.trim().orEmpty()
        val fileName = (args["filename"] as? String)?.trim().orEmpty()
        val positionMs = (anyToLong(args["positionMs"]) ?: 0L).coerceAtLeast(0L)
        val positionInt = positionMs.coerceAtMost(Int.MAX_VALUE.toLong()).toInt()

        val intent = Intent(Intent.ACTION_VIEW).apply {
            setDataAndType(mediaUri, mimeType)
            if (component != null) {
                setClassName(component.first, component.second)
            }
            addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP)
            if (isDownload) addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)

            putExtra("position", positionInt)
            putExtra("return_result", true)
            putExtra("secure_uri", true)
            if (title.isNotEmpty()) {
                putExtra("title", title)
            }
            if (fileName.isNotEmpty()) {
                putExtra("filename", fileName)
            }

            putExtra("from_start", positionInt <= 0)

            putExtra("forcename", title)
            putExtra("startfrom", positionInt)
            putExtra("forceresume", false)
        }

        val headers = args["headers"] as? Map<*, *>
        if (headers != null) {
            val headerBundle = Bundle()
            for ((key, value) in headers.entries) {
                val headerKey = key as? String ?: continue
                val headerValue = value as? String ?: continue
                if (headerKey.isBlank() || headerValue.isBlank()) continue
                headerBundle.putString(headerKey, headerValue)
            }
            if (headerBundle.size() > 0) {
                intent.putExtra("headers", headerBundle)
            }
        }

        val subtitleEntries = args["subtitles"] as? List<*> ?: emptyList<Any>()
        if (subtitleEntries.isNotEmpty()) {
            val subtitleUris = ArrayList<Uri>()
            val subtitleNames = ArrayList<String>()
            val subtitleFiles = ArrayList<String>()

            for (entry in subtitleEntries) {
                val map = entry as? Map<*, *> ?: continue
                val subtitleUrl = (map["url"] as? String)?.trim().orEmpty()
                if (subtitleUrl.isEmpty()) continue

                val subtitleUri = externalPlayerUri(subtitleUrl) ?: continue
                // Players take this one as a file path, so it stays a plain path.
                if (subtitleUris.isEmpty()) intent.putExtra("subtitles_location", subtitleUrl)
                subtitleUris.add(subtitleUri)
                subtitleNames.add((map["name"] as? String)?.trim().orEmpty())
                subtitleFiles.add((map["language"] as? String)?.trim().orEmpty())
            }

            if (subtitleUris.isNotEmpty()) {
                intent.putExtra("subs", subtitleUris.toTypedArray())
                intent.putExtra("subs.name", subtitleNames.toTypedArray())
                intent.putExtra("subs.filename", subtitleFiles.toTypedArray())
                if (isDownload) {
                    // The read grant covers the clip data but not the extras.
                    intent.clipData = ClipData.newRawUri(null, subtitleUris.first()).apply {
                        subtitleUris.drop(1).forEach { addItem(ClipData.Item(it)) }
                    }
                }
            }
        }

        return intent
    }

    private fun splitComponent(raw: String): Pair<String, String>? {
        if (raw.isBlank()) return null
        val slash = raw.indexOf('/')
        if (slash <= 0 || slash >= raw.lastIndex) return null

        val packageName = raw.substring(0, slash).trim()
        var activityName = raw.substring(slash + 1).trim()
        if (packageName.isEmpty() || activityName.isEmpty()) return null
        if (activityName.startsWith(".")) {
            activityName = "$packageName$activityName"
        }
        return packageName to activityName
    }

    private fun iconToPngBytes(drawable: Drawable?): ByteArray? {
        if (drawable == null) return null
        val bitmap = if (drawable is BitmapDrawable && drawable.bitmap != null) {
            drawable.bitmap
        } else {
            val width = if (drawable.intrinsicWidth > 0) drawable.intrinsicWidth else 96
            val height = if (drawable.intrinsicHeight > 0) drawable.intrinsicHeight else 96
            val generated = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(generated)
            drawable.setBounds(0, 0, canvas.width, canvas.height)
            drawable.draw(canvas)
            generated
        }

        val stream = ByteArrayOutputStream()
        return try {
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, stream)
            stream.toByteArray()
        } catch (_: Exception) {
            null
        } finally {
            runCatching { stream.close() }
        }
    }

    private fun buildExternalPlayerResultPayload(
        data: Intent?,
        resultCode: Int,
    ): Map<String, Any> {
        val action = data?.action ?: ""
        val forwardedErrorCode = data?.getStringExtra(EXTRA_EXTERNAL_PLAYER_ERROR_CODE)
        val forwardedErrorMessage = data?.getStringExtra(EXTRA_EXTERNAL_PLAYER_ERROR_MESSAGE)

        if (!forwardedErrorCode.isNullOrBlank()) {
            val payload = mutableMapOf<String, Any>(
                "completed" to false,
                "hasError" to true,
                "resultCode" to resultCode,
                "errorCode" to forwardedErrorCode,
                "errorMessage" to (forwardedErrorMessage ?: "External player launch failed."),
            )
            if (action.isNotEmpty()) {
                payload["playerAction"] = action
            }
            return payload
        }

        val endPositionMs = extractExternalPlayerPositionMs(data)

        val playbackCompleted = when (action) {
            API_MX_RESULT_ID ->
                data?.extras?.getString(API_MX_RESULT_END_BY) == API_MX_RESULT_END_BY_PLAYBACK_COMPLETION
            API_MPV_RESULT_ID -> endPositionMs == null
            API_VIMU_RESULT_ID -> resultCode == API_VIMU_RESULT_PLAYBACK_COMPLETED
            else -> false
        }

        val hasError = when (action) {
            API_VIMU_RESULT_ID -> resultCode == API_VIMU_RESULT_ERROR
            else -> resultCode != Activity.RESULT_OK && !playbackCompleted
        }

        val payload = mutableMapOf<String, Any>(
            "completed" to playbackCompleted,
            "hasError" to hasError,
            "resultCode" to resultCode,
        )

        if (action.isNotEmpty()) {
            payload["playerAction"] = action
        }

        if (endPositionMs != null) {
            payload["endPositionMs"] = endPositionMs
        }

        if (hasError) {
            payload["errorCode"] = "EXTERNAL_PLAYER_ERROR"
            payload["errorMessage"] = "External player reported an error or was canceled."
        }

        return payload
    }

    private fun extractExternalPlayerPositionMs(data: Intent?): Long? {
        val extras = data?.extras ?: return null
        val keys = listOf(
            API_MX_RESULT_POSITION,
            API_VLC_RESULT_POSITION,
        )
        for (key in keys) {
            val raw = extras.get(key) ?: continue
            val value = anyToLong(raw)
            if (value != null && value >= 0L) {
                return value
            }
        }
        return null
    }

    private fun anyToLong(value: Any?): Long? {
        return when (value) {
            is Int -> value.toLong()
            is Long -> value
            is Short -> value.toLong()
            is Byte -> value.toLong()
            is Float -> value.toLong()
            is Double -> value.toLong()
            is String -> value.toLongOrNull()
            else -> null
        }
    }

    private fun getCurrentCastSession(): CastSession? {
        return runCatching { castContext()?.sessionManager?.currentCastSession }
            .getOrNull()
    }

    private fun castContext(): CastContext? =
        if (castSdkEnabled && castStarted) CastContext.getSharedInstance(this) else null

    private fun startCast(): CastContext {
        val context = CastContext.getSharedInstance(this)
        if (!castStarted) {
            castStarted = true
            registerCastStatusListener()
        }
        return context
    }

}
