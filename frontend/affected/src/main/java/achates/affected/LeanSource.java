package achates.affected;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * A reading of Lean source that is just good enough to say which definitions a change touches: comments are dropped, the file is
 * cut into commands at the commands that start in column 0, and every command is a named definition ({@code def}, {@code abbrev},
 * {@code theorem}) or context. It is not a parser of Lean. The way it errs is the safe
 * one: a name is taken to refer to every definition it could mean, and a command it does not understand is context.
 *
 * <p>A <em>named definition</em> is a {@code def}, {@code abbrev}, {@code theorem} or {@code lemma} with a name. Everything else
 * (structures, inductives, classes, instances, {@code open}, {@code set_option}, {@code variable}, macros, imports) is
 * <em>context</em>: a change to it can change the meaning of any definition of the module and of the modules that import it.
 */
final class LeanSource {
  private LeanSource() {}

  /** A named definition: its qualified name, its text without comments and with white space collapsed, and the names it mentions. */
  record Decl(String name, String text, Set<String> tokens) {}

  /** The reading of one module. {@code context} holds the commands that are not named definitions, each with the namespace it was written in. */
  record Module(String name, List<String> imports, List<Decl> decls, List<String> context) {}

  /**
   * A line that starts a command: an attribute, a {@code #} command, or any word in column 0 that is not a continuation word. The
   * reader keeps no list of the commands and modifiers Lean has, so a keyword it has never seen (a macro such as {@code sealed def})
   * starts a command of its own, and is context unless the rule for definitions below accepts it.
   */
  private static final Pattern COMMAND = Pattern.compile("^(?:@\\[|#|(?!(?:where|termination_by|decreasing_by|partial_fixpoint|with|then|else|by|from|at|in)\\b)[A-Za-z_])");
  private static final Pattern ATTRS = Pattern.compile("^(?:@\\[[^\\]]*\\]\\s*)+$");
  private static final Pattern HEAD = Pattern.compile("^(?:@\\[[^\\]]*\\]\\s*)*(.*)$", Pattern.DOTALL);
  /** The words that can stand before a definition's name: {@code def}, {@code abbrev}, {@code theorem}, {@code lemma}. */
  private static final Set<String> DEFINING = Set.of("def", "abbrev", "theorem", "lemma");
  private static final Pattern LEADING_WORDS = Pattern.compile("^((?:[a-z_]+ )*)");
  private static final Pattern TOKEN = Pattern.compile("[\\p{L}_][\\p{L}\\p{N}_'.!?]*");

  /** The module name of a path under {@code lean/}: {@code AchatesExec/Java/Prim.lean} is {@code AchatesExec.Java.Prim}. */
  static String moduleOf(String pathUnderLean) {
    String p = pathUnderLean.endsWith(".lean") ? pathUnderLean.substring(0, pathUnderLean.length() - 5) : pathUnderLean;
    return p.replace('/', '.');
  }

  /** {@code text} with comments removed: {@code --} to the end of the line and {@code /- -/} (nested), leaving strings alone. */
  static String stripComments(String text) {
    StringBuilder out = new StringBuilder(text.length());
    int n = text.length();
    int i = 0;
    while (i < n) {
      char c = text.charAt(i);
      if (c == '"') {
        int j = i + 1;
        while (j < n && text.charAt(j) != '"') {
          j += text.charAt(j) == '\\' ? 2 : 1;
        }
        j = Math.min(n, j + 1);
        out.append(text, i, j);
        i = j;
      } else if (c == '\'' && !(i > 0 && (Character.isLetterOrDigit(text.charAt(i - 1)) || text.charAt(i - 1) == '_' || text.charAt(i - 1) == '\''))
          && charLiteralEnd(text, i) > 0) {
        int j = charLiteralEnd(text, i);
        out.append(text, i, j);
        i = j;
      } else if (c == '-' && i + 1 < n && text.charAt(i + 1) == '-') {
        while (i < n && text.charAt(i) != '\n') {
          i++;
        }
      } else if (c == '/' && i + 1 < n && text.charAt(i + 1) == '-') {
        int depth = 1;
        i += 2;
        while (i < n && depth > 0) {
          if (text.startsWith("/-", i)) {
            depth++;
            i += 2;
          } else if (text.startsWith("-/", i)) {
            depth--;
            i += 2;
          } else {
            if (text.charAt(i) == '\n') {
              out.append('\n');
            }
            i++;
          }
        }
        out.append(' ');
      } else {
        out.append(c);
        i++;
      }
    }
    return out.toString();
  }

  /** The index after a character literal that starts at {@code i} (an apostrophe), or -1 when it is not one. */
  private static int charLiteralEnd(String t, int i) {
    int n = t.length();
    if (i + 2 < n && t.charAt(i + 1) != '\\' && t.charAt(i + 1) != '\'' && t.charAt(i + 2) == '\'') {
      return i + 3;
    }
    if (i + 3 < n && t.charAt(i + 1) == '\\') {
      int j = i + 2;
      while (j < n && j < i + 8 && t.charAt(j) != '\'') {
        j++;
      }
      return j < n && t.charAt(j) == '\'' ? j + 1 : -1;
    }
    return -1;
  }

  /** The reading of the module {@code name} whose source is {@code source}. */
  static Module parse(String name, String source) {
    String text = stripComments(source);
    List<String> chunks = new ArrayList<>();
    StringBuilder cur = null;
    for (String line : text.split("\n", -1)) {
      boolean starts = !line.isEmpty() && COMMAND.matcher(line).find();
      if (starts && (cur == null || !ATTRS.matcher(cur.toString().strip()).matches())) {
        if (cur != null) {
          chunks.add(cur.toString());
        }
        cur = new StringBuilder();
      }
      if (cur != null) {
        cur.append(line).append('\n');
      }
    }
    if (cur != null) {
      chunks.add(cur.toString());
    }
    List<String> imports = new ArrayList<>();
    List<Decl> decls = new ArrayList<>();
    List<String> context = new ArrayList<>();
    List<String> scopes = new ArrayList<>();   // one entry per open namespace or section; "" for a section
    for (String chunk : chunks) {
      String norm = chunk.strip().replaceAll("\\s+", " ");
      String[] head = head(norm);
      String kw = head[0];
      String rest = head[1];
      switch (kw) {
        case "import" -> imports.add(rest.strip());
        case "namespace" -> scopes.add(rest.strip());
        case "section" -> scopes.add("");
        case "end" -> {
          if (!scopes.isEmpty()) {
            scopes.remove(scopes.size() - 1);
          }
        }
        case "def", "abbrev", "theorem", "lemma" -> {
          Matcher nm = Pattern.compile("^([^\\s:({\\[]+)").matcher(rest);
          if (nm.find()) {
            String n = nm.group(1);
            String qualified = n.startsWith("_root_.") ? n.substring(7) : prefix(scopes) + n;
            decls.add(new Decl(qualified, norm, tokens(norm)));
          } else {
            context.add(namespace(scopes) + "|" + norm);
          }
        }
        default -> context.add(namespace(scopes) + "|" + norm);
      }
    }
    return new Module(name, imports, decls, context);
  }

  /**
   * The keyword of a command and the text after it, once the attributes are dropped. The rule for a definition is by shape, not by a
   * list of modifiers: the command starts with lower-case words, and one of them is {@code def}, {@code abbrev}, {@code theorem} or
   * {@code lemma} ({@code def}, {@code private def}, {@code partial def}, {@code sealed def}, ...); the words before it are its modifiers
   * and the next one is its name. A command that starts with {@code import}, {@code namespace}, {@code section} or {@code end} is that
   * command. For any other command the first word is its keyword, and the caller takes it as context.
   */
  private static String[] head(String norm) {
    Matcher m = HEAD.matcher(norm);
    String body = m.matches() ? m.group(1) : norm;
    Matcher w = LEADING_WORDS.matcher(body + " ");
    String[] words = w.find() ? w.group(1).strip().split(" ") : new String[] {""};
    String first = words[0];
    if (!Set.of("import", "namespace", "section", "end").contains(first)) {
      int pos = 0;
      for (String word : words) {
        pos += word.length() + 1;
        if (DEFINING.contains(word)) {
          return new String[] {"def", body.substring(Math.min(pos, body.length()))};
        }
      }
    }
    return new String[] {first, body.substring(Math.min(first.length() + 1, body.length()))};
  }

  private static String namespace(List<String> scopes) {
    return String.join(".", scopes.stream().filter(s -> !s.isEmpty()).toList());
  }

  private static String prefix(List<String> scopes) {
    String ns = namespace(scopes);
    return ns.isEmpty() ? "" : ns + ".";
  }

  /** The identifiers of {@code text}, as written ({@code Java.iadd}, {@code a.sdiv}), without a leading {@code _root_.}. */
  static Set<String> tokens(String text) {
    Set<String> out = new LinkedHashSet<>();
    Matcher m = TOKEN.matcher(text);
    while (m.find()) {
      String t = m.group();
      while (t.endsWith(".")) {
        t = t.substring(0, t.length() - 1);
      }
      if (t.startsWith("_root_.")) {
        t = t.substring(7);
      }
      if (!t.isEmpty()) {
        out.add(t);
      }
    }
    return out;
  }

  /** Resolves the names a text mentions to the definitions they can mean. */
  static final class Index {
    private final Map<String, List<String>> byLast = new HashMap<>();

    Index(Iterable<String> names) {
      for (String n : names) {
        byLast.computeIfAbsent(n.substring(n.lastIndexOf('.') + 1), k -> new ArrayList<>()).add(n);
      }
    }

    /**
     * The definitions {@code tokens} can refer to: for a token {@code a.b.c}, a definition called {@code a.b.c}, {@code b.c} or
     * {@code c}, or one whose name ends in {@code .a.b.c}, {@code .b.c} or {@code .c}. The shorter forms stand for a namespace that is
     * open and for dot notation on a local ({@code r.bind}); they mean that a definition is taken for one that merely has the same
     * last name, which only makes a selection larger.
     */
    Set<String> resolve(Set<String> tokens) {
      Set<String> out = new LinkedHashSet<>();
      for (String t : tokens) {
        String[] parts = t.split("\\.");
        for (int k = 0; k < parts.length; k++) {
          String suffix = String.join(".", java.util.Arrays.copyOfRange(parts, k, parts.length));
          for (String name : byLast.getOrDefault(parts[parts.length - 1], List.of())) {
            if (name.equals(suffix) || name.endsWith("." + suffix)) {
              out.add(name);
            }
          }
        }
      }
      return out;
    }
  }
}
