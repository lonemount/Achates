package achates.license;

import achates.license.ReviewedReadings.Kind;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.function.BiFunction;
import java.util.regex.Pattern;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Rules 1 to 4 of {@code docs/promise/licenses.md} section 2 applied to a library's released jar (M7-T1b; {@code docs/licenses.md} section 4.1): which license
 * files cover each class file, whether each is a listed license, what the texts of rule 3 name, and what several licenses make together. Nothing is
 * extracted: entries are read from the central directory.
 *
 * <p>The answer is clear, or a list of reasons, each with a code, the rule, the deciding entry and what it said. Rules 1 and 2 are answered first; the texts
 * of rule 3 are read only when both are clear, against the license identifiers that cover every class file. A text is read by its reviewed reading
 * ({@link ReviewedReadings}, keyed by the SHA-256 of its exact bytes); a text without one is unclear. A file that states licenses by path
 * ({@code .reuse/dep5}, {@code debian/copyright}, {@code REUSE.toml}, {@code <name>.license}) in one of rule 3's places is unclear: the closed grammars of
 * {@code achates adapt} read a tree, and nothing reads them in a jar yet. A class file here is any entry at a {@code .class} path that starts
 * {@code CAFEBABE}, a module descriptor too (narrower than the evaluation's, never wider).
 */
public final class JarLicenses {
  private JarLicenses() {}

  public static final String MISSING = "LICENSE_MISSING";
  public static final String UNCLEAR = "LICENSE_UNCLEAR";
  public static final String CONTRADICTION = "LICENSE_CONTRADICTION";

  /** The largest license file or text of rule 3 read; a larger one is unclear (a license is not that long). */
  static final int MAX_TEXT = 16 << 20;

  /** The names of package metadata, as the adapter reads them on the way to the files of a tree ({@code ReadLicenses.METADATA}): ASCII case. */
  private static final Pattern METADATA = Pattern.compile("pom\\.xml|manifest\\.mf|[^/]*\\.gradle(?:\\.kts)?", Pattern.CASE_INSENSITIVE);

  /** One reason the jar is not clear: a code, the rule of the promise's section 2, the entry that decided it ("" for the jar) and what it said. */
  public record Reason(String code, int rule, String file, String detail) {
    @Override
    public String toString() {
      return code + " (rule " + rule + "): " + (file.isEmpty() ? "" : file + ": ") + detail;
    }
  }

  /**
   * The answer.
   *
   * @param classFiles the number of class files
   * @param licenseFiles the license files that cover a class file, by entry name
   * @param ids the listed licenses they state, in the allowlist's order (all of them apply together, rule 4); empty unless rules 1 and 2 are clear
   * @param read the texts of rule 3 that were read, by entry name (empty unless rules 1 and 2 are clear)
   * @param reasons empty when the jar is clear
   */
  public record Result(int classFiles, List<String> licenseFiles, List<String> ids, List<String> read, List<Reason> reasons) {
    public boolean clear() { return reasons.isEmpty(); }
  }

  /** Checks one jar against the reviewed readings; an entry that cannot be read ends the call with an {@link IOException}. */
  public static Result check(Path jar, LicenseMatcher matcher) throws IOException {
    return check(jar, matcher, ReviewedReadings::find);
  }

  /** As {@link #check(Path, LicenseMatcher)}, with the readings looked up by {@code readings} (a test's stand-ins: the table is fixed). */
  static Result check(Path jar, LicenseMatcher matcher, BiFunction<Kind, byte[], ReviewedReadings.Reading> readings) throws IOException {
    try (ZipFile zip = new ZipFile(jar.toFile())) {
      return new Check(zip, matcher, readings).run();
    } catch (IllegalArgumentException e) {
      throw new IOException("not a readable jar: " + e.getMessage(), e);
    }
  }

  private static final class Check {
    final ZipFile zip;
    final LicenseMatcher matcher;
    final BiFunction<Kind, byte[], ReviewedReadings.Reading> readings;
    final List<Reason> reasons = new ArrayList<>();
    /** Every entry that is not a directory, by name. */
    final TreeMap<String, ZipEntry> files = new TreeMap<>();
    final List<String> classes = new ArrayList<>();
    /** The license files, by the directory of the entry ("" for the root). */
    final Map<String, List<String>> licenseFilesByDir = new HashMap<>();
    final Map<String, Set<String>> coverByDir = new HashMap<>();

    Check(ZipFile zip, LicenseMatcher matcher, BiFunction<Kind, byte[], ReviewedReadings.Reading> readings) {
      this.zip = zip;
      this.matcher = matcher;
      this.readings = readings;
    }

    Result run() throws IOException {
      entries();
      if (classes.isEmpty()) {
        reasons.add(new Reason(UNCLEAR, 1, "", "the jar holds no class file: nothing to evaluate"));
      }
      Set<String> classDirs = new TreeSet<>();
      for (String c : classes) {
        classDirs.add(dir(c));
      }
      // Rule 1: every class file is covered by a license file.
      Set<String> licenseFiles = new TreeSet<>();
      String firstUncovered = null;
      int uncovered = 0;
      for (String c : classes) {
        Set<String> cover = cover(dir(c));
        if (cover.isEmpty()) {
          uncovered++;
          firstUncovered = firstUncovered == null ? c : firstUncovered;
        }
      }
      if (uncovered > 0) {
        reasons.add(new Reason(MISSING, 1, show(firstUncovered), "no license file covers it, in the jar's root, below its META-INF/, or in its directory or the nearest"
            + " one above; " + uncovered + " of " + classes.size() + " class files are covered by none"));
      }
      for (String d : classDirs) {
        licenseFiles.addAll(cover(d));
      }
      if (classes.isEmpty()) {
        licenseFiles.addAll(global());
      }
      // Rule 2: each covering license file is a listed license.
      Map<String, String> idOf = new HashMap<>();
      for (String f : licenseFiles) {
        byte[] bytes = read(f);
        if (bytes == null) {
          reasons.add(new Reason(UNCLEAR, 2, show(f), "larger than " + MAX_TEXT + " bytes, so the matcher does not read it"));
          continue;
        }
        String text = decode(bytes);
        if (text == null) {
          reasons.add(new Reason(UNCLEAR, 2, show(f), "not valid UTF-8, so the matcher cannot read it"));
          continue;
        }
        switch (matcher.decide(text)) {
          case LicenseMatcher.Listed l -> idOf.put(f, l.id());
          case LicenseMatcher.Unclear u -> reasons.add(new Reason(UNCLEAR, 2, show(f), u.reason()));
        }
      }
      List<String> shown = licenseFiles.stream().map(JarLicenses::show).toList();
      if (!reasons.isEmpty()) {
        return new Result(classes.size(), shown, List.of(), List.of(), List.copyOf(reasons));
      }
      // Rule 4: all of them apply together; the identifiers that cover every class file are what rule 3 reads against.
      Set<String> all = new TreeSet<>((a, b) -> Integer.compare(LicenseMatcher.ALLOWLIST.indexOf(a), LicenseMatcher.ALLOWLIST.indexOf(b)));
      Set<String> common = null;
      for (String d : classDirs) {
        Set<String> here = new HashSet<>();
        for (String f : cover(d)) {
          here.add(idOf.get(f));
        }
        all.addAll(here);
        if (common == null) {
          common = here;
        } else {
          common.retainAll(here);
        }
      }
      // Rule 3: the texts, by place.
      Set<String> read = rule3(classDirs, common == null ? Set.of() : common);
      return new Result(classes.size(), shown, List.copyOf(all), read.stream().map(JarLicenses::show).toList(), List.copyOf(reasons));
    }

    /** Sorts the entries and finds the class files and the license files. */
    void entries() throws IOException {
      var en = zip.entries();
      while (en.hasMoreElements()) {
        ZipEntry e = en.nextElement();
        String name = e.getName();
        if (e.isDirectory()) {
          continue;
        }
        String bad = badName(name);
        if (bad != null) {
          reasons.add(new Reason(UNCLEAR, 1, show(name), bad));
        } else if (files.put(name, e) != null) {
          reasons.add(new Reason(UNCLEAR, 1, show(name), "two entries have this name, so which one a reader sees is not decided"));
        }
      }
      for (var f : files.entrySet()) {
        String name = f.getKey();
        if (name.endsWith(".class") && startsClass(f.getValue())) {
          classes.add(name);
        }
        if (LicenseFiles.isLicenseFileName(leaf(name))) {
          licenseFilesByDir.computeIfAbsent(dir(name), k -> new ArrayList<>()).add(name);
        }
      }
    }

    boolean startsClass(ZipEntry e) throws IOException {
      try (InputStream in = zip.getInputStream(e)) {
        byte[] magic = in.readNBytes(4);
        return magic.length == 4 && (magic[0] & 0xFF) == 0xCA && (magic[1] & 0xFF) == 0xFE && (magic[2] & 0xFF) == 0xBA && (magic[3] & 0xFF) == 0xBE;
      }
    }

    /** The license files at the jar's root and anywhere below its META-INF/. */
    Set<String> global() {
      Set<String> out = new TreeSet<>();
      for (var d : licenseFilesByDir.entrySet()) {
        if (d.getKey().isEmpty() || inMetaInf(d.getKey())) {
          out.addAll(d.getValue());
        }
      }
      return out;
    }

    /** The license files that cover a class file in {@code dir}: the global ones, and the nearest those the general rule finds in the jar. */
    Set<String> cover(String dir) {
      Set<String> known = coverByDir.get(dir);
      if (known != null) {
        return known;
      }
      Set<String> out = new TreeSet<>(global());
      for (String d = dir;; d = parent(d)) {
        List<String> here = licenseFilesByDir.get(d);
        if (here != null) {
          out.addAll(here);
          break;
        }
        if (d.isEmpty()) {
          break;
        }
      }
      coverByDir.put(dir, out);
      return out;
    }

    /** Reads the texts of rule 3 by place and applies each reading; returns the names read. */
    Set<String> rule3(Set<String> classDirs, Set<String> covering) throws IOException {
      // The directories between the root and the class files, and the root.
      Set<String> places = new HashSet<>();
      places.add("");
      for (String d : classDirs) {
        for (String p = d; !p.isEmpty(); p = parent(p)) {
          places.add(p);
        }
      }
      Set<String> read = new LinkedHashSet<>();
      for (String name : files.keySet()) {
        String leaf = leaf(name);
        String dir = dir(name);
        boolean here = places.contains(dir) || inMetaInf(name);
        Kind kind;
        String byPath = byPathForm(name, leaf, dir, places);
        if (byPath != null) {
          reasons.add(new Reason(UNCLEAR, 3, show(name), "a file that states licenses by path (" + byPath + ") has no reading in a jar: the closed grammars read a tree"));
          continue;
        } else if (here && METADATA.matcher(leaf).matches()) {
          kind = Kind.METADATA;
        } else if (here && !LicenseFiles.isLicenseFileName(leaf) && ReviewedReadings.proseName(leaf)) {
          kind = Kind.PROSE;
        } else {
          continue;
        }
        read.add(name);
        byte[] bytes = read(name);
        if (bytes == null) {
          reasons.add(new Reason(UNCLEAR, 3, show(name), "larger than " + MAX_TEXT + " bytes, so no reviewed reading can be of it"));
          continue;
        }
        ReviewedReadings.Reading reading = readings.apply(kind, bytes);
        if (reading == null) {
          reasons.add(new Reason(UNCLEAR, 3, show(name), "no reviewed " + kind + " reading for SHA-256 " + ReviewedReadings.hash(bytes)));
          continue;
        }
        for (ReviewedReadings.Statement s : reading.statements()) {
          if (!s.restricted() && !s.choice() && covering.containsAll(s.identifiers())) {
            continue;
          }
          String said = "the reviewed statement at line " + s.line() + " ("
              + (s.identifiers().isEmpty() ? "no license" : String.join(", ", s.identifiers())) + ")";
          if (s.choice() || s.target() == ReviewedReadings.Target.UNKNOWN) {
            reasons.add(new Reason(UNCLEAR, 3, show(name), said + " states a choice or gives a license to a part whose bounds cannot be told"));
          } else {
            reasons.add(new Reason(CONTRADICTION, 3, show(name), said + (s.restricted() ? " withholds permission or states the license unknown"
                : " names a license that does not cover every class file") + "; the license files state "
                + (covering.isEmpty() ? "no license common to every class file" : String.join(", ", new TreeSet<>(covering)))));
          }
        }
      }
      return read;
    }

    /** The form of a file that states licenses by path, when {@code name} is one in a place of rule 3. */
    String byPathForm(String name, String leaf, String dir, Set<String> places) {
      boolean placeDir = places.contains(dir) || inMetaInf(dir);
      if (leaf.equals("REUSE.toml") && placeDir) {
        return "REUSE.toml";
      }
      if (leaf.equals("dep5") && (dir.equals(".reuse") || dir.endsWith("/.reuse")) && (places.contains(parent(dir)) || inMetaInf(parent(dir)))) {
        return ".reuse/dep5";
      }
      if (leaf.equals("copyright") && (dir.equals("debian") || dir.endsWith("/debian")) && (places.contains(parent(dir)) || inMetaInf(parent(dir)))) {
        return "debian/copyright";
      }
      if (leaf.endsWith(".license") && classes.contains(name.substring(0, name.length() - ".license".length()))) {
        return "<name>.license";
      }
      return null;
    }

    /** The entry's bytes, or null when it is larger than {@link #MAX_TEXT}. */
    byte[] read(String name) throws IOException {
      ZipEntry e = files.get(name);
      try (InputStream in = zip.getInputStream(e)) {
        byte[] bytes = in.readNBytes(MAX_TEXT + 1);
        return bytes.length > MAX_TEXT ? null : bytes;
      }
    }
  }

  private static String decode(byte[] bytes) {
    try {
      return StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT)
          .decode(ByteBuffer.wrap(bytes)).toString();
    } catch (CharacterCodingException e) {
      return null;
    }
  }

  /**
   * Why an entry name cannot be placed, or null: a plain relative path of non-empty components, whose first directory is {@code META-INF}
   * or is not that name in another case. The words name {@code META-INF/} and a zip's names are exact, while the JVM folds ASCII case for
   * its manifest and Java's {@code equalsIgnoreCase} folds more ({@code META-ıNF}); a directory that is {@code META-INF} by one reading
   * and not by another is refused, which is never looser than either.
   */
  private static String badName(String name) {
    if (name.isEmpty() || name.startsWith("/") || name.contains("\\") || name.contains("//")) {
      return "the entry name is not a plain relative path, so its place in the jar is not decided";
    }
    for (String part : name.split("/", -1)) {
      if (part.equals(".") || part.equals("..") || part.isEmpty()) {
        return "the entry name is not a plain relative path, so its place in the jar is not decided";
      }
    }
    int slash = name.indexOf('/');
    if (slash > 0) {
      String first = name.substring(0, slash);
      if (!first.equals("META-INF") && first.equalsIgnoreCase("META-INF")) {
        return "the directory is META-INF in another case, so whether it is the jar's META-INF/ is not decided";
      }
    }
    return null;
  }

  /** Whether the path is {@code META-INF} or below it, exactly as the words name it ({@link #badName} refuses the other cases). */
  static boolean inMetaInf(String path) {
    return path.equals("META-INF") || path.startsWith("META-INF/");
  }

  static String leaf(String name) { return name.substring(name.lastIndexOf('/') + 1); }

  static String dir(String name) {
    int i = name.lastIndexOf('/');
    return i < 0 ? "" : name.substring(0, i);
  }

  static String parent(String dir) { return dir(dir); }

  /** An entry name as it is printed: control characters are escaped, so a name cannot write to the terminal. */
  static String show(String name) {
    StringBuilder b = new StringBuilder();
    name.codePoints().forEach(c -> {
      if (c < 0x20 || c == 0x7F || Character.isISOControl(c) || !Character.isDefined(c)) {
        b.append(String.format("\\u%04x", c));
      } else {
        b.appendCodePoint(c);
      }
    });
    return b.toString();
  }
}
