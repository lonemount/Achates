plugins { id("achates.java-module") }

// The report of `achates scan` (docs/scan.md): its model, its JSON (written by hand, read with Jackson's tree) and its Markdown. The analysis that
// fills it is in frontend/cli; `achates coverage --scan` reads the JSON through this module.
dependencies {
    implementation(libs.jackson.databind)
}
