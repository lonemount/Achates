plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:ir"))
    implementation(project(":frontend:kotlin")) // KN1–KN3: flags from each analysed class's own metadata
    implementation(libs.asm)
    implementation(libs.asm.tree)
    implementation(libs.asm.analysis)
    implementation(libs.asm.util)
    testImplementation(project(":frontend:fixture")) // the pinned ECJ and kotlinc (Compilers), to compile the tests' sources with each (M2-T2b)
}

// Two sets of documents the lifter must reproduce byte for byte from Java source, both read by the tests; the paths are
// passed, not guessed:
//  - the examples of docs/ir-spec.md section 11, each with the source it was written from;
//  - the reviewer's documents for M1-T1a (tests/fixtures/review/M1-T1a): a Java file and its expected document.
// The block form (M2-T1d) is checked against two more: the m2 examples of the spec, and the reviewer's documents for M2-T1a
// (tests/fixtures/review/M2-T1a): Java files and assembler listings with their expected documents.
val spec = rootProject.layout.projectDirectory.file("docs/ir-spec.md")
val reviewed = rootProject.layout.projectDirectory.dir("tests/fixtures/review/M1-T1a")
val reviewedM2 = rootProject.layout.projectDirectory.dir("tests/fixtures/review/M2-T1a")

tasks.test {
    inputs.file(spec).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(reviewed).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.files(reviewedM2).withPathSensitivity(PathSensitivity.RELATIVE) // not inputs.dir: see ExpectedDocumentsTest on a missing directory
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.spec" to spec.asFile.absolutePath,
        "achates.lift.reviewed" to reviewed.asFile.absolutePath,
        "achates.lift.reviewed.m2" to reviewedM2.asFile.absolutePath
    )))
}

// R7/R11: the census reads source syntax, so its complete source tree is a declared test input.
val catchSources = layout.projectDirectory.dir("src/main/java")
tasks.withType<Test>().configureEach {
    inputs.dir(catchSources).withPathSensitivity(PathSensitivity.RELATIVE)
    environment("ACHATES_CATCH_SOURCES", catchSources.asFile.absolutePath)
}
