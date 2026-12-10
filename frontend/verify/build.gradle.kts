plugins { id("achates.java-module") }

dependencies { api(project(":frontend:value")) }

tasks.named<ProcessResources>("processResources") {
    from(rootProject.file("versions.toml")) { rename { "achates-versions.toml" } }
}
