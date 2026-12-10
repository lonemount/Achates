import java.nio.file.Path

plugins { id("achates.java-module") }

dependencies {
    // KS4's constructors are read through the lifter's own function (M6-T2d-f1), called, never copied.
    implementation(project(":frontend:lift"))
    implementation(libs.asm)
    implementation(libs.asm.tree)
    implementation(libs.asm.util)
    testImplementation(libs.kotlin.stdlib)
}

tasks.withType<Test>().configureEach {
    inputs.file(Path.of(System.getProperty("java.home"), "lib", "modules"))
        .withPathSensitivity(PathSensitivity.NONE)
}

// The reach's lines of the pinned jar are compared with the committed listing's bytes (LibraryRootsTest). The path is passed, not an input
// by value (PathProperties); what the tests read at it is declared by content.
val closureListing = rootProject.layout.projectDirectory.file("docs/jdk-model-closure.txt")
tasks.withType<Test>().configureEach {
    inputs.file(closureListing).withPathSensitivity(PathSensitivity.RELATIVE)
    jvmArgumentProviders.add(achates.convention.PathProperties(mapOf("achates.closure.listing" to closureListing.asFile.absolutePath)))
}
