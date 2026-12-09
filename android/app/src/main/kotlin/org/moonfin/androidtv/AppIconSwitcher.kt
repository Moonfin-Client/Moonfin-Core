package org.moonfin.androidtv

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * Dart sends the Apple icon names, so AppIcon-DeepSea is the AppIconDeepSea
 * alias and null is AppIconClassic.
 */
class AppIconSwitcher(private val context: Context) : MethodChannel.MethodCallHandler {

    companion object {
        const val CHANNEL = "moonfin/app_icon"
        private const val CLASSIC = "AppIconClassic"
    }

    private val packageManager = context.packageManager
    private val aliasPackage = AppIconSwitcher::class.java.name.substringBeforeLast('.')

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "current" -> result.success(iconName(launcherAliases(includeDisabled = false).firstOrNull()))
            "set" -> {
                val name = (call.arguments as String?)?.replace("-", "") ?: CLASSIC
                val target = ComponentName(context, "$aliasPackage.$name")
                val aliases = launcherAliases(includeDisabled = true)
                if (target !in aliases) {
                    result.error("unknown_icon", "No launcher alias for ${call.arguments}", null)
                    return
                }
                // Enable the new entry first so there's always one launcher entry.
                packageManager.setComponentEnabledSetting(
                    target,
                    PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                    PackageManager.DONT_KILL_APP,
                )
                for (alias in aliases) {
                    if (alias == target) continue
                    packageManager.setComponentEnabledSetting(
                        alias,
                        PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                        PackageManager.DONT_KILL_APP,
                    )
                }
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun launcherAliases(includeDisabled: Boolean): List<ComponentName> {
        val intent = Intent(Intent.ACTION_MAIN)
            .addCategory(Intent.CATEGORY_LAUNCHER)
            .setPackage(context.packageName)
        val flags = if (includeDisabled) PackageManager.MATCH_DISABLED_COMPONENTS else 0
        @Suppress("DEPRECATION")
        return packageManager.queryIntentActivities(intent, flags)
            .map { ComponentName(context.packageName, it.activityInfo.name) }
    }

    private fun iconName(alias: ComponentName?): String? {
        val simpleName = alias?.className?.substringAfterLast('.') ?: return null
        return if (simpleName == CLASSIC) null else "AppIcon-" + simpleName.removePrefix("AppIcon")
    }
}
