package achates.license;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Decides, mechanically, which license of the allowlist a license file's text is, under the SPDX License List Matching Guidelines at the version that
 * {@code versions.toml} pins ({@code docs/promise/licenses.md} section 2, rule 2). {@code docs/licenses.md} says how each guideline is read.
 *
 * <p>The answer is {@link Listed} when exactly one entry of the allowlist matches the whole text, and {@link Unclear} in every other case: no entry
 * matches, two do, the text is empty. The program the file covers is skipped on an {@code Unclear}. Nothing here is a judgment: a text that is not covered by
 * a guideline does not match.
 *
 * <p>Where the guidelines leave room, this reads the narrower way, because an answer of {@code Unclear} costs a program and a wrong {@code Listed} costs
 * the claim:
 * <ul>
 *   <li>replaceable text that is any text ({@code .*}, {@code .+}, {@code .{0,N}}: a name, a copyright notice) is at most 60 tokens, or N characters, and
 *       holds no word of a grant, an obligation or a condition; a copyright notice must hold the mark {@code copyright};
 *   <li>a list item (the template's {@code bullet}) is a number, a letter or a numeral with its marks, or nothing;
 *   <li>a title is ignored when a whole line is the title of the license under test, and nothing else is.
 * </ul>
 */
public final class LicenseMatcher {
  /** The answer. */
  public sealed interface Decision permits Listed, Unclear {}

  /** The text is the license {@code id}, on the allowlist. */
  public record Listed(String id) implements Decision {}

  /** The matcher does not decide; {@code reason} says why. */
  public record Unclear(String reason) implements Decision {}

  /** The allowlist of {@code docs/promise/licenses.md} section 1, in the order of that table. */
  public static final List<String> ALLOWLIST = List.of("MIT", "BSD-2-Clause", "BSD-3-Clause", "Apache-2.0", "ISC", "CC0-1.0", "Unlicense");

  /** The version of the SPDX License List the resources are at; {@code versions.toml} pins the same, and a test compares them. */
  public static final String SPDX_VERSION = "3.29.0";

  private static final Set<String> DENIED = Set.of("permission", "permit", "permitted", "grant", "granted", "license", "licence", "licensed", "may", "must",
      "shall", "not", "no", "without", "provided", "condition", "conditions", "terms", "agree", "restrict", "restricted", "prohibit", "prohibited", "forbid",
      "forbidden", "commercial", "only", "warranty", "warranties", "liability", "liable");

  private static LicenseMatcher pinned;

  private final Map<String, Template> templates = new LinkedHashMap<>();
  private final Map<String, List<List<String>>> titles = new LinkedHashMap<>();

  private LicenseMatcher() {
    for (String id : ALLOWLIST) {
      templates.put(id, Template.parse(id, resource("/spdx/template/" + id + ".template.txt")));
      titles.put(id, new ArrayList<>());
    }
    for (String line : resource("/spdx/titles.txt").split("\n")) {
      if (line.isBlank() || line.startsWith("#")) {
        continue;
      }
      String[] f = line.split("\t", 2);
      if (f.length != 2 || !titles.containsKey(f[0])) {
        throw new IllegalStateException("spdx/titles.txt: unreadable line: " + line);
      }
      titles.get(f[0]).add(words(Words.canonical(f[1])));
    }
  }

  /** The matcher at the pinned version of the list. */
  public static synchronized LicenseMatcher pinned() {
    if (pinned == null) {
      pinned = new LicenseMatcher();
    }
    return pinned;
  }

  /** The text of a template, as the matcher reads it: for the tests. */
  static String resource(String name) {
    try (InputStream in = LicenseMatcher.class.getResourceAsStream(name)) {
      if (in == null) {
        throw new IllegalStateException(name + " is missing from the jar");
      }
      return new String(in.readAllBytes(), StandardCharsets.UTF_8);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /** Decides what the text of a license file is. */
  public Decision decide(String text) {
    String prepared = Words.prepare(text, true);
    if (Words.raw(prepared).isEmpty()) {
      return new Unclear("the file is empty");
    }
    List<String> hits = new ArrayList<>();
    for (String id : ALLOWLIST) {
      if (matches(id, prepared)) {
        hits.add(id);
      }
    }
    if (hits.size() == 1) {
      return new Listed(hits.get(0));
    }
    if (hits.isEmpty()) {
      return new Unclear("the text matches no listed license (" + String.join(", ", ALLOWLIST) + ")");
    }
    return new Unclear("the text matches more than one listed license (" + String.join(", ", hits) + ")");
  }

  /** Whether the text is, as a whole, the license {@code id}, once or once for each holder. */
  boolean matches(String id, String prepared) {
    // Once as it is, once with its title lines gone: a title may be what an omittable block of the template holds, or something the template does not.
    return matchesText(id, prepared) || matchesText(id, withoutTitles(id, prepared));
  }

  private boolean matchesText(String id, String prepared) {
    Text t = new Text(prepared);
    int n = t.w.length;
    BitSet visited = new BitSet(n + 1);
    BitSet starts = new BitSet(n + 1);
    starts.set(0);
    while (!starts.isEmpty()) {
      visited.or(starts);
      BitSet ends = run(templates.get(id).nodes(), starts, t);
      if (ends.get(n)) {
        return true;
      }
      ends.andNot(visited);
      ends.clear(n);
      starts = ends;
    }
    return false;
  }

  /** Where the first copy of the license {@code id} stops matching the text: the node of the template that no reading of the text passes, and the text there. */
  String stall(String id, String prepared) {
    Text t = new Text(prepared);
    BitSet cur = new BitSet();
    cur.set(0);
    int k = 0;
    for (Template.Node node : templates.get(id).nodes()) {
      BitSet next = step(node, cur, t);
      if (next.isEmpty()) {
        int at = cur.length() - 1;
        StringBuilder near = new StringBuilder();
        for (int i = at; i < Math.min(t.w.length, at + 8); i++) {
          near.append(t.w[i]).append(' ');
        }
        return "node " + k + " (" + node.getClass().getSimpleName() + (node instanceof Template.Lit l ? " " + l.words().subList(0, Math.min(8, l.words().size())) : "")
            + ") fails after token " + at + ", at: " + near;
      }
      cur = next;
      k++;
    }
    return "the template is matched up to token " + (cur.length() - 1) + " of " + t.w.length;
  }

  /** The prepared text with every line that is, as a whole, a title of the license {@code id} blank. */
  private String withoutTitles(String id, String prepared) {
    StringBuilder b = new StringBuilder();
    for (String line : prepared.split("\n", -1)) {
      String core = line.replaceAll("^[\\s#=*_]+|[\\s#=*_]+$", "");
      boolean title = isTitle(id, core);
      if (!title && core.length() > 2 && (core.startsWith("(") && core.endsWith(")") || core.startsWith("[") && core.endsWith("]"))) {
        title = isTitle(id, core.substring(1, core.length() - 1));
      }
      b.append(title ? "" : line).append('\n');
    }
    return b.toString();
  }

  private boolean isTitle(String id, String core) {
    if (core.isBlank()) {
      return false;
    }
    List<String> w = words(Words.canonical(core));
    if (w.size() > 1 && w.get(0).equals("the")) {
      w = w.subList(1, w.size());
    }
    for (List<String> t : titles.get(id)) {
      if (t.equals(w)) {
        return true;
      }
    }
    return false;
  }

  private static List<String> words(List<Words.Tok> toks) {
    List<String> w = new ArrayList<>(toks.size());
    for (Words.Tok t : toks) {
      w.add(t.word());
    }
    return w;
  }

  /** The prepared text, as tokens with their spans. */
  private static final class Text {
    final String s;
    final String[] w;
    final int[] start;
    final int[] end;

    Text(String s) {
      this.s = s;
      List<Words.Tok> toks = Words.canonical(s);
      w = new String[toks.size()];
      start = new int[toks.size()];
      end = new int[toks.size()];
      for (int i = 0; i < w.length; i++) {
        w[i] = toks.get(i).word();
        start[i] = toks.get(i).start();
        end[i] = toks.get(i).end();
      }
    }
  }

  /** The positions at which the nodes can end, when they begin at any position of {@code from}. */
  private static BitSet run(List<Template.Node> nodes, BitSet from, Text t) {
    BitSet cur = from;
    for (Template.Node node : nodes) {
      if (cur.isEmpty()) {
        return cur;
      }
      cur = step(node, cur, t);
    }
    return cur;
  }

  private static BitSet step(Template.Node node, BitSet cur, Text t) {
    int n = t.w.length;
    BitSet next = new BitSet(n + 1);
    switch (node) {
      case Template.Lit lit -> {
        int k = lit.words().size();
        for (int p = cur.nextSetBit(0); p >= 0; p = cur.nextSetBit(p + 1)) {
          if (p + k > n) {
            continue;
          }
          boolean ok = true;
          for (int j = 0; j < k && ok; j++) {
            ok = t.w[p + j].equals(lit.words().get(j));
          }
          if (ok) {
            next.set(p + k);
          }
        }
      }
      case Template.Opt opt -> {
        next.or(cur);
        next.or(run(opt.body(), cur, t));
      }
      case Template.Var v -> {
        for (int p = cur.nextSetBit(0); p >= 0; p = cur.nextSetBit(p + 1)) {
          spans(v, p, t, next);
        }
      }
    }
    return next;
  }

  /** Adds to {@code out} every position at which a replaceable text that begins at token {@code p} can end. */
  private static void spans(Template.Var v, int p, Text t, BitSet out) {
    int n = t.w.length;
    if (accepts(v, t, p, p, 0, 0)) {
      out.set(p);
    }
    for (int q = p + 1; q <= n && q - p <= v.maxTokens(); q++) {
      int a = t.start[p];
      int b = t.end[q - 1];
      if (b - a > v.maxChars()) {
        break;
      }
      if (accepts(v, t, p, q, a, b)) {
        out.set(q);
      }
    }
  }

  private static final Pattern WHITESPACE = Pattern.compile("\\s+");
  private static final Pattern BULLET_SPAN = Pattern.compile("[-*•]|\\(?(?:[0-9]{1,3}|[a-zA-Z]|[ivxlcdmIVXLCDM]{1,4})[.)]?");

  private static boolean accepts(Template.Var v, Text t, int p, int q, int a, int b) {
    if (q == p) {
      return v.kind() == Template.Kind.BULLET || v.re().matcher("").matches();
    }
    String span = t.s.substring(a, b);
    switch (v.kind()) {
      case BULLET:
        return BULLET_SPAN.matcher(span).matches();
      case GENERIC:
        if (span.length() > v.maxChars()) {
          return false;
        }
        boolean mark = false;
        for (int i = p; i < q; i++) {
          if (DENIED.contains(t.w[i])) {
            return false;
          }
          mark |= t.w[i].equals("copyright");
        }
        return !v.name().startsWith("copyright") || v.maxChars() == Integer.MAX_VALUE || mark;
      default:
        // Whitespace is one blank, on both sides of the match (guidelines, "Whitespace").
        return v.re().matcher(WHITESPACE.matcher(span).replaceAll(" ")).matches();
    }
  }
}
