plugins { java }
dependencies {
    testImplementation(platform("org.junit:junit-bom:5.14.4"))
    testImplementation("org.junit.jupiter:junit-jupiter")
    testImplementation("org.junit.platform:junit-platform-launcher")   // Discover.java drives the Launcher API
}
tasks.withType<JavaCompile>().configureEach { options.encoding = "UTF-8" }
// Shaped like JavaModulePlugin's deepTest: the `deep` tag, the test source set's classes and runtime class path, serial GC.
val deep by tasks.registering(Test::class) {
    testClassesDirs = sourceSets["test"].output.classesDirs
    classpath = sourceSets["test"].runtimeClasspath
    useJUnitPlatform { includeTags("deep") }
    jvmArgs("-XX:+UseSerialGC", "-XX:-UsePerfData")
    testLogging { events("failed"); exceptionFormat = org.gradle.api.tasks.testing.logging.TestExceptionFormat.FULL }
    // A probe's run may be judged on its XML alone: never up to date.
    outputs.upToDateWhen { false }
}
// The selection: the JUnit Platform's discovery on the task's classes, class path and tag filter (Discover.java, a reviewer's reading of F1).
val discover by tasks.registering(JavaExec::class) {
    dependsOn("testClasses")
    classpath = sourceSets["test"].runtimeClasspath
    mainClass.set("p.Discover")
    args(sourceSets["test"].output.classesDirs.files.joinToString(File.pathSeparator))
}
