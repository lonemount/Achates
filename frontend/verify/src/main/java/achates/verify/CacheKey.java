package achates.verify;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Collection;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * The key of a memoized result (PLAN §10.3, D8): the SHA-256 of a canonical encoding of every named input.
 *
 * <p>Inputs are file contents (the file's path is not part of the key, only the name given to it), tool versions,
 * the profile and the input set. Names are unique. The encoding sorts inputs by name and length-prefixes every
 * name and value, so neither the order of {@code add} calls nor any choice of text can make two different
 * input sets encode equally.
 */
public final class CacheKey {
  private static final byte STRING = 1;
  private static final byte FILE = 2;
  private static final byte SET = 3;

  private final Map<String, byte[]> inputs = new TreeMap<>();

  private CacheKey put(String name, byte type, byte[] value) {
    if (inputs.containsKey(name)) {
      throw new IllegalArgumentException("input named twice: " + name);
    }
    var out = new ByteArrayOutputStream();
    out.write(type);
    out.writeBytes(value);
    inputs.put(name, out.toByteArray());
    return this;
  }

  /** A text input: a tool version, a class name, a method name. */
  public CacheKey string(String name, String value) {
    return put(name, STRING, value.getBytes(StandardCharsets.UTF_8));
  }

  /** A file input; the key depends on the file's bytes. */
  public CacheKey file(String name, Path file) {
    try {
      return put(name, FILE, digest(file));
    } catch (IOException e) {
      throw new UncheckedIOException("cannot read input " + name + ": " + file, e);
    }
  }

  // A jar that many keys hash (the Kotlin standard library is on the class path of every Kotlin unit of a differential run: 1.7 MB each time, and a JVM
  // that C1 alone compiles does SHA-256 at about 100 MB/s) is read each time and compared with the bytes of the last read; equal bytes have the digest they had.
  // The digest is of the bytes as they are now, so a file that changed is hashed again: nothing is trusted but a byte-for-byte equal read.
  private static final int REMEMBER_FROM = 64 * 1024;
  private static final int REMEMBER_UP_TO = 32 * 1024 * 1024;
  private static final long REMEMBER_TOTAL = 64L * 1024 * 1024;
  private static final Map<Path, Remembered> REMEMBERED = new LinkedHashMap<>(16, 0.75f, true);
  private static long rememberedBytes;

  private record Remembered(byte[] bytes, byte[] digest) {}

  private static byte[] digest(Path file) throws IOException {
    long size = Files.size(file);
    if (size < REMEMBER_FROM || size > REMEMBER_UP_TO) {
      try (InputStream in = Files.newInputStream(file)) {
        var md = sha256();
        var buf = new byte[8192];
        for (int n; (n = in.read(buf)) > 0; ) {
          md.update(buf, 0, n);
        }
        return md.digest();
      }
    }
    byte[] bytes = Files.readAllBytes(file);
    Path where = file.toAbsolutePath().normalize();
    synchronized (REMEMBERED) {
      Remembered known = REMEMBERED.get(where);
      if (known != null && Arrays.equals(known.bytes(), bytes)) {
        return known.digest().clone();
      }
    }
    byte[] digest = sha256().digest(bytes);
    synchronized (REMEMBERED) {
      Remembered old = REMEMBERED.put(where, new Remembered(bytes, digest));
      rememberedBytes += bytes.length - (old == null ? 0 : old.bytes().length);
      for (var it = REMEMBERED.entrySet().iterator(); rememberedBytes > REMEMBER_TOTAL && it.hasNext(); ) {
        var eldest = it.next();
        rememberedBytes -= eldest.getValue().bytes().length;
        it.remove();
      }
    }
    return digest.clone();
  }

  /** An input set: order and repetition do not matter. */
  public CacheKey set(String name, Collection<String> members) {
    var out = new ByteArrayOutputStream();
    try (var data = new DataOutputStream(out)) {
      var sorted = members.stream().distinct().sorted().toList();
      data.writeInt(sorted.size());
      for (var m : sorted) {
        var bytes = m.getBytes(StandardCharsets.UTF_8);
        data.writeInt(bytes.length);
        data.write(bytes);
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    return put(name, SET, out.toByteArray());
  }

  /** The profile, with every count in it. */
  public CacheKey profile(Profile profile) {
    return string("profile", profile.canonical());
  }

  /** The canonical encoding that {@link #hex()} hashes; exposed for tests and debugging. */
  public byte[] canonical() {
    var out = new ByteArrayOutputStream();
    try (var data = new DataOutputStream(out)) {
      data.writeInt(inputs.size());
      for (var e : inputs.entrySet()) {
        var name = e.getKey().getBytes(StandardCharsets.UTF_8);
        data.writeInt(name.length);
        data.write(name);
        data.writeInt(e.getValue().length);
        data.write(e.getValue());
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    return out.toByteArray();
  }

  /** The key: lower-case hex SHA-256 of {@link #canonical()}. */
  public String hex() {
    return HexFormat.of().formatHex(sha256().digest(canonical()));
  }

  /** The names of the inputs, sorted. */
  public List<String> names() {
    return List.copyOf(inputs.keySet());
  }

  private static MessageDigest sha256() {
    try {
      return MessageDigest.getInstance("SHA-256");
    } catch (NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    }
  }
}
