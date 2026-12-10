package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.platform.engine.discovery.DiscoverySelectors;
import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;
import org.junit.platform.launcher.core.LauncherFactory;

/** N: a deep test that runs a JUnit launcher of its own (as a test of a test tool would): the recorder is registered there too. */
@Tag("deep")
class Nester {
    @Test
    void runsANestedPlan() {
        LauncherFactory.create().execute(LauncherDiscoveryRequestBuilder.request()
                .selectors(DiscoverySelectors.selectClass(NestedOnly.class)).build());
    }
}
