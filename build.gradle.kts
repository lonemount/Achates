// Root project: no code. Modules are included by settings.gradle.kts and use the achates.java-module plugin.
allprojects {
    group = "achates"
    version = providers.gradleProperty("version").get()
}
