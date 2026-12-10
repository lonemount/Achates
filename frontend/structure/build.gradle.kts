plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:ir"))
    api(project(":frontend:lift")) // the block form (BlockForm) that the structurer reads
    testImplementation(project(":frontend:fixture")) // the .asm assembler, for the reviewer's listings
    testImplementation(libs.asm)
    testImplementation(libs.asm.tree) // the reachability of an instruction, from ASM's own analysis (Checks.deadInstruction)
    testImplementation(libs.asm.analysis)
    testImplementation(libs.asm.util)
}

// The tests read the spec's examples (docs/ir-spec.md section 11: a Java source or listing and the document written from it) and the
// reviewer's documents for M2-T1a (tests/fixtures/review/M2-T1a: Java files and assembler listings with their expected documents),
// which are the structurer's byte-for-byte oracle. The paths are passed, not guessed.
val spec = rootProject.layout.projectDirectory.file("docs/ir-spec.md")
val reviewedM2 = rootProject.layout.projectDirectory.dir("tests/fixtures/review/M2-T1a")
val reviewedM3 = rootProject.layout.projectDirectory.dir("tests/fixtures/review/M3-T1a")

tasks.withType<Test>().configureEach {
    inputs.file(spec).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.files(reviewedM2).withPathSensitivity(PathSensitivity.RELATIVE) // not inputs.dir: the tests skip the reviewer's documents when the directory is absent
    inputs.files(reviewedM3).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.spec" to spec.asFile.absolutePath,
        "achates.structure.reviewed.m2" to reviewedM2.asFile.absolutePath,
        "achates.structure.reviewed.m3" to reviewedM3.asFile.absolutePath
    )))
}

// FixtureTreeTest (deep tier) reads the whole fixture tree and the pending-work lines of STATUS.md, as `achates fixtures` does.
tasks.named<Test>("deepTest") {
    inputs.dir(rootProject.layout.projectDirectory.dir("tests/fixtures/java")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(rootProject.layout.projectDirectory.dir("tests/fixtures/kotlin")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(rootProject.layout.projectDirectory.file("STATUS.md")).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.repo" to rootProject.layout.projectDirectory.asFile.absolutePath
    )))
}

// R7/R11: the census reads source syntax, so its complete source tree is a declared test input.
val catchSources = layout.projectDirectory.dir("src/main/java")
tasks.withType<Test>().configureEach {
    inputs.dir(catchSources).withPathSensitivity(PathSensitivity.RELATIVE)
    environment("ACHATES_CATCH_SOURCES", catchSources.asFile.absolutePath)
}
