plugins { id("achates.java-module") }

// The pinned compilers run in this process (docs/fixture-format.md section 5): ECJ (the batch compiler) and kotlinc (its embeddable form).
// kotlin-stdlib is the pinned library that Kotlin fixtures compile and run against.
// ASM builds the `.asm` listings into class files (Assembler); asm-util gives it ASM's own table of mnemonics.
dependencies {
    implementation(project(":frontend:verify"))
    implementation(libs.asm)
    implementation(libs.asm.util)
    implementation(libs.ecj)
    implementation(libs.kotlin.compiler.embeddable)
    implementation(libs.kotlin.stdlib)
}

// HeaderParserTest compares the reason table with the format document.
tasks.withType<Test>().configureEach {
    inputs.file(rootProject.layout.projectDirectory.file("docs/fixture-format.md"))
        .withPathSensitivity(PathSensitivity.RELATIVE)
}
