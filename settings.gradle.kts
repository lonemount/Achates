pluginManagement {
    includeBuild("build-logic")
}

rootProject.name = "achates"

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        mavenCentral()
    }
}

// The build cache of the checkouts of the agent image (M2-budget4), OFF unless ACHATES_SHARED_BUILD_CACHE=1 (M3-T13d): an incomplete compile output
// had been stored in it under a right key by two builds at once in one checkout (docs/notes/build-cache-incident.md). scripts/gradle-env.sh now lets
// only one build run in a checkout, and the build checks its classes against its sources (achates.convention.VerifyClasses); the cache stays off for
// the gate and t0 until `gate.sh --prove-gradle-lock` has passed in the deep tier and the person turns it on. When it is on, scripts/gradle-env.sh
// names a directory under the shared cache volume, and
// every checkout reads task results from it and stores its own there, so a worktree's first build and test run find what any other has built
// (a result is keyed by the task's inputs, which name files by content and relative path: the test tasks pass their locations in
// achates.convention.PathProperties and declare their inputs path-insensitively). The local cache of the checkout's own Gradle home stays first.
// The directory cache takes no lock, and a result is written to a temporary name and renamed, so containers that cannot signal each other's
// locks (scripts/gradle-env.sh) can share it. Unset outside the image.
providers.environmentVariable("ACHATES_GRADLE_BUILD_CACHE").orNull?.let { shared ->
    buildCache {
        remote<DirectoryBuildCache> {
            directory = file(shared)
            isPush = true
        }
    }
}

// A module appears when its build file is added: every direct subdirectory of
// frontend/ with a build.gradle.kts, plus generator/ and mutation/.
val moduleDirs = buildList {
    file("frontend").listFiles()?.filter { it.isDirectory }?.sortedBy { it.name }?.forEach { add("frontend:${it.name}") }
    add("generator")
    add("mutation")
}
moduleDirs.filter { file(it.replace(':', '/') + "/build.gradle.kts").isFile }.forEach { include(it) }
