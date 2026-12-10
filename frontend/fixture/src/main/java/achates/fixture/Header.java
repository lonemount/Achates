package achates.fixture;

import java.util.List;

/** A parsed fixture header: the parts, in file order (one implicit part, or one per {@code method:} line). */
public record Header(List<Part> parts, Stop stop, List<String> entry) {
  public Header(List<Part> parts) { this(parts, null, List.of()); }
  public record Stop(String cls, String rule, int line) {}
}
