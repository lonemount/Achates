package p;

import static org.junit.jupiter.api.Assumptions.assumeTrue;

import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The whole class is aborted before its tests start (ReviewedM3DocumentsTest's shape when its directory is absent). */
@Tag("deep")
class BeforeAllAbort {
    @BeforeAll
    static void absent() { assumeTrue(false, "the directory is absent"); }

    @Test
    void neverRuns() {}
}
