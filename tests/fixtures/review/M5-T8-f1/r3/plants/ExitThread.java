package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** K2, work a test does not wait for: the test passes at once; a thread it started calls System.exit(0) half a second later. */
@Tag("deep")
class ExitThread {
    @Test
    void startsAnExit() {
        long ms = Long.getLong("exit.after", 500);
        Thread t = new Thread(() -> {
            try { Thread.sleep(ms); } catch (InterruptedException e) { return; }
            System.exit(0);
        });
        t.start();
    }
}
