plugins { id("achates.java-module") }

// The license matcher (M4-T8a; docs/licenses.md): the SPDX License List's templates are resources, and the tests read the pin in versions.toml and the
// allowlist in docs/promise/licenses.md, so the paths are passed, not guessed.
val versions = rootProject.layout.projectDirectory.file("versions.toml")
val allowlist = rootProject.layout.projectDirectory.file("docs/promise/licenses.md")

tasks.test {
  inputs.file(versions).withPathSensitivity(PathSensitivity.RELATIVE)
  inputs.file(allowlist).withPathSensitivity(PathSensitivity.RELATIVE)
  jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
    "achates.license.versions" to versions.asFile.absolutePath,
    "achates.license.allowlist" to allowlist.asFile.absolutePath
  )))
}
