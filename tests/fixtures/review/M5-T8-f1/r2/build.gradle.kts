// Reviewer step 0 of M5-T8-f1, round 2: the stand-in consumer of round 1 in the redesign's shape (R1, R2), as the reviewer
// reads the text: a recorder and a selection program built by the build, on the `deep` task's class path alone; the record
// directory the task's declared output, emptied before the run; `deepSelection` before it, reading the task object.
plugins { java }
dependencies {
    testImplementation(platform("org.junit:junit-bom:5.14.4"))
    testImplementation("org.junit.jupiter:junit-jupiter")
    testImplementation("org.junit.platform:junit-platform-launcher")   // Nester.java drives a launcher of its own
}
tasks.withType<JavaCompile>().configureEach { options.encoding = "UTF-8" }
val recorder by sourceSets.creating { java.srcDir("recorder/java"); resources.srcDir("recorder/resources") }
dependencies {
    "recorderImplementation"(platform("org.junit:junit-bom:5.14.4"))
    "recorderImplementation"("org.junit.platform:junit-platform-launcher")
}
val recorderJar by tasks.registering(Jar::class) { archiveBaseName.set("recorder"); from(recorder.output) }
val recordDir = layout.buildDirectory.dir("deep-record")
val selectionFile = layout.buildDirectory.file("deep-selection.tsv")
val deep by tasks.registering(Test::class) {
    testClassesDirs = sourceSets["test"].output.classesDirs
    classpath = sourceSets["test"].runtimeClasspath + files(recorderJar)
    useJUnitPlatform { includeTags("deep") }
    jvmArgs("-XX:+UseSerialGC", "-XX:-UsePerfData")
    systemProperty("achates.deep.record", recordDir.get().asFile.absolutePath)
    outputs.dir(recordDir).withPropertyName("deepRecord")
    doFirst { delete(recordDir) }
    testLogging { events("failed"); exceptionFormat = org.gradle.api.tasks.testing.logging.TestExceptionFormat.FULL }
}
val deepSelection by tasks.registering(JavaExec::class) {
    val t = deep
    dependsOn("testClasses", recorderJar)
    classpath(provider { t.get().classpath })   // the task's own class path, read from the task object
    mainClass.set("achates.deep.Select")
    outputs.file(selectionFile)
    systemProperty("issues", providers.gradleProperty("issues").getOrElse("all"))
    argumentProviders.add(CommandLineArgumentProvider {
        val d = t.get(); val o = d.options as org.gradle.api.tasks.testing.junitplatform.JUnitPlatformOptions
        listOf(selectionFile.get().asFile.path, d.testClassesDirs.files.joinToString(File.pathSeparator),
            o.includeTags.joinToString(","), o.excludeTags.joinToString(","),
            o.includeEngines.joinToString(","), o.excludeEngines.joinToString(","))
    })
}
deep { dependsOn(deepSelection) }
