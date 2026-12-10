package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.platform.engine.discovery.DiscoverySelectors;
import org.junit.platform.launcher.TagFilter;
import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;
import org.junit.platform.launcher.core.LauncherFactory;

/** A deep test that runs the module's deep class p.Plain in a launcher of its own; with -Dnester.halt=true it then ends the JVM with status 0. */
@Tag("deep")
class NesterDeep {
    @Test
    void runsTheDeepClassAgain() {
        LauncherFactory.create().execute(LauncherDiscoveryRequestBuilder.request()
                .selectors(DiscoverySelectors.selectClass(Plain.class)).filters(TagFilter.includeTags("deep")).build());
        if (Boolean.getBoolean("nester.halt")) Runtime.getRuntime().halt(0);
    }
}
