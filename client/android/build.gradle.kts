allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // Without Play Services, Play Services Cronet fails with "All available Cronet providers are disabled".
    // Leave cronetHttpNoPlay unset: it selects embedded Cronet directly and bypasses this substitution.
    // Refresh client/assets/licenses/cronet-LICENSE when updating Cronet.
    val embeddedCronet = "org.chromium.net:cronet-embedded:143.7445.0"
    configurations.configureEach {
        resolutionStrategy {
            dependencySubstitution {
                substitute(module("com.google.android.gms:play-services-cronet"))
                    .using(module(embeddedCronet))
            }
            eachDependency {
                if (requested.group == "org.chromium.net") {
                    useVersion(embeddedCronet.substringAfterLast(':'))
                }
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
