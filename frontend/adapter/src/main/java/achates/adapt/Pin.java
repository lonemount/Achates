package achates.adapt;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The pin of the source of the public programs: the table {@code [sv_benchmarks]} of {@code versions.toml} (decision "M4-T8b"): the repository, the commit
 * every program is taken at, and the sets the adapter reads by default.
 *
 * @param url the repository the programs come from
 * @param commit the commit of the checkout; a copy names it in its {@code SOURCE.md}
 * @param sets the sets of {@code java/} that M4 mines (catalog section 7)
 */
public record Pin(String url, String commit, List<String> sets) {

  /** Reads {@code [sv_benchmarks]} of a {@code versions.toml}. */
  public static Pin read(Path versionsToml) throws IOException {
    String toml = Files.readString(versionsToml).replace("\r\n", "\n");
    Matcher table = Pattern.compile("(?m)^\\[sv_benchmarks][ \\t]*(?:#.*)?$").matcher(toml);
    if (!table.find()) {
      throw new IOException(versionsToml + " has no [sv_benchmarks] table");
    }
    String body = toml.substring(table.end());
    int next = body.indexOf("\n[");
    if (next >= 0) {
      body = body.substring(0, next);
    }
    String commit = value(body, "commit");
    if (!commit.matches("[0-9a-f]{40}")) {
      throw new IOException("[sv_benchmarks] commit is not a full commit hash: " + commit);
    }
    List<String> sets = List.of(value(body, "sets").split(",\\s*"));
    return new Pin(value(body, "url"), commit, sets);
  }

  private static String value(String body, String key) throws IOException {
    Matcher m = Pattern.compile("(?m)^" + key + "\\s*=\\s*\"([^\"]*)\"").matcher(body);
    if (!m.find()) {
      throw new IOException("[sv_benchmarks] has no " + key);
    }
    return m.group(1);
  }
}
