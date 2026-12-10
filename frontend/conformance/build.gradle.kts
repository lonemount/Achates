plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:verify"))
    api(project(":frontend:value"))
    implementation(libs.asm)
    implementation(libs.kotlin.stdlib)
    testImplementation(libs.asm)
}

sourceSets.test { java.srcDir(rootProject.file("tests/launch/java")) }

// The tests compare the format table, build the real Lean runner and round-trip the value vectors.
val leanDir = rootProject.layout.projectDirectory.dir("lean")
tasks.withType<Test>().configureEach {
    val batchSource = rootProject.file("frontend/conformance/src/main/java/achates/conformance/JvmBatch.java")
    inputs.file(batchSource).withPropertyName("FramingHarnessTest.batch.source")
        .withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf("achates.frame.batch.source" to batchSource.absolutePath)))
    inputs.dir(rootProject.layout.projectDirectory.dir("conformance/cases"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(rootProject.layout.projectDirectory.file("docs/conformance-format.md"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(rootProject.layout.projectDirectory.file("tests/values/achates-value-0.1.ndjson"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(leanDir.dir("AchatesExec")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("AchatesExec.lean")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.dir(leanDir.dir("Conformance")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lakefile.toml")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lake-manifest.json")).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.file(leanDir.file("lean-toolchain")).withPathSensitivity(PathSensitivity.RELATIVE)
}
