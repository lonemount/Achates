plugins { id("achates.java-module") }

// The shared test vectors (tests/values) are read by the codec's tests; the paths are passed, not guessed. The M1 file is read by the
// Lean bridge too; the M3 file (B, S, C, arrays, void, post) by the bridge from M3-T16b; the M4 file (objects) is the Java codec's until
// the bridge reads objects; the M6 file (the class of a node's variant) is the Java codec's, and the Lean bridge checks its own node reader.
val vectors = rootProject.layout.projectDirectory.file("tests/values/achates-value-0.1.ndjson")
val vectorsM3 = rootProject.layout.projectDirectory.file("tests/values/achates-value-0.1-m3.ndjson")
val vectorsM4 = rootProject.layout.projectDirectory.file("tests/values/achates-value-0.1-m4.ndjson")
val vectorsM6 = rootProject.layout.projectDirectory.file("tests/values/achates-value-0.1-m6.ndjson")

tasks.test {
    inputs.files(vectors, vectorsM3, vectorsM4, vectorsM6).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
        "achates.vectors" to vectors.asFile.absolutePath,
        "achates.vectors.m3" to vectorsM3.asFile.absolutePath,
        "achates.vectors.m4" to vectorsM4.asFile.absolutePath,
        "achates.vectors.m6" to vectorsM6.asFile.absolutePath
    )))
}
