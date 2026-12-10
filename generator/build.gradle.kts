plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:verify"))
    testImplementation(libs.asm)
    testImplementation(libs.asm.tree)
    testImplementation(libs.asm.analysis)
    testImplementation(project(":frontend:fixture"))
}

// The test reads plan/coverage.toml to check the histogram's bins; the path is passed, not guessed.
val coverage = rootProject.layout.projectDirectory.file("plan/coverage.toml")

tasks.test {
    inputs.file(coverage).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.coverage" to coverage.asFile.absolutePath
    )))
}
