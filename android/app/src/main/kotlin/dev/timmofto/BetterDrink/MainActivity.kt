package dev.timmofto.BetterDrink

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.ContextCompat
import androidx.core.content.IntentCompat
import androidx.core.content.PackageManagerCompat
import androidx.core.content.UnusedAppRestrictionsConstants
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// FlutterFragmentActivity instead of FlutterActivity -- required by the
// health plugin's ActivityResultContract-based Health Connect permission
// request flow.
class MainActivity : FlutterFragmentActivity() {

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PERMISSIONS_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "sdkInt" -> result.success(Build.VERSION.SDK_INT)
                    "unusedAppRestrictionsStatus" -> unusedAppRestrictionsStatus(result)
                    "openUnusedAppRestrictionsSettings" ->
                        result.success(openUnusedAppRestrictionsSettings())
                    "openNotificationSettings" -> result.success(openNotificationSettings())
                    else -> result.notImplemented()
                }
            }
    }

    /**
     * Whether Android may pause the app when it isn't used for months
     * (hibernation on Android 12+, permission auto-reset on 11 and some
     * older devices): "enabled", "disabled" or "unavailable".
     */
    private fun unusedAppRestrictionsStatus(result: MethodChannel.Result) {
        val future = PackageManagerCompat.getUnusedAppRestrictionsStatus(this)
        future.addListener({
            val status = try {
                when (future.get()) {
                    UnusedAppRestrictionsConstants.DISABLED -> "disabled"
                    UnusedAppRestrictionsConstants.API_30_BACKPORT,
                    UnusedAppRestrictionsConstants.API_30,
                    UnusedAppRestrictionsConstants.API_31 -> "enabled"
                    else -> "unavailable" // ERROR or FEATURE_NOT_AVAILABLE
                }
            } catch (e: Exception) {
                "unavailable"
            }
            result.success(status)
        }, ContextCompat.getMainExecutor(this))
    }

    private fun openUnusedAppRestrictionsSettings(): Boolean = start(
        IntentCompat.createManageUnusedAppRestrictionsIntent(this, packageName)
    )

    /** The app's notification settings page, or its app info page as a fallback. */
    private fun openNotificationSettings(): Boolean {
        val notifications = Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
            .putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
        return start(notifications) || start(
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName"))
        )
    }

    private fun start(intent: Intent): Boolean = try {
        startActivity(intent)
        true
    } catch (e: ActivityNotFoundException) {
        false
    }

    companion object {
        const val PERMISSIONS_CHANNEL = "dev.timmofto.betterdrink/permissions"
    }
}
