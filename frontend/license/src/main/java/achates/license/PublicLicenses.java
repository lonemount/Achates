package achates.license;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;

/**
 * The gate's check of the public fixtures (`docs/promise/licenses.md` section 3, "The check"): every directory
 * {@code tests/fixtures/public/<set>/<OrigClass>/} holds a license file, each license file is the text of a listed license (the matcher decides), and the
 * {@code SOURCE.md} states the license: the identifiers it names are on the allowlist and are the licenses the license files are. The {@code SOURCE.md} also holds the record of what rule 3 read ({@link Rule3Record}), which the check reads back and re-applies.
 */
public final class PublicLicenses {
  private PublicLicenses() {}

  /**
   * @param dir the directory, relative to the root, with '/'
   * @param ids the licenses its files are, sorted
   * @param errors what is wrong with it; none when it passes
   */
  public record Entry(String dir, List<String> ids, List<String> errors) {
    public boolean ok() {
      return errors.isEmpty();
    }
  }

  /** The directories under {@code <root>/tests/fixtures/public} two levels down, each checked; empty when the tree has none. */
  public static List<Entry> check(Path root) throws IOException {
    Path pub = root.resolve("tests/fixtures/public");
    List<Entry> out = new ArrayList<>();
    if (!Files.isDirectory(pub)) {
      return out;
    }
    List<Path> dirs = new ArrayList<>();
    try (Stream<Path> sets = Files.list(pub)) {
      for (Path set : sets.filter(Files::isDirectory).sorted().toList()) {
        try (Stream<Path> progs = Files.list(set)) {
          progs.filter(Files::isDirectory).sorted().forEach(dirs::add);
        }
      }
    }
    LicenseMatcher matcher = LicenseMatcher.pinned();
    for (Path dir : dirs) {
      out.add(checkDirectory(root, dir, matcher));
    }
    return out;
  }

  static Entry checkDirectory(Path root, Path dir, LicenseMatcher matcher) throws IOException {
    List<String> errors = new ArrayList<>();
    Set<String> matched = new TreeSet<>();
    int licenseFiles = 0;
    List<Path> files;
    try (Stream<Path> s = Files.list(dir)) {
      files = s.filter(Files::isRegularFile).sorted().toList();
    }
    for (Path f : files) {
      String name = f.getFileName().toString();
      if (!LicenseFiles.isLicenseFileName(name)) {
        continue;
      }
      licenseFiles++;
      String text = readUtf8(f);
      if (text == null) {
        errors.add(name + ": not valid UTF-8, so the matcher cannot read it");
        continue;
      }
      switch (matcher.decide(text)) {
        case LicenseMatcher.Listed l -> matched.add(l.id());
        case LicenseMatcher.Unclear u -> errors.add(name + ": " + u.reason());
      }
    }
    if (licenseFiles == 0) {
      errors.add("no license file (LICENSE, LICENCE, COPYING or UNLICENSE, with any extension or suffix)");
    }
    Path source = dir.resolve("SOURCE.md");
    if (!Files.isRegularFile(source)) {
      errors.add("no SOURCE.md");
    } else {
      String text = readUtf8(source);
      if (text == null) {
        errors.add("SOURCE.md: not valid UTF-8");
      } else {
        try {
          SourceMd sm = SourceMd.parse(text);
          for (String id : sm.effective()) {
            if (!LicenseMatcher.ALLOWLIST.contains(id)) {
              errors.add("SOURCE.md: " + id + " is not on the allowlist (" + String.join(", ", LicenseMatcher.ALLOWLIST) + ")");
            }
          }
          if (errors.isEmpty() && !matched.containsAll(sm.effective())) {
            errors.add("SOURCE.md names " + String.join(", ", sm.effective()) + ", and the license files are " + String.join(", ", matched));
          }
          if (errors.isEmpty() && !sm.choice() && !sm.effective().containsAll(matched)) {
            errors.add("SOURCE.md names " + String.join(", ", sm.effective()) + ", and the license files are " + String.join(", ", matched));
          }
          if (errors.isEmpty() && sm.choice() && !sm.ids().containsAll(matched)) {
            errors.add("a license file is " + String.join(", ", matched) + ", and the choices of SOURCE.md are " + String.join(", ", sm.ids()));
          }
        } catch (SourceMd.Invalid e) {
          errors.add("SOURCE.md: " + e.getMessage());
        }
        for (String e : Rule3Record.check(text)) {
          errors.add("SOURCE.md: " + e);
        }
      }
    }
    return new Entry(root.relativize(dir).toString().replace('\\', '/'), List.copyOf(matched), List.copyOf(errors));
  }

  private static String readUtf8(Path f) throws IOException {
    try {
      return StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT)
          .decode(ByteBuffer.wrap(Files.readAllBytes(f))).toString();
    } catch (CharacterCodingException e) {
      return null;
    }
  }
}
