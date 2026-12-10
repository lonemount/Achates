package achates.fixture;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Milestone tokens and their order on PLAN section 14's road (docs/fixture-format.md section 3.1). */
public final class Milestone {
  private Milestone() {}

  private static final List<Integer> ROAD = List.of(0, 1, 2, 3, 4, 5, 6, 7, 8, 12, 10, 11, 14, 13, 9);
  private static final Pattern TOKEN = Pattern.compile("M(0|[1-9][0-9]{0,5})");
  private static final Pattern CURRENT = Pattern.compile("\\*\\*Milestone:\\*\\*\\s*(M[0-9]+)");

  /** The tokens on the road, in order. */
  public static List<Integer> road() {
    return ROAD;
  }

  /** The road's last token, for an internal operation that intentionally reads every part. */
  public static int last() {
    return ROAD.getLast();
  }

  /** Compares two token numbers by their positions on the road. */
  public static int compare(int left, int right) {
    return Integer.compare(position(left), position(right));
  }

  public static boolean isBefore(int left, int right) {
    return compare(left, right) < 0;
  }

  public static boolean isAtMost(int left, int right) {
    return compare(left, right) <= 0;
  }

  public static boolean isAtLeast(int left, int right) {
    return compare(left, right) >= 0;
  }

  public static boolean isAfter(int left, int right) {
    return compare(left, right) > 0;
  }

  private static int position(int milestone) {
    int position = ROAD.indexOf(milestone);
    if (position < 0) {
      throw new IllegalArgumentException("M" + milestone + " is not a milestone on the road (" + roadText() + ")");
    }
    return position;
  }

  private static String roadText() {
    return String.join(", ", ROAD.stream().map(n -> "M" + n).toList());
  }

  /** The first road token after {@code **Milestone:**} in {@code STATUS.md}. */
  public static int current(Path repo) {
    Path status = repo.resolve("STATUS.md");
    try {
      Matcher m = CURRENT.matcher(Files.readString(status));
      if (!m.find()) {
        throw new IllegalStateException(status + ": no '**Milestone:** M<n>' line");
      }
      int milestone = parse(m.group(1));
      if (milestone < 0) {
        throw new IllegalStateException(status + ": malformed milestone '" + m.group(1) + "': expected one of " + roadText());
      }
      return milestone;
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /** Parses a road token; {@code -1} if {@code text} is malformed or off the road. */
  public static int parse(String text) {
    Matcher m = TOKEN.matcher(text);
    if (!m.matches()) {
      return -1;
    }
    int milestone = Integer.parseInt(m.group(1));
    return ROAD.contains(milestone) ? milestone : -1;
  }
}
