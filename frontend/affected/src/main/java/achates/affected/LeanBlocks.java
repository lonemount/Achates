package achates.affected;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The generated {@code Funs.lean} and {@code Bridge.lean} (docs/naming.md, "Generated code") hold one block per method, which starts
 * at the comment that names the method: {@code -- <id> (<compiler>)} in {@code Funs}, {@code -- <id>: one input line ...} in
 * {@code Bridge}. The key {@code ""} holds what comes before the first block (the imports and options).
 */
final class LeanBlocks {
  private LeanBlocks() {}

  private static final Pattern MARKER = Pattern.compile("^-- (\\S+#\\S*)(?::| \\()");

  static Map<String, String> split(String text) {
    Map<String, StringBuilder> blocks = new LinkedHashMap<>();
    StringBuilder cur = new StringBuilder();
    blocks.put("", cur);
    for (String line : text.split("\n", -1)) {
      Matcher m = MARKER.matcher(line);
      if (m.find()) {
        cur = blocks.computeIfAbsent(m.group(1), k -> new StringBuilder());
      }
      cur.append(line).append('\n');
    }
    Map<String, String> out = new LinkedHashMap<>();
    blocks.forEach((k, v) -> out.put(k, v.toString()));
    return out;
  }
}
