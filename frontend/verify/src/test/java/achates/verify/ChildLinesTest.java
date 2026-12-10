package achates.verify;

import static org.junit.jupiter.api.Assertions.*;

import java.io.EOFException;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ChildLinesTest {
  @Test
  void aFragmentAfterWholeLinesAcrossBufferBoundariesIsNeverReturned() throws Exception {
    Process child = new ProcessBuilder("/bin/bash", "-c", "printf 'first\\n'; printf '%8192s' x; printf '\\nlast'").start();
    try (var reader = new ChildLines(child)) {
      assertEquals("first", reader.readLine());
      String longLine = reader.readLine();
      assertEquals(8192, longLine.length());
      assertTrue(longLine.endsWith("x"));
      assertTrue(assertThrows(EOFException.class, reader::readLine).getMessage().contains("cut line"));
    } finally {
      child.destroyForcibly();
    }
  }

  @Test
  void onlyLfEndsALineAndEofBetweenLinesIsClean() throws Exception {
    Process child = new ProcessBuilder("/bin/bash", "-c", "printf '\\nπ\\r\\n'").start();
    try (var reader = new ChildLines(child)) {
      assertEquals("", reader.readLine());
      assertEquals("π\r", reader.readLine());
      assertNull(reader.readLine());
    } finally {
      child.destroyForcibly();
    }
  }
}
