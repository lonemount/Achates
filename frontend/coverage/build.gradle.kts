plugins { id("achates.java-module") }

dependencies {
    implementation(project(":frontend:fixture"))
    implementation(project(":frontend:conformance"))
    implementation(project(":frontend:scan"))
    implementation(libs.asm)
    implementation(libs.asm.util)
}

// The real requirements file is read by a test: the path is passed, not guessed.
val table = rootProject.layout.projectDirectory.file("plan/coverage.toml")

tasks.test {
    inputs.file(table).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.coverage.table" to table.asFile.absolutePath
    )))
}
