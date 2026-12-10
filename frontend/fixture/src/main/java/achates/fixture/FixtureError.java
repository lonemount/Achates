package achates.fixture;

/** One problem in a fixture: {@code <file>:<line>: <rule>: <message>}. Line 0 is the file as a whole. */
public record FixtureError(String file, int line, String rule, String message) {
  @Override
  public String toString() {
    return file + ":" + line + ": " + rule + ": " + message;
  }
}
