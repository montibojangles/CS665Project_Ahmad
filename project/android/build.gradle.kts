// Top-level build file. Plugins are declared here and applied in :app.
plugins {
    alias(libs.plugins.android.application) apply false
    alias(libs.plugins.kotlin.android) apply false
    alias(libs.plugins.kotlin.compose) apply false
    alias(libs.plugins.ksp) apply false
}

/*
 * Android Studio 262 (2026.2.2) ships a Kotlin IDE plugin that requests
 * `prepareKotlinBuildScriptModel` from EVERY project during Gradle sync.
 * Kotlin 2.0.21 registers that task on the root project only, so sync dies
 * with "Task 'prepareKotlinBuildScriptModel' not found in project ':app'".
 * Nothing is wrong with the build: `gradlew assembleDebug` is unaffected,
 * and the task exists and succeeds at the root.
 *
 * A no-op task of that name in each subproject satisfies the request. The
 * guard is `tasks.names`, which does not realize tasks, inside afterEvaluate
 * so that a future Kotlin version registering the task itself wins instead
 * of colliding. Delete this block when Kotlin moves past 2.0.x.
 */
subprojects {
    afterEvaluate {
        if (!tasks.names.contains("prepareKotlinBuildScriptModel")) {
            tasks.register("prepareKotlinBuildScriptModel") {
                description = "No-op; satisfies Android Studio 262 Gradle sync."
            }
        }
    }
}
