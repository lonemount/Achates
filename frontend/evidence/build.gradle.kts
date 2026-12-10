plugins { id("achates.java-module") }

// The witness runs of `achates evidence` (docs/fixture-format.md 6.2): the heap-shape monitor of frontend/jvmrun attached to the activations of a judged
// method, which ASM does by wrapping the method when the loader defines its class (Weave).
dependencies {
    api(project(":frontend:fixture"))
    api(project(":frontend:jvmrun"))
    implementation(libs.asm)
    implementation("org.ow2.asm:asm-commons:" + libs.versions.asm.get())
}
