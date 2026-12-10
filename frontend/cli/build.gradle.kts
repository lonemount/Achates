import java.nio.file.Path
import org.gradle.jvm.application.tasks.CreateStartScripts

plugins {
    id("achates.java-module")
    application
}

dependencies {
    implementation(libs.asm)
    implementation(libs.asm.analysis)
    implementation(libs.asm.tree)
    implementation(libs.asm.util)
    implementation(libs.picocli)
    implementation(project(":frontend:adapter"))
    implementation(project(":frontend:affected"))
    implementation(project(":frontend:conformance"))
    implementation(project(":frontend:coverage"))
    implementation(project(":frontend:diff"))
    implementation(project(":frontend:evidence"))
    implementation(project(":frontend:emit"))
    implementation(project(":frontend:verify"))
    implementation(project(":frontend:fixture"))
    implementation(project(":frontend:ir"))
    implementation(project(":frontend:jdkclosure"))
    implementation(project(":frontend:jvmrun"))
    implementation(project(":frontend:license"))
    implementation(project(":frontend:lift"))
    implementation(project(":frontend:own"))
    implementation(project(":frontend:scan"))
    implementation(project(":frontend:structure"))
    implementation(project(":generator"))
    testImplementation(libs.kotlin.stdlib)
}

application {
    applicationName = "achates"
    mainClass.set("achates.cli.Main")
}

// bin/achates starts `extract` with the JDK that built this install, read when the task runs, in the JVM that runs it
// (a read at configuration time is replayed by the configuration cache under another JVM). The home is recorded only
// after the tool has started on it as bin/achates starts extract (the three variables, the install's class path), which
// the tool's image check holds to the pinned JDK. A build on another JDK fails here, before installDist: no install,
// stamped or not, ever carries a home that the check refuses.
tasks.named<CreateStartScripts>("startScripts") {
    val launcherScript = unixScript
    val toolClasspath = classpath
    outputs.upToDateWhen {
        val home = Path.of(System.getProperty("java.home")).toRealPath().toString()
        launcherScript.isFile && launcherScript.readLines().filter { it.startsWith("# ACHATES_BUILD_JAVA_HOME=") } == listOf("# ACHATES_BUILD_JAVA_HOME=$home")
    }
    doLast {
        val home = Path.of(System.getProperty("java.home")).toRealPath().toString()
        check('\n' !in home && '\r' !in home)
        val started = ProcessBuilder("/usr/bin/env", "-i", "LANG=C.UTF-8", "TZ=UTC", "JAVA_HOME=$home",
                "$home/bin/java", "-classpath", toolClasspath!!.asPath, "achates.cli.Main", "--version")
            .directory(launcherScript.parentFile).redirectErrorStream(true).start()
        val said = started.inputStream.bufferedReader().readText().trim()
        check(started.waitFor() == 0) { "the tool does not start on the JDK that runs this build ($home): $said" }
        launcherScript.appendText("\n# ACHATES_BUILD_JAVA_HOME=$home\n")
    }
}

// achates-version.properties carries the project version into the jar for `achates --version`.
val versionProperties by tasks.registering(WriteProperties::class) {
    destinationFile.set(layout.buildDirectory.file("generated/version/achates-version.properties"))
    property("version", project.version.toString())
}

sourceSets.main {
    resources.srcDir(versionProperties.map { it.destinationFile.get().asFile.parentFile })
}

// Root and group help need all names/descriptions, but starting a command must
// not load its siblings through annotation class literals (M5-T10b1, R7).
// Generate the registration resource from the compiled annotations; no copied
// help text and no reference to an unselected command class at runtime.
val commandResources = layout.buildDirectory.dir("generated/commands")
val commandIndex by tasks.registering(JavaExec::class) {
    val compiled = tasks.named<JavaCompile>("compileJava")
    dependsOn(compiled)
    classpath = files(compiled.flatMap { it.destinationDirectory }) + configurations.runtimeClasspath.get()
    mainClass.set("achates.cli.CommandIndex")
    jvmArgs("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData")
    args(commandResources.get().file("achates-commands.tsv").asFile.absolutePath)
    outputs.file(commandResources.map { it.file("achates-commands.tsv") })
}
sourceSets.main {
    resources.srcDir(commandIndex.map { commandResources.get().asFile })
}

// LeanCommandTest builds a generated package against the library in lean/ (as frontend/emit's tests do). The Lean runtime and its
// toolchain pin are inputs, so a change to either reruns that test. ConformanceCommandTest also builds the runner and reads its vectors.
val leanDir = rootProject.layout.projectDirectory.dir("lean")

// Decision: M5-mutdeep-f2, step 1, the CLI tests' inputs (I3, R1).
// Approved by the person's answer on the CLI tests' build file, 2026-10-13.
tasks.withType<Test>().configureEach {
    inputs.dir(rootProject.layout.projectDirectory.dir("mutation")).withPathSensitivity(PathSensitivity.RELATIVE)
    // DocumentFixtureTest compiles a planted copy below the real DF2 reader.
    inputs.file(rootProject.layout.projectDirectory.file("frontend/ir/src/main/java/achates/ir/IrReader.java"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(rootProject.layout.projectDirectory.dir("conformance/cases")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(rootProject.layout.projectDirectory.file("tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.files(tasks.named("installDist")).withPathSensitivity(PathSensitivity.RELATIVE)
    val privateDirectory = temporaryDir.resolve("achates")
    val privateStore = privateDirectory.resolve("store")
    val privateWork = privateDirectory.resolve("work")
    environment("ACHATES_CACHE", privateStore.absolutePath)
    doFirst {
        check(privateDirectory.deleteRecursively()) { "cannot empty $privateDirectory" }
        check(privateStore.mkdirs()) { "cannot make $privateStore" }
        check(privateWork.mkdirs()) { "cannot make $privateWork" }
    }
    environment.remove("ACHATES_CACHE_BELOW")
    workingDir(privateWork)
    inputs.dir(rootProject.layout.projectDirectory.dir("bin")).withPathSensitivity(PathSensitivity.RELATIVE)
}

tasks.withType<Test>().configureEach {
    inputs.dir(leanDir.dir("AchatesExec")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("AchatesExec.lean")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(leanDir.dir("Conformance")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lakefile.toml")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lake-manifest.json")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lean-toolchain")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(rootProject.layout.projectDirectory.file("tests/values/achates-value-0.1.ndjson"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.lean.dir" to leanDir.asFile.absolutePath
    )))
}

tasks.named<Test>("deepTest") {
    // The memo-tree test compares two complete extractions and pack plans (docs/notes/c2-t1zt.md).
    maxHeapSize = "1g"
}

// Image route plants invoke the freshly installed CLI in scratch stores, never the session's shared store.
tasks.named<Test>("gateTest") {
    dependsOn(tasks.named("installDist"))
    inputs.file(rootProject.file("bin/achates")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(rootProject.file("versions.toml")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.property("imageBaseline", providers.environmentVariable("ACHATES_IMAGE_BASELINE").orElse(""))
}
