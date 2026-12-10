plugins { id("achates.java-module") }

// The public-program adapter (M4-T8b; docs/fixture-format.md section 11, docs/licenses.md section 4): it reads an SV-COMP checkout, applies the license rules
// of docs/promise/licenses.md with frontend/license's matcher, rewrites a task's `main` into an entry method with the JDK's parser (jdk.compiler), and
// checks its output with the compilers of the fixture build (frontend/fixture). The tests read the pin of versions.toml, so its path is passed.
dependencies {
    implementation(project(":frontend:fixture"))
    implementation(project(":frontend:license"))
}

val versions = rootProject.layout.projectDirectory.file("versions.toml")

tasks.test {
  inputs.file(versions).withPathSensitivity(PathSensitivity.RELATIVE)
  jvmArgumentProviders.add(achates.convention.PathProperties(mapOf(
    "achates.adapt.versions" to versions.asFile.absolutePath
  )))
}
