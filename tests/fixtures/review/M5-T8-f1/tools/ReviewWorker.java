package org.gradle.api.internal.tasks.testing.junitplatform;

import java.util.List;
import org.junit.platform.engine.discovery.DiscoverySelectors;
import org.junit.platform.launcher.TagFilter;
import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;
import org.junit.platform.launcher.core.LauncherFactory;

/**
 * The reviewer's stand-in for Gradle 8.10's test worker (JUnitPlatformTestClassProcessor$CollectAllTestClassesExecutor), so that
 * run.sh can drive the branch's Recorder without Gradle: one request of class selectors and the deep tag filter, one call of
 * Launcher.execute, from a frame in the package the recorder's caller test trusts. A class list narrower than the selection
 * stands for `--tests`. Not a fixture; never on a module's class path.
 */
public final class ReviewWorker {
    private ReviewWorker() { }

    public static void execute(List<String> classes) {
        var request = LauncherDiscoveryRequestBuilder.request();
        for (String c : classes) request.selectors(DiscoverySelectors.selectClass(c));
        request.filters(TagFilter.includeTags("deep"));
        LauncherFactory.create().execute(request.build());
    }
}
