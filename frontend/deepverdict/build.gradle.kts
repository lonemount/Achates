// Only deepTest uses this artifact. Keep ordinary test and gateTest class paths unchanged.
plugins { id("achates.java-module") }
dependencies {
    implementation(platform(libs.junit.bom))
    implementation(libs.junit.platform.launcher)
}
