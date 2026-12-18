package id.papyrus.photobox.papyrusphotobox

import android.annotation.TargetApi
import android.app.ActivityManager
import android.app.ApplicationExitInfo
import android.content.Context
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "papyrusphotobox/app_exit")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getExitReasons" -> {
                        try {
                            result.success(exitReasons())
                        } catch (error: Exception) {
                            result.error("EXIT_INFO", error.message, null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    // Alasan proses aplikasi ini berhenti sebelumnya (Android 11+). Inilah satu-satunya cara mengetahui
    // "force close" karena kehabisan memori (LOW_MEMORY), crash native, atau ANR: aplikasi tidak sempat
    // melapor saat dimatikan sistem, jadi dibaca saat aplikasi dibuka lagi.
    private fun exitReasons(): List<Map<String, Any?>> {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) return emptyList()
        return exitReasonsApi30()
    }

    @TargetApi(Build.VERSION_CODES.R)
    private fun exitReasonsApi30(): List<Map<String, Any?>> {
        val manager = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        return manager.getHistoricalProcessExitReasons(packageName, 0, 10).map { info ->
            mapOf(
                "reason" to reasonName(info.reason),
                "description" to info.description,
                "timestamp" to info.timestamp,
                "pss_kb" to info.pss,
                "rss_kb" to info.rss,
                "importance" to info.importance,
                "status" to info.status,
            )
        }
    }

    @TargetApi(Build.VERSION_CODES.R)
    private fun reasonName(reason: Int): String = when (reason) {
        ApplicationExitInfo.REASON_EXIT_SELF -> "EXIT_SELF"
        ApplicationExitInfo.REASON_SIGNALED -> "SIGNALED"
        ApplicationExitInfo.REASON_LOW_MEMORY -> "LOW_MEMORY"
        ApplicationExitInfo.REASON_CRASH -> "CRASH"
        ApplicationExitInfo.REASON_CRASH_NATIVE -> "CRASH_NATIVE"
        ApplicationExitInfo.REASON_ANR -> "ANR"
        ApplicationExitInfo.REASON_INITIALIZATION_FAILURE -> "INITIALIZATION_FAILURE"
        ApplicationExitInfo.REASON_PERMISSION_CHANGE -> "PERMISSION_CHANGE"
        ApplicationExitInfo.REASON_EXCESSIVE_RESOURCE_USAGE -> "EXCESSIVE_RESOURCE_USAGE"
        ApplicationExitInfo.REASON_USER_REQUESTED -> "USER_REQUESTED"
        ApplicationExitInfo.REASON_USER_STOPPED -> "USER_STOPPED"
        ApplicationExitInfo.REASON_DEPENDENCY_DIED -> "DEPENDENCY_DIED"
        ApplicationExitInfo.REASON_OTHER -> "OTHER"
        else -> "UNKNOWN_$reason"
    }
}
