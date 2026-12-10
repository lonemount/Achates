package achates.conformance;

/** One problem in a case file: {@code <file>:<line>: <rule>: <message>}. Line 0 is the file as a whole. */
public record CaseError(String file, int line, String rule, String message) {
  @Override
  public String toString() {
    return file + ":" + line + ": " + rule + ": " + message;
  }
}
