package achates.fixture;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** A {@code method:} selector (docs/fixture-format.md section 4): {@code [Class#]name[(desc)]}, last part of name may be {@code -*} or {@code $*}. */
public record Selector(String cls, String name, boolean wildcard, String desc) {
  static final String TYPE = "(?:\\[*(?:[BCDFIJSZ]|L[^;\\[()]+;))";
  public static final Pattern DESC = Pattern.compile("\\(" + TYPE + "*\\)(?:V|" + TYPE + ")");
  private static final Pattern SELECTOR =
      Pattern.compile(
          "(?:([A-Za-z_$][A-Za-z0-9_$.]*)#)?(<init>|<clinit>|[A-Za-z_$][A-Za-z0-9_$-]*?(?:[-$]\\*)?)(\\(.*)?");

  /** Parses {@code text}; {@code null} if it is not a selector. */
  public static Selector parse(String text) {
    Matcher m = SELECTOR.matcher(text);
    if (!m.matches()) {
      return null;
    }
    String name = m.group(2);
    String desc = m.group(3);
    if (desc != null && !DESC.matcher(desc).matches()) {
      return null;
    }
    boolean wildcard = name.endsWith("-*") || name.endsWith("$*");
    if (wildcard) {
      name = name.substring(0, name.length() - 1); // keep the separator: the prefix is "add-" for "add-*"
    }
    return new Selector(m.group(1), name, wildcard, desc);
  }

  /** True if a method named {@code actual} is selected by the name part. */
  public boolean matchesName(String actual) {
    if (!wildcard) {
      return actual.equals(name);
    }
    return actual.startsWith(name) && actual.length() > name.length();
  }
}
