plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:conformance"))
    api(project(":frontend:jvmrun"))
    testImplementation(libs.asm)
}
