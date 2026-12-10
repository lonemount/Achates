package achates.verify;

import java.io.BufferedReader;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;

/** A child's line protocol: only LF completes a reply; EOF cannot complete one (M6-P1-f1, R1). */
public final class ChildLines implements AutoCloseable {
  private final BufferedReader reader;
  private final char[] buffer = new char[8192];
  private int at;
  private int end;

  public ChildLines(Process process) {
    reader = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8));
  }

  /** Null for EOF between lines; a cut line throws and is never returned, even when its prefix is valid. */
  public String readLine() throws IOException {
    StringBuilder line = new StringBuilder();
    while (true) {
      if (at == end) {
        end = reader.read(buffer);
        at = 0;
        if (end == -1) {
          end = 0;
          if (!line.isEmpty()) throw new EOFException("child wrote a cut line (missing newline)");
          return null;
        }
      }
      int start = at;
      while (at < end && buffer[at] != '\n') at++;
      line.append(buffer, start, at - start);
      if (at < end) {
        at++;
        return line.toString();
      }
    }
  }

  @Override
  public void close() throws IOException {
    reader.close();
  }
}
