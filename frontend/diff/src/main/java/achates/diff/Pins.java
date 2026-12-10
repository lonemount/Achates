package achates.diff;

import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import java.io.IOException;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/**
 * The pinned regression inputs of a method (PLAN §9.6, §10.2): inputs that once failed, kept by triage under
 * {@code corpora/regression/}. The file of a method is {@code <name>.ndjson}, where the name is the method id with every
 * character outside {@code [A-Za-z0-9_$.]} written as {@code _} ({@code review.Bools#mix(ZZ)Z} is
 * {@code review.Bools_mix_ZZ_Z.ndjson}), and its lines are input lines of {@code docs/value-format.md}. A pin that does not read
 * against the method's descriptor is an error: a pin that is silently dropped would stop guarding what it was pinned for.
 */
public final class Pins {
  private Pins() {}

  /** The directory of the pins under a repository root. */
  public static final String DIRECTORY = "corpora/regression";

  /** Thrown for a pin file that cannot be read or holds a line that is not an input of the method. */
  public static final class PinException extends Exception {
    private static final long serialVersionUID = 1L;

    PinException(String message) {
      super(message);
    }
  }

  /** The file name of the pins of {@code methodId}. */
  public static String fileName(String methodId) {
    StringBuilder sb = new StringBuilder();
    for (char c : methodId.toCharArray()) {
      boolean plain = c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c >= '0' && c <= '9' || c == '_' || c == '$' || c == '.';
      sb.append(plain ? c : '_');
    }
    return sb.append(".ndjson").toString();
  }

  /** The pins of {@code methodId} in {@code dir}, as canonical input lines in file order; none when there is no file. */
  public static List<String> load(Path dir, String methodId, List<ValueType> params) throws PinException {
    return load(dir, methodId, params, achates.value.ClassTable.EMPTY);
  }

  public static List<String> load(Path dir, String methodId, List<ValueType> params, achates.value.ClassTable classes) throws PinException {
    if (dir == null) {
      return List.of();
    }
    Path file = dir.resolve(fileName(methodId));
    if (!Files.isRegularFile(file)) {
      return List.of();
    }
    String text;
    try {
      text = StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(Files.readAllBytes(file))).toString();
    } catch (CharacterCodingException e) {
      throw new PinException(file + " is not UTF-8");
    } catch (IOException e) {
      throw new PinException("cannot read " + file + ": " + e.getMessage());
    }
    List<String> out = new ArrayList<>();
    String[] lines = text.split("\n", -1);
    int last = lines.length > 0 && lines[lines.length - 1].isEmpty() ? lines.length - 1 : lines.length;
    for (int n = 0; n < last; n++) {
      try {
        out.add(ValueCodec.encodeInput(ValueCodec.decodeInput(lines[n], params, classes)));
      } catch (ValueFormatException e) {
        throw new PinException(file + " line " + (n + 1) + ": " + e.getMessage());
      }
    }
    return out;
  }
}
