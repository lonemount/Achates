plugins { id("achates.java-module") }

dependencies {
    api(project(":frontend:value"))
    api(project(":frontend:verify"))
    testImplementation(libs.kotlin.stdlib)
    testImplementation(libs.asm)
    testImplementation(project(":frontend:conformance"))
}

sourceSets.test { java.srcDir(rootProject.file("tests/launch/java")) }

tasks.withType<Test>().configureEach {
    val paths = mutableMapOf<String, String>()
    for (module in listOf("jvmrun", "conformance", "diff", "verify")) {
        val sources = rootProject.file("frontend/$module/src/main/java")
        inputs.dir(sources).withPropertyName("OutputConstructionTest.$module.sources")
            .withPathSensitivity(PathSensitivity.RELATIVE)
        paths["achates.output.$module.sources"] = sources.absolutePath
    }
    // LaunchConstructionTest walks only Java sources in these three evidence modules.
    for (module in listOf("jvmrun", "conformance", "verify")) {
        val sources = rootProject.file("frontend/$module/src/main/java")
        inputs.dir(sources).withPropertyName("LaunchConstructionTest.$module.sources")
            .withPathSensitivity(PathSensitivity.RELATIVE)
        paths["achates.launch.$module.sources"] = sources.absolutePath
    }
    // PropertyWritesTest reads compiled Java classes, including handles and constant pools.
    for (module in listOf("jvmrun", "conformance", "verify", "value")) {
        val classes = rootProject.file("frontend/$module/build/classes/java/main")
        dependsOn(":frontend:$module:compileJava")
        inputs.dir(classes).withPropertyName("PropertyWritesTest.$module.classes")
            .withPathSensitivity(PathSensitivity.RELATIVE)
        paths["achates.properties.$module.classes"] = classes.absolutePath
    }
    // ImmutableRoutesTest writes scratch files here; its pinned source archive is a test classpath resource.
    paths["achates.launch.scratch"] = rootProject.layout.buildDirectory.dir("m6-p1-f1").get().asFile.absolutePath
    jvmArgumentProviders.add(achates.convention.PathProperties(paths))
}
