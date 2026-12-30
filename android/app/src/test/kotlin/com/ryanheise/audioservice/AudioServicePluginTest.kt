package com.ryanheise.audioservice

import android.app.Application
import android.content.ComponentName
import android.os.Binder
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.FlutterJNI
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.StandardMethodCodec
import java.nio.ByteBuffer
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowLooper

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [25, 35], application = Application::class)
class AudioServicePluginTest {
    private class FakeJni : FlutterJNI() {
        override fun isAttached() = true

        override fun cleanupMessageData(messageData: Long) {}

        override fun dispatchEmptyPlatformMessage(channel: String, responseId: Int) {}

        override fun dispatchPlatformMessage(channel: String, message: ByteBuffer?, position: Int, responseId: Int) {}
    }

    private val app = RuntimeEnvironment.getApplication()
    private val jni = FakeJni()
    private lateinit var engine: FlutterEngine

    private fun connections(): Int {
        ShadowLooper.idleMainLooper()
        return shadowOf(app).boundServiceConnections.size
    }

    @Before
    fun startEngine() {
        shadowOf(app).setComponentNameAndServiceForBindService(
            ComponentName(app, AudioService::class.java),
            Binder().apply { attachInterface(null, "") },
        )
        engine = FlutterEngine(app, null, jni, null, false)
        engine.plugins.add(AudioServicePlugin())
        assertEquals("a new engine must not connect by itself", 0, connections())
    }

    @After
    fun stopEngine() {
        engine.plugins.remove(AudioServicePlugin::class.java)
        FlutterEngineCache.getInstance().clear()
        assertEquals(0, connections())
    }

    @Test
    fun `a media client connects the plugin to the service`() {
        FlutterEngineCache.getInstance().put(AudioServicePlugin.getFlutterEngineId(), engine)
        val service = Robolectric.setupService(AudioService::class.java)
        assertEquals(0, connections())

        service.onGetRoot("client", 1, null)

        assertEquals(1, connections())
    }

    @Test
    fun `Dart's configure call connects the plugin to the service`() {
        val config = mapOf(
            "androidNotificationClickStartsActivity" to true,
            "androidNotificationOngoing" to false,
            "androidResumeOnClick" to true,
            "androidShowNotificationBadge" to false,
            "androidStopForegroundOnPause" to true,
        )
        val call = StandardMethodCodec.INSTANCE.encodeMethodCall(MethodCall("configure", mapOf("config" to config)))
        call.flip()

        jni.handlePlatformMessage("com.ryanheise.audio_service.client.methods", call, 1, 0)

        assertEquals(1, connections())
    }
}
