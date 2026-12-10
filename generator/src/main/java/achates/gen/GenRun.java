package achates.gen;

import achates.verify.CacheKey;
import achates.verify.MemoCache;
import achates.verify.Rng;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;

/**
 * One {@code achates gen} run: generate (or fetch from the memo cache) and write to the output directory.
 *
 * <p>The memo key (PLAN §10.3, D8) covers the seed, the count, the language, the feature set and the bytes of the
 * generator's own code, so a change to the generator never replays an old result. The entry is the set of output files.
 *
 * <p>An output directory that holds files of another kind is refused. A directory of an earlier run (it has a
 * {@value Generator#MANIFEST}) is reused: the files that run listed are replaced.
 */
public final class GenRun {
  private GenRun() {}

  /** What a run did. */
  public record Outcome(int files, int methods, List<String> zeroBins, boolean cacheHit) {}

  public static Outcome run(Generator.Options o, Path out, MemoCache cache) throws Generator.GenException, IOException {
    return run(o, out, cache, -1);
  }

  /** Selected generation has its own key and writes no neighbour's source. */
  public static Outcome run(Generator.Options o, Path out, MemoCache cache, int programIndex) throws Generator.GenException, IOException {
    Generator.check(o);
    CacheKey key =
        new CacheKey()
            .string("kind", "gen")
            .string("schema", Generator.SCHEMA)
            .string("seed", Long.toString(o.seed()))
            .string("count", Integer.toString(o.count()))
            .string("lang", o.lang())
            .string("features", o.features())
            .string("near-miss", Boolean.toString(o.nearMiss()))
            .string("program-index", Integer.toString(programIndex))
            .string("generator", codeHash());
    Map<String, byte[]> files;
    boolean hit = false;
    var cached = cache == null ? java.util.Optional.<byte[]>empty() : cache.get(key);
    if (cached.isPresent()) {
      files = decode(cached.get());
      hit = true;
    } else {
      files = Generator.generate(o, programIndex).files();
      if (cache != null) {
        cache.put(key, encode(files));
      }
    }
    prepare(out);
    for (Map.Entry<String, byte[]> f : files.entrySet()) {
      Path target = out.resolve(f.getKey());
      Files.createDirectories(target.getParent());
      Files.write(target, f.getValue());
    }
    String histogram = new String(files.get(Generator.HISTOGRAM_JSON), StandardCharsets.UTF_8);
    Matcher methods = Pattern.compile("\"methods\": (\\d+)").matcher(histogram);
    if (!methods.find()) {
      throw new IllegalStateException("not a histogram: no methods");
    }
    List<String> zero = new ArrayList<>(Histogram.zeroBinsOf(histogram));
    byte[] kotlin = files.get(Generator.HISTOGRAM_KOTLIN_JSON);
    if (kotlin != null) {
      zero.addAll(Histogram.zeroBinsOf(new String(kotlin, StandardCharsets.UTF_8)));
    }
    return new Outcome(files.size(), Integer.parseInt(methods.group(1)), zero, hit);
  }

  /** Creates {@code out}, or clears what an earlier run wrote there; refuses a directory with anything else in it. */
  private static void prepare(Path out) throws IOException, Generator.GenException {
    if (!Files.exists(out)) {
      Files.createDirectories(out);
      return;
    }
    if (!Files.isDirectory(out)) {
      throw new Generator.GenException("--out " + out + " is not a directory");
    }
    Path manifest = out.resolve(Generator.MANIFEST);
    if (Files.isRegularFile(manifest)) {
      for (String f : listedFiles(Files.readString(manifest, StandardCharsets.UTF_8))) {
        Path p = out.resolve(f).normalize();
        if (p.startsWith(out.normalize()) && Files.isRegularFile(p)) {
          Files.delete(p);
        }
      }
      Files.deleteIfExists(manifest);
      return;
    }
    try (Stream<Path> s = Files.list(out)) {
      if (s.findAny().isPresent()) {
        throw new Generator.GenException("--out " + out + " is not empty and holds no " + Generator.MANIFEST + " of an earlier run");
      }
    }
  }

  private static final Pattern LISTED = Pattern.compile("^\\s+\"([^\"]+)\",?$");

  /** The paths the {@code files} array of a manifest lists. */
  static List<String> listedFiles(String manifest) {
    List<String> out = new ArrayList<>();
    boolean inFiles = false;
    for (String line : manifest.split("\n")) {
      if (line.contains("\"files\": [")) {
        inFiles = true;
      } else if (inFiles && line.trim().startsWith("]")) {
        break;
      } else if (inFiles) {
        Matcher m = LISTED.matcher(line);
        if (m.matches()) {
          out.add(m.group(1));
        }
      }
    }
    return out;
  }

  static byte[] encode(Map<String, byte[]> files) {
    ByteArrayOutputStream bytes = new ByteArrayOutputStream();
    try (DataOutputStream out = new DataOutputStream(bytes)) {
      out.writeInt(files.size());
      for (Map.Entry<String, byte[]> f : files.entrySet()) {
        out.writeUTF(f.getKey());
        out.writeInt(f.getValue().length);
        out.write(f.getValue());
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    return bytes.toByteArray();
  }

  static Map<String, byte[]> decode(byte[] bytes) throws IOException {
    Map<String, byte[]> files = new TreeMap<>();
    try (DataInputStream in = new DataInputStream(new ByteArrayInputStream(bytes))) {
      int n = in.readInt();
      for (int i = 0; i < n; i++) {
        String path = in.readUTF();
        byte[] content = new byte[in.readInt()];
        in.readFully(content);
        files.put(path, content);
      }
    }
    return files;
  }

  /** SHA-256 of the code of the generator and of the random source it uses, so a code change changes the memo key. */
  static String codeHash() {
    try {
      MessageDigest md = MessageDigest.getInstance("SHA-256");
      for (Class<?> c : List.of(Generator.class, Rng.class)) {
        Path location = Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI());
        if (Files.isDirectory(location)) {
          List<Path> classes;
          try (Stream<Path> s = Files.walk(location)) {
            classes = s.filter(p -> p.toString().endsWith(".class")).sorted().toList();
          }
          for (Path p : classes) {
            md.update(location.relativize(p).toString().getBytes(StandardCharsets.UTF_8));
            md.update(Files.readAllBytes(p));
          }
        } else {
          md.update(Files.readAllBytes(location));
        }
      }
      return HexFormat.of().formatHex(md.digest());
    } catch (NoSuchAlgorithmException | URISyntaxException | IOException e) {
      throw new IllegalStateException("cannot hash the generator code: " + e, e);
    }
  }
}
