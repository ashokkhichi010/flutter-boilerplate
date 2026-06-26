allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Workaround for plugins (e.g. isar_flutter_libs) missing namespace with AGP 8+
subprojects {
    pluginManager.withPlugin("com.android.library") {
        extensions.configure<com.android.build.gradle.LibraryExtension> {
            if (namespace.isNullOrBlank()) {
                val manifest = project.file("src/main/AndroidManifest.xml")
                if (manifest.exists()) {
                    val packageName = manifest.readText()
                        .substringAfter("package=\"")
                        .substringBefore("\"")
                    if (packageName.isNotBlank()) {
                        namespace = packageName
                    }
                }
            }

            val targetCompileSdk = 35
            if (compileSdk == null || compileSdk!! < targetCompileSdk) {
                compileSdk = targetCompileSdk
            }
        }
    }
}

// Legacy plugin build.gradle files can reset compileSdk after withPlugin (isar uses 30)
subprojects {
    afterEvaluate {
        extensions.findByType(com.android.build.gradle.LibraryExtension::class.java)?.let { ext ->
            val targetCompileSdk = 35
            if (ext.compileSdk == null || ext.compileSdk!! < targetCompileSdk) {
                ext.compileSdk = targetCompileSdk
            }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
