// Reviewer step 0 of M5-T8-f1, round 2: R1's selection over the repository's own modules (probes2.sh repo).
// For each project with a `deepTest` task: Select.java (compiled by probes2.sh into -Drv8f1.select=<dir>) on deepTest's own class path,
// its classes directories and its JUnit Platform options, into -Drv8f1.out=<dir>/<project path>.tsv; every discovery issue kept.
allprojects {
    afterEvaluate {
        val deep = tasks.findByName("deepTest") as? Test ?: return@afterEvaluate
        tasks.register<JavaExec>("rv8f1Selection") {
            dependsOn("testClasses")
            val o = deep.options as org.gradle.api.tasks.testing.junitplatform.JUnitPlatformOptions
            val out = File(System.getProperty("rv8f1.out"), path.replace(':', '_') + ".tsv")
            classpath(files(System.getProperty("rv8f1.select")), deep.classpath)
            mainClass.set("achates.deep.Select")
            systemProperty("issues", "critical")
            args(out.path, deep.testClassesDirs.files.joinToString(File.pathSeparator), o.includeTags.joinToString(","),
                o.excludeTags.joinToString(","), o.includeEngines.joinToString(","), o.excludeEngines.joinToString(","))
            isIgnoreExitValue = true
        }
    }
}
