package achates.adapt;

import achates.license.LicenseMatcher;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The licenses a text names, for rule 3 of {@code docs/promise/licenses.md} section 2: none of the header of a copied file, a README, {@code COPYRIGHT} or
 * {@code NOTICE} file or the package metadata may name a license other than one a covering license file states.
 *
 * <p>The scan reads three things: an {@code SPDX-License-Identifier} line, a license's name or URL from a table (below), and a block of comment that is the
 * text of a license (the matcher decides which). In a text read strictly (a header, a README) any other word of license ({@code licen[sc]}) that the
 * recognised names do not account for makes the text {@code unclear}: the program is skipped, as the promise says of what it cannot decide. A license named
 * in words that the table does not know and that no such word accompanies is the one thing this scan misses; {@code docs/licenses.md} section 4 says so.
 *
 * @param ids the identifiers named, in order of first appearance. A family or a statement the table cannot give one identifier is {@code BSD} (a BSD
 *     license of no stated clause count), {@code public-domain}, or {@code other:<name>}; none of them is a listed license, and {@link #covered} says when a
 *     covering license makes them harmless
 * @param choices the lists of identifiers of each SPDX expression that is a choice ({@code A OR B})
 * @param unclear why the text could not be read, one entry each; empty when it could
 */
record Mentions(Set<String> ids, List<List<String>> choices, List<String> unclear) {

  private static final String MARK = "\u0001";

  private record Name(Pattern pattern, String id) {}

  private static Name name(String regex, String id) {
    return new Name(Pattern.compile(regex), id);
  }

  /** In the order they are tried: the longer names first. */
  private static final List<Name> NAMES = List.of(
      name("\\bApache(?:[ -]Software)?(?:[ -]License)?,?[ -]*(?:Version |version |v|V)?2(?:\\.0)?\\b", "Apache-2.0"),
      name("\\bApache(?:[ -]Software)?(?:[ -]License)?,?[ -]*(?:Version |version |v|V)?1(?:\\.\\d)?\\b", "other:Apache-1"),
      name("\\bApache(?:[ -]Software)? License\\b", "other:Apache"),
      name("\\bMIT-0\\b", "other:MIT-0"),
      name("\\b0BSD\\b", "other:0BSD"),
      name("\\bMIT\\b", "MIT"),
      name("\\b(?:BSD[- ]4-[Cc]lause|4-[Cc]lause BSD|four-clause BSD)\\b", "other:BSD-4-Clause"),
      name("\\b(?:BSD[- ]3-[Cc]lause|3-[Cc]lause BSD|three-clause BSD|[Nn]ew BSD|[Rr]evised BSD|Modified BSD)\\b", "BSD-3-Clause"),
      name("\\b(?:BSD[- ]2-[Cc]lause|2-[Cc]lause BSD|two-clause BSD|[Ss]implified BSD|FreeBSD)\\b", "BSD-2-Clause"),
      name("\\bBSD\\b", "BSD"),
      name("\\bISC\\b", "ISC"),
      name("\\bCC0(?:-1\\.0)?\\b|\\bCC-0\\b", "CC0-1.0"),
      name("\\bCreative Commons\\b", "other:Creative Commons"),
      name("\\bUnlicense\\b", "Unlicense"),
      name("\\bGNU (?:Lesser |Library |Affero )?General Public License\\b|\\b[AL]?GPL(?:-?v?\\d(?:\\.\\d)?\\+?(?:-only|-or-later)?)?\\b", "other:GPL"),
      name("\\bEclipse Public License\\b|\\bEPL\\b", "other:EPL"),
      name("\\bMozilla Public License\\b|\\bMPL\\b", "other:MPL"),
      name("\\bCommon Development and Distribution License\\b|\\bCDDL\\b", "other:CDDL"),
      name("\\bCommon Public License\\b|\\bCPL\\b", "other:CPL"),
      name("\\bNASA Open Source Agreement\\b", "other:NOSA"),
      name("\\bArtistic License\\b", "other:Artistic"),
      name("\\bBoost Software License\\b|\\bBSL-1\\.0\\b", "other:BSL"),
      name("\\bWTFPL\\b", "other:WTFPL"),
      name("\\bzlib(?:/libpng)? [Ll]icense\\b", "other:zlib"),
      name("(?i)\\bpublic[ -]domain\\b", "public-domain"));

  private static final Pattern SPDX_TAG = Pattern.compile("SPDX-License-Identifier:[ \\t]*([^\\r\\n]*)");
  private static final Pattern URL = Pattern.compile("https?://[^\\s\"'<>)\\]]+");
  private static final Pattern WORD = Pattern.compile("(?i)licen[sc]");
  /** A block of comment that holds the text of a license: it must then be the text of a listed one. */
  private static final Pattern GRANT = Pattern.compile("(?i)Redistribution and use in source|Permission is hereby granted|Permission to use, copy, modify|free and unencumbered software");

  /**
   * The names in {@code text}.
   *
   * @param strict whether a word of license that the names do not account for makes the text unclear (a header, a README, a metadata file)
   * @param matcher decides a block of comment that is a license's text; null leaves such a block unclear
   * @param comments the blocks of comment of a Java header, as text; null for a file that is not Java (the whole text is tried as one block)
   */
  static Mentions scan(String text, boolean strict, LicenseMatcher matcher, List<String> comments) {
    Set<String> ids = new LinkedHashSet<>();
    List<List<String>> choices = new ArrayList<>();
    List<String> unclear = new ArrayList<>();
    String t = text;

    // SPDX tags
    Matcher tag = SPDX_TAG.matcher(t);
    StringBuilder rest = new StringBuilder();
    int last = 0;
    while (tag.find()) {
      rest.append(t, last, tag.start()).append(' ');
      last = tag.end();
      String expr = tag.group(1).replaceAll("(\\*/|-->|\\*+/?)\\s*$", "").strip();
      spdx(expr, ids, choices, unclear);
    }
    rest.append(t, last, t.length());
    // The decoration of a comment (the `//`, ` * ` and `#` that begin its lines) and the line breaks do not separate the words of a name.
    t = rest.toString().replaceAll("(?m)^[ \\t]*(?://+|/\\*+|\\*+/?|#+)[ \\t]?", " ").replaceAll("\\*+/", " ").replaceAll("\\s+", " ");

    // URLs
    Matcher url = URL.matcher(t);
    rest = new StringBuilder();
    last = 0;
    while (url.find()) {
      rest.append(t, last, url.start()).append(' ');
      last = url.end();
      String u = url.group();
      String id = urlLicense(u);
      if (id != null) {
        ids.add(id);
      } else if (WORD.matcher(u).find()) {
        unclear.add("a URL that names a license the table does not know: " + u);
      }
    }
    rest.append(t, last, t.length());
    t = rest.toString();

    // The names. Each is replaced by a mark, in the order of NAMES, so that a longer name is not read as a shorter one.
    for (Name n : NAMES) {
      Matcher m = n.pattern().matcher(t);
      if (m.find()) {
        ids.add(n.id());
        t = m.replaceAll(MARK);
      }
    }
    // Words that only introduce or follow a recognised name.
    t = t.replaceAll("(?i)\\blicen[sc]e[sd]?\\s*:\\s*" + MARK, MARK)
        .replaceAll("(?i)\\blicen[sc]ed\\s+under\\s+(?:the\\s+|this\\s+|a\\s+)?" + MARK, MARK)
        .replaceAll("(?i)\\b(?:the\\s+|this\\s+)?" + MARK + "\\s*,?\\s*(?:licen[sc]e[sd]?|licensing)\\b", MARK);
    // "the License" of a license's own wording, and a pointer to a file called LICENSE.
    t = t.replaceAll("\\b(?:[Tt]he|[Tt]his|[Tt]hat|[Ss]ee)\\s+[\"\u201c]?License[\"\u201d]?", " ")
        .replaceAll("[\"\u201c]License[\"\u201d]", " ")
        .replaceAll("\\S*LICEN[SC]E\\S*", " ");
    if (strict) {
      Matcher w = WORD.matcher(t);
      if (w.find()) {
        unclear.add("a word of license that no known name accounts for: \"" + context(t, w.start()) + "\"");
      }
    }

    // A block that is a license's text.
    List<String> blocks = comments != null ? comments : List.of(text);
    for (String block : blocks) {
      if (GRANT.matcher(block).find()) {
        if (matcher == null) {
          unclear.add("a license's text that is not read");
          continue;
        }
        switch (matcher.decide(block)) {
          case LicenseMatcher.Listed l -> ids.add(l.id());
          case LicenseMatcher.Unclear u -> unclear.add("a block that reads as a license's text and is not a listed license: " + u.reason());
        }
      }
    }
    return new Mentions(ids, choices, unclear);
  }

  private static String context(String t, int at) {
    int from = Math.max(0, at - 30);
    int to = Math.min(t.length(), at + 50);
    return t.substring(from, to).replace(MARK, "<name>").replaceAll("\\s+", " ").strip();
  }

  private static void spdx(String expr, Set<String> ids, List<List<String>> choices, List<String> unclear) {
    if (expr.isEmpty()) {
      unclear.add("an empty SPDX-License-Identifier");
      return;
    }
    if (expr.contains("(") || expr.contains(")")) {
      unclear.add("an SPDX expression with parentheses: " + expr);
      return;
    }
    List<String> toks = new ArrayList<>(List.of(expr.split("\\s+")));
    List<String> these = new ArrayList<>();
    boolean or = false;
    boolean and = false;
    for (int i = 0; i < toks.size(); i++) {
      String tk = toks.get(i);
      switch (tk) {
        case "OR" -> or = true;
        case "AND" -> and = true;
        case "WITH" -> {
          if (i + 1 < toks.size() && !these.isEmpty()) {
            these.set(these.size() - 1, these.get(these.size() - 1) + " WITH " + toks.get(i + 1));
            i++;
          }
        }
        default -> these.add(tk);
      }
    }
    if (or && and) {
      unclear.add("an SPDX expression that mixes AND and OR: " + expr);
      return;
    }
    for (String id : these) {
      ids.add(LicenseMatcher.ALLOWLIST.contains(id) ? id : "other:" + id);
    }
    if (or) {
      choices.add(these.stream().map(id -> LicenseMatcher.ALLOWLIST.contains(id) ? id : "other:" + id).toList());
    }
  }

  private static String urlLicense(String url) {
    String u = url.toLowerCase(java.util.Locale.ROOT);
    if (u.matches("https?://(?:www\\.)?apache\\.org/licenses/license-2\\.0(?:\\.txt|\\.html)?[.,;]*")) {
      return "Apache-2.0";
    }
    if (u.matches("https?://(?:www\\.)?apache\\.org/licenses/license-1.*")) {
      return "other:Apache-1";
    }
    if (u.matches("https?://opensource\\.org/licenses?/mit(?:[-/.].*)?")) {
      return "MIT";
    }
    if (u.matches("https?://opensource\\.org/licenses?/bsd-3-clause.*")) {
      return "BSD-3-Clause";
    }
    if (u.matches("https?://opensource\\.org/licenses?/bsd-2-clause.*")) {
      return "BSD-2-Clause";
    }
    if (u.matches("https?://opensource\\.org/licenses?/isc.*")) {
      return "ISC";
    }
    if (u.matches("https?://(?:www\\.)?gnu\\.org/(?:licenses|copyleft).*")) {
      return "other:GPL";
    }
    if (u.matches("https?://(?:www\\.)?eclipse\\.org/legal/epl.*")) {
      return "other:EPL";
    }
    if (u.matches("https?://(?:www\\.)?mozilla\\.org/(?:en-us/)?mpl.*")) {
      return "other:MPL";
    }
    return null;
  }

  /**
   * Whether {@code id}, named by a text, is a license that the covering license files state. A listed identifier is stated when a file is it; the family
   * {@code BSD} when one is a 2-clause or 3-clause BSD; {@code public-domain} when one is {@code CC0-1.0} or {@code Unlicense} (rule 5); no {@code other:} name is.
   */
  static boolean covered(String id, Set<String> covering) {
    return switch (id) {
      case "BSD" -> covering.contains("BSD-2-Clause") || covering.contains("BSD-3-Clause");
      case "public-domain" -> covering.contains("CC0-1.0") || covering.contains("Unlicense");
      default -> covering.contains(id);
    };
  }
}
