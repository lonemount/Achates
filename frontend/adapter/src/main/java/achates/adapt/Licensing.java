package achates.adapt;

import achates.license.LicenseFiles;
import achates.license.LicenseMatcher;
import achates.license.Rule3Record;
import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Pattern;

/**
 * The license rules of {@code docs/promise/licenses.md} section 2 for one program: the license files that cover it (rule 1), the matcher on each (rule 2), what
 * the places of rule 3 name, and the expression of rule 4. {@code docs/licenses.md} section 4 says how each is read. Where a rule does not decide, the answer is a
 * skip (rule 2's last sentence), with a reason and the file that decided it.
 */
final class Licensing {
  private Licensing() {}

  /** One license file that covers the program, as upstream has it. */
  record CopiedFile(String name, Path source, String rel, String id) {}

  /**
   * A program that may be taken.
   *
   * @param expression the identifiers of the {@code SPDX} line, in the order of the allowlist
   * @param choice whether it is a choice ({@code A OR B}); then {@code taken} names the one this copy is under
   * @param files the license files that cover the program, and for Apache-2.0 the {@code NOTICE} file beside them
   * @param dotLicense the program's {@code <name>.license} file (rule 3's by-path files) when it has one and it names only a covering license; it is kept beside
   *     the copy; null otherwise
   * @param record what rule 3 read, for {@code SOURCE.md}
   */
  record Taken(List<String> expression, boolean choice, String taken, List<CopiedFile> files, Path dotLicense, Rule3Record.Record record) {}

  /** A program that is skipped: a code, a detail, and the file (relative to the upstream root) that decided it. */
  record Skip(String code, String detail, String file) {
    @Override
    public String toString() {
      return code + ": " + detail + " (" + file + ")";
    }
  }

  /** The answer: exactly one of the two. */
  record Result(Taken taken, Skip skip) {}

  /** The reasons so far: the first is the answer's, and when {@code more} is not null every reason goes there too (the diagnostic of {@code --all-reasons}). */
  static final class Skips {
    Skip first;
    private final List<Skip> more;
    private int count;

    Skips(List<Skip> more) {
      this.more = more;
    }

    void add(Skip s) {
      count++;
      if (more != null) {
        more.add(s);
      }
      if (first == null) {
        first = s;
      }
    }

    int count() {
      return count;
    }
  }

  private static final Pattern NOTICE = Pattern.compile("notice(?:[-._].*)?", Pattern.CASE_INSENSITIVE);

  /**
   * Applies rules 1 to 4 to the program whose source is {@code javaFile}.
   *
   * @param text the source, as read
   * @param headerEnd where the header ends: the start of the first type declaration; 0..text.length (the whole text when the source cannot be parsed)
   * @param more null; or a list that collects every reason of every rule (the diagnostic of {@code --all-reasons}), the first being the answer's
   */
  static Result decide(Upstream up, Path javaFile, String text, int headerEnd, LicenseMatcher matcher, List<Skip> more) throws IOException {
    Skips sk = new Skips(more);
    // Rule 1: the files that cover. The file's own directory, else the nearest ancestor with one, up to the root.
    List<Path> dirs = up.chain(javaFile.getParent());
    Path coverDir = null;
    List<Path> licenseFiles = List.of();
    for (int i = dirs.size() - 1; i >= 0; i--) {
      List<Path> found = up.files(dirs.get(i), LicenseFiles::isLicenseFileName);
      if (!found.isEmpty()) {
        coverDir = dirs.get(i);
        licenseFiles = found;
        break;
      }
    }
    if (coverDir == null) {
      Skip missing = new Skip("LICENSE_MISSING", "no license file covers the program, up to the root of the upstream tree", up.rel(javaFile));
      if (more == null) {
        return new Result(null, missing);
      }
      sk.add(missing);
      coverDir = javaFile.getParent();
    }
    // Rule 2: each covering file is a listed license.
    List<CopiedFile> copied = new ArrayList<>();
    Set<String> ids = new TreeSet<>((a, b) -> Integer.compare(LicenseMatcher.ALLOWLIST.indexOf(a), LicenseMatcher.ALLOWLIST.indexOf(b)));
    for (Path f : licenseFiles) {
      String t;
      try {
        t = up.readText(f);
      } catch (IOException e) {
        sk.add(new Skip("LICENSE_UNCLEAR", e.getMessage(), up.rel(f)));
        continue;
      }
      if (t == null) {
        sk.add(new Skip("LICENSE_UNCLEAR", "not valid UTF-8, so the matcher cannot read it", up.rel(f)));
        continue;
      }
      switch (matcher.decide(t)) {
        case LicenseMatcher.Listed l -> {
          ids.add(l.id());
          copied.add(new CopiedFile(f.getFileName().toString(), f, up.rel(f), l.id()));
        }
        case LicenseMatcher.Unclear u -> sk.add(new Skip("LICENSE_UNCLEAR", u.reason(), up.rel(f)));
      }
    }
    if (sk.first != null && more == null) {
      return new Result(null, sk.first);
    }
    List<CopiedFile> kept = kept(up, copied, coverDir, ids);
    // Rule 3: what the places name. Each text is read once; the ids are checked against the covering licenses.
    List<String> copiedPaths = new ArrayList<>();
    copiedPaths.add(up.rel(javaFile));
    for (CopiedFile k : kept) {
      copiedPaths.add(k.rel());
    }
    ReadLicenses rule3 = new ReadLicenses(up, ids, copiedPaths, sk);
    int cut = Math.max(0, Math.min(headerEnd, text.length()));
    rule3.header(up.rel(javaFile), text, cut);
    // The old name scan is only a veto after the header; none of its results authorize prose.
    read(Mentions.scan(text.substring(cut), false, matcher, List.of()), up.rel(javaFile), ids, sk);
    rule3.prose(dirs);
    Path dotLicense = rule3.byPath(dirs, up.rel(javaFile));
    if (sk.first != null) {
      return new Result(null, sk.first);
    }
    Rule3Record.Record record = rule3.record();
    // Rule 4: the expression.
    List<String> ordered = new ArrayList<>(ids);
    return new Result(new Taken(ordered, false, null, kept, dotLicense, record), null);
  }

  /** The license files that cover the program, and for Apache-2.0 the {@code NOTICE} file beside them. */
  private static List<CopiedFile> kept(Upstream up, List<CopiedFile> files, Path coverDir, Set<String> ids) throws IOException {
    List<CopiedFile> out = new ArrayList<>(files);
    if (ids.contains("Apache-2.0")) {
      for (Path n : up.files(coverDir, nm -> NOTICE.matcher(nm).matches() && !LicenseFiles.isLicenseFileName(nm))) {
        out.add(new CopiedFile(n.getFileName().toString(), n, up.rel(n), null));
      }
    }
    return out;
  }

  /** A veto from the unchanged name scan of code after the header; it cannot authorize a choice or a text. */
  private static void read(Mentions m, String where, Set<String> covering, Skips sk) {
    if (!m.unclear().isEmpty()) {
      sk.add(new Skip("LICENSE_UNCLEAR", m.unclear().get(0), where));
    }
    for (String id : m.ids()) {
      if (!Mentions.covered(id, covering)) {
        sk.add(new Skip("LICENSE_CONTRADICTION", "names " + id.replace("other:", "") + ", and the license files are " + String.join(", ", covering), where));
      }
    }
  }

}
