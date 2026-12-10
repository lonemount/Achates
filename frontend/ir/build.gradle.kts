plugins { id("achates.java-module") }

dependencies {
    api(libs.jackson.core)
    testImplementation(libs.jackson.databind)
}

// The tests read the spec's examples and violation table (docs/ir-spec.md) and compare them with the files under
// src/test/resources/ir. The paths are passed, not guessed. `./gradlew :frontend:ir:test -Pregenerate` rewrites those
// files from the spec instead of comparing (the diff is then reviewed like any other change to the examples).
val spec = rootProject.layout.projectDirectory.file("docs/ir-spec.md")
val resources = layout.projectDirectory.dir("src/test/resources/ir")
// The reviewer's expected documents for M1-T1a (canonical, valid under the spec): an independent check of this reader.
val reviewed = rootProject.layout.projectDirectory.dir("tests/fixtures/review/M1-T1a/expected")
// The goldens of the lifter (M1-S1, and later ones): every one is valid and rewrites to the same bytes (M2-T1b).
val goldens = rootProject.layout.projectDirectory.dir("tests/fixtures/expected/ir")

tasks.test {
    inputs.file(spec).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(resources).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(reviewed).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(goldens).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.ir.reviewed" to reviewed.asFile.absolutePath,
        "achates.ir.goldens" to goldens.asFile.absolutePath,
        "achates.spec" to spec.asFile.absolutePath,
        "achates.ir.resources" to resources.asFile.absolutePath
    )))
    systemProperty("achates.ir.regenerate", providers.gradleProperty("regenerate").isPresent.toString())
}

// R7/R11: the census reads source syntax, so its complete source tree is a declared test input.
val catchSources = layout.projectDirectory.dir("src/main/java")
tasks.withType<Test>().configureEach {
    inputs.dir(catchSources).withPathSensitivity(PathSensitivity.RELATIVE)
    environment("ACHATES_CATCH_SOURCES", catchSources.asFile.absolutePath)
}
