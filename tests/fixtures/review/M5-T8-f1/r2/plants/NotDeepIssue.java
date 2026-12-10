package p;

import org.junit.jupiter.api.Test;

/** Not deep: a test method JUnit reports at discovery (private), before the tag filter. */
class NotDeepIssue {
    @Test
    private void hidden() {}
}
