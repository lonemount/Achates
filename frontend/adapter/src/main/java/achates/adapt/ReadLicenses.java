package achates.adapt;

import achates.license.LicenseFiles;
import achates.license.ReviewedReadings;
import achates.license.ReviewedReadings.Kind;
import achates.license.ReviewedReadings.Target;
import achates.license.Rule3Record;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

/** Mechanical application of reviewed prose readings and closed by-path entries; no prose is interpreted here. */
final class ReadLicenses {
  private final Upstream up;
  private final Set<String> covering;
  private final List<String> copied;
  private final Licensing.Skips skips;
  private final Set<String> read = new LinkedHashSet<>();
  private final List<Rule3Record.Passed> passed = new ArrayList<>();
  private static final Pattern METADATA = Pattern.compile("pom\\.xml|manifest\\.mf|[^/]*\\.gradle(?:\\.kts)?", Pattern.CASE_INSENSITIVE);

  ReadLicenses(Upstream up, Set<String> covering, List<String> copied, Licensing.Skips skips) {
    this.up = up;
    this.covering = covering;
    this.copied = copied;
    this.skips = skips;
    for (String path : copied) {
      if (!recordable(path)) skip("LICENSE_UNCLEAR", "upstream path cannot be represented in SOURCE.md", path);
    }
  }

  Rule3Record.Record record() { return new Rule3Record.Record(List.copyOf(read), List.copyOf(passed)); }

  void header(String path, String text, int end) {
    if (text.substring(0, end).contains("\\u")) {
      skip("LICENSE_UNCLEAR", "Unicode escape in the header precedes Java comment recognition", path);
      return;
    }
    for (JavaLex.Comment c : JavaLex.comments(text, end)) {
      apply(path + " (header comment at " + (1 + text.substring(0, c.start()).chars().filter(ch -> ch == '\n').count()) + ")",
          Kind.HEADER, text.substring(c.start(), c.end()));
    }
  }

  void prose(List<Path> dirs) throws IOException {
    for (Path d : dirs) {
      // Include committed files missing from a sparse checkout: their absent bytes cannot be a reading.
      Set<Path> files = new java.util.TreeSet<>(up.files(d, n -> ReviewedReadings.proseName(n) || METADATA.matcher(n).matches()));
      for (Path f : up.committedFiles(d)) {
        String leaf = f.getFileName().toString();
        if (ReviewedReadings.proseName(leaf) || METADATA.matcher(leaf).matches()) files.add(f);
      }
      for (Path f : files) {
        if (LicenseFiles.isLicenseFileName(f.getFileName().toString())) continue;
        String path = up.rel(f);
        read.add(path);
        try {
          byte[] bytes = up.read(f);
          apply(path, ReviewedReadings.proseName(f.getFileName().toString()) ? Kind.PROSE : Kind.METADATA, bytes);
        } catch (IOException e) {
          skip("LICENSE_UNCLEAR", e.getMessage(), path);
        }
      }
    }
  }

  private void apply(String path, Kind kind, String text) {
    apply(path, kind, text.getBytes(java.nio.charset.StandardCharsets.UTF_8));
  }

  private void apply(String path, Kind kind, byte[] bytes) {
    ReviewedReadings.Reading reading = ReviewedReadings.find(kind, bytes);
    if (reading == null) {
      skip("LICENSE_UNCLEAR", "no reviewed " + kind + " reading for SHA-256 " + ReviewedReadings.hash(bytes), path);
      return;
    }
    // Header's path is a diagnostic with a comment position, not a recorded reference.
    if (kind != Kind.HEADER && !recordable(path)) {
      skip("LICENSE_UNCLEAR", "upstream path cannot be represented in the rule-3 record; SHA-256 " + reading.hash(), path);
      return;
    }
    for (ReviewedReadings.Statement s : reading.statements()) {
      if (!s.restricted() && !s.choice() && covering.containsAll(s.identifiers())) continue;
      if (kind == Kind.PROSE && ReviewedReadings.rootProsePath(path)
          && s.target() == Target.SHARE && !s.restricted() && !s.choice()) {
        passed.add(new Rule3Record.Passed(path, s.line(), Rule3Record.Kind.SHARE_OF_TREE, List.of(), s.words(), s.context()));
      } else {
        skip(s.choice() || s.target() == Target.UNKNOWN ? "LICENSE_UNCLEAR" : "LICENSE_CONTRADICTION",
            "reviewed statement at line " + s.line() + " cannot pass under covering licenses " + covering, path);
      }
    }
  }

  Path byPath(List<Path> dirs, String program) throws IOException {
    for (String path : List.of(".reuse/dep5", "debian/copyright")) {
      String text = byPathText(path);
      if (text == null) continue;
      try { entries(ByPath.debian(path, text)); }
      catch (ByPath.Unreadable e) { skip("LICENSE_UNCLEAR", e.getMessage(), path); }
    }
    for (Path d : dirs) {
      String base = up.rel(d);
      String path = base.isEmpty() ? "REUSE.toml" : base + "/REUSE.toml";
      String text = byPathText(path);
      if (text == null) continue;
      try { entries(ByPath.reuse(path, base, text)); }
      catch (ByPath.Unreadable e) { skip("LICENSE_UNCLEAR", e.getMessage(), path); }
    }
    Path dotLicense = null;
    for (String file : copied) {
      String path = file + ".license";
      String text = byPathText(path);
      if (text == null) continue;
      int before = skips.count();
      try { entries(ByPath.dotLicense(path, text, file)); }
      catch (ByPath.Unreadable e) { skip("LICENSE_UNCLEAR", e.getMessage(), path); }
      if (file.equals(program) && before == skips.count()) dotLicense = up.root.resolve(path);
    }
    return dotLicense;
  }

  private String byPathText(String path) throws IOException {
    Path p = up.root.resolve(path);
    if (!Files.exists(p, java.nio.file.LinkOption.NOFOLLOW_LINKS) && !up.holdsFile(path)) return null;
    if (!recordable(path)) {
      skip("LICENSE_UNCLEAR", "upstream path cannot be represented in the rule-3 record", path);
      return null;
    }
    read.add(path);
    try {
      String text = up.readText(p);
      if (text == null) skip("LICENSE_UNCLEAR", "not valid UTF-8", path);
      return text;
    } catch (IOException e) {
      skip("LICENSE_UNCLEAR", e.getMessage(), path);
      return null;
    }
  }

  private void entries(List<ByPath.Entry> entries) throws IOException {
    for (ByPath.Entry entry : entries) {
      if (copied.stream().noneMatch(file -> ByPath.matches(entry, file))) continue;
      for (String expr : entry.licenses()) {
        try {
          for (String id : ByPath.expression(entry.path(), expr)) {
            if (id.startsWith("LicenseRef-")) {
              licenseRef(id, entry);
            } else if (!covering.contains(id)) {
              skip("LICENSE_CONTRADICTION", "by-path entry names " + id + " under covering licenses " + covering, entry.path());
            }
          }
        } catch (ByPath.Unreadable e) {
          skip("LICENSE_UNCLEAR", e.getMessage(), entry.path());
        }
      }
      for (String value : entry.values()) apply(entry.path(), Kind.BY_PATH_VALUE, value);
    }
  }

  private void licenseRef(String id, ByPath.Entry entry) {
    String path = "LICENSES/" + id + ".txt";
    read.add(path);
    try {
      byte[] bytes = up.read(up.root.resolve(path));
      ReviewedReadings.Reading reading = ReviewedReadings.find(Kind.LICENSE_REF, bytes);
      if (reading == null || !reading.addsNothing()) {
        skip("LICENSE_UNCLEAR", "no reviewed LicenseRef text that adds nothing; SHA-256 " + ReviewedReadings.hash(bytes), path);
      } else {
        passed.add(new Rule3Record.Passed(entry.path(), entry.line(), Rule3Record.Kind.LICENSEREF,
            List.of(reading.text()), entry.text(), List.of()));
      }
    } catch (IOException e) {
      skip("LICENSE_UNCLEAR", e.getMessage(), path);
    }
  }

  private void skip(String code, String detail, String path) { skips.add(new Licensing.Skip(code, detail, path)); }

  private static boolean recordable(String path) {
    return achates.license.SourceDocument.pathValue(path);
  }
}
