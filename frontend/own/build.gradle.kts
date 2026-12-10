plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:ir"))
}

// The tests read the spec of the checker (docs/ownership.md: the manifest example of section 8 is compared byte for byte with what the checker writes
// for the same methods) and the list of Lean's tokens that the emitter keeps (frontend/emit: this module's copy must be the same file, so that the two
// naming functions quote the same words). The paths are passed, not guessed.
val ownership = rootProject.layout.projectDirectory.file("docs/ownership.md")
val emitReserved = rootProject.layout.projectDirectory.file("frontend/emit/src/main/resources/achates/emit/lean-reserved.txt")
// The goldens of the lifter (every IR document of the fixtures): the checker reads each one (GoldenDocumentsTest).
val goldenIr = rootProject.layout.projectDirectory.dir("tests/fixtures/expected/ir")

tasks.withType<Test>().configureEach {
    inputs.file(ownership).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(emitReserved).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(goldenIr).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.ownership" to ownership.asFile.absolutePath,
        "achates.emit.reserved" to emitReserved.asFile.absolutePath,
        "achates.golden.ir" to goldenIr.asFile.absolutePath
    )))
}

// The deep tests of the limits (LimitsTest) read and judge documents of about a hundred thousand nested statements: the test worker's default heap of 512 MB is
// not enough for the reader's tree of one of them.
tasks.named<Test>("deepTest") {
    maxHeapSize = "2g"
}

// R7/R11: the census reads source syntax, so its complete source tree is a declared test input.
val catchSources = layout.projectDirectory.dir("src/main/java")
tasks.withType<Test>().configureEach {
    inputs.dir(catchSources).withPathSensitivity(PathSensitivity.RELATIVE)
    environment("ACHATES_CATCH_SOURCES", catchSources.asFile.absolutePath)
}
