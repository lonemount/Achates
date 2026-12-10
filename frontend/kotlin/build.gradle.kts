plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:ir"))
    api(libs.asm.tree)
    implementation(libs.kotlin.metadata.jvm)
    testImplementation(project(":frontend:fixture"))
}

// The integration tests compile the reviewer's independently written Kotlin sources.
val reviewed = rootProject.layout.projectDirectory.dir("tests/fixtures/review/M6-T1a/probes")
tasks.withType<Test>().configureEach {
    inputs.dir(reviewed).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.kotlin.reviewed" to reviewed.asFile.absolutePath
    )))
}
