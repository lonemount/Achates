plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:ir"))
    // The emitter writes the methods that the checker accepts, from the resolution it computes (docs/ownership.md section 9, M3-T4b). The
    // checker's names for the manifest (M3-T3b) are a second implementation of this module's; a test compares the two (OwnNamesAgreeTest).
    api(project(":frontend:own"))
    testImplementation(project(":frontend:value"))
    testImplementation(project(":frontend:cli"))
    testImplementation(libs.picocli)
}

// The tests read the spec's examples (docs/ir-spec.md: a Java source and the IR document written from it) and build the
// emitted Lean against the library in lean/ in a scratch Lake package. The paths are passed, not guessed.
val spec = rootProject.layout.projectDirectory.file("docs/ir-spec.md")
val leanDir = rootProject.layout.projectDirectory.dir("lean")
// The text that the emitter writes for each example of M2 in both modes: src/test/resources/m2/<example>.<mode>.<module>.lean.
// `./gradlew :frontend:emit:test -Pregenerate` rewrites those files instead of comparing (the diff is reviewed like a golden).
val m2 = layout.projectDirectory.dir("src/test/resources/m2")

tasks.withType<Test>().configureEach {
    inputs.file(spec).withPathSensitivity(PathSensitivity.RELATIVE)
    // The Lean runtime and its toolchain pin: a change to either reruns the tests that build and run generated code.
    inputs.dir(leanDir.dir("AchatesExec")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("AchatesExec.lean")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lakefile.toml")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lean-toolchain")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(m2).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.spec" to spec.asFile.absolutePath,
        "achates.lean.dir" to leanDir.asFile.absolutePath,
        "achates.emit.m2" to m2.asFile.absolutePath
    )))
    systemProperty("achates.emit.regenerate", providers.gradleProperty("regenerate").isPresent.toString())
}

// R7/R11: the census reads source syntax, so its complete source tree is a declared test input.
val catchSources = layout.projectDirectory.dir("src/main/java")
tasks.withType<Test>().configureEach {
    inputs.dir(catchSources).withPathSensitivity(PathSensitivity.RELATIVE)
    environment("ACHATES_CATCH_SOURCES", catchSources.asFile.absolutePath)
}

// ClassDeclarationsTest (gate, M12-T4c) reads every golden IR document and generated Types.lean.
val goldens = rootProject.layout.projectDirectory.dir("tests/fixtures/expected")
tasks.named<Test>("gateTest") {
    inputs.dir(goldens.dir("ir")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(goldens.dir("lean")).withPathSensitivity(PathSensitivity.RELATIVE)
}
