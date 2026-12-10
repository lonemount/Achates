package org.junit.platform.zz;

import org.junit.platform.engine.discovery.DiscoverySelectors;
import org.junit.platform.launcher.TagFilter;
import org.junit.platform.launcher.TestExecutionListener;
import org.junit.platform.launcher.TestPlan;
import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;
import org.junit.platform.launcher.core.LauncherFactory;

/**
 * K1's caller test: a TestExecutionListener on the test class path, in a package under org.junit.platform, that runs a launcher of
 * its own when the worker's plan starts (once). Every frame between the nested launcher and Gradle's worker is then one the
 * recorder skips. Target: -Dnesting.target (default p.NestedOnly); -Dnesting.deep=true adds the deep tag filter. It nests only inside
 * deepTest, where the recorder's setting is (since M5-T1-f1 the environment variable ACHATES_DEEP_RECORD, no longer the property
 * achates.deep.record: decision "M5-T1-f1, the tool JVM's arguments", item 5).
 */
public class Nesting implements TestExecutionListener {
    private static boolean done;

    @Override public void testPlanExecutionStarted(TestPlan plan) {
        if (done || System.getenv("ACHATES_DEEP_RECORD") == null) return;
        done = true;
        var b = LauncherDiscoveryRequestBuilder.request().selectors(DiscoverySelectors.selectClass(System.getProperty("nesting.target", "p.NestedOnly")));
        if (Boolean.getBoolean("nesting.deep")) b.filters(TagFilter.includeTags("deep"));
        LauncherFactory.create().execute(b.build());
    }
}
