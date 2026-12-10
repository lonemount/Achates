package achates.fixture;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The code-to-evidence table of docs/fixture-format.md section 6.1: every reason code of PLAN §7 and its alternative evidence kinds.
 * {@code HeaderParserTest} compares this table with the one in the document, so the two cannot drift.
 */
public final class ReasonCodes {
  private ReasonCodes() {}

  public static final String MONITOR = "monitor";
  public static final String STATIC_WRITE = "static-write";
  public static final String STATIC_READ = "static-read";
  public static final String SHARED_VS_COPIED = "shared-vs-copied";
  public static final String NONE = "none";

  private static final Map<String, List<String>> TABLE = new LinkedHashMap<>();

  static {
    TABLE.put("ALIAS_STORE", List.of(MONITOR));
    TABLE.put("ALIAS_RETURN", List.of(MONITOR));
    TABLE.put("ALIAS_ARGS", List.of(MONITOR));
    TABLE.put("MUTABLE_STATIC", List.of(STATIC_WRITE, STATIC_READ));
    TABLE.put("STATIC_ARRAY_WRITE", List.of(STATIC_WRITE));
    TABLE.put("IDENTITY", List.of(SHARED_VS_COPIED));
    for (String c :
        new String[] {
          "FLOAT",
          "INVOKEDYNAMIC",
          "UNSUPPORTED_INSN",
          "IRREDUCIBLE_CFG",
          "EXCEPTION_HANDLER",
          "NULL_ELEMENTS",
          "MONITOR",
          "UNSUPPORTED_TYPE",
          "UNKNOWN_EXTERNAL",
          "CLINIT_SIDE_EFFECT",
          "VERIFIER_CHOICE",
          "UNRESOLVED_DISPATCH",
          "AMBIGUOUS_PATH",
          "NULLABLE_FIELD",
          "OBJECT_METHOD",
          "CTOR_EARLY_STORE",
          "FIXPOINT_BLOCK"
        }) {
      TABLE.put(c, List.of(NONE));
    }
  }

  /** Code to alternative evidence kinds, in the order of the document. */
  public static Map<String, List<String>> table() {
    return java.util.Collections.unmodifiableMap(TABLE);
  }

  /** True for the three kinds that need a witness. */
  public static boolean needsWitness(String kind) {
    return kind.equals(MONITOR) || kind.equals(STATIC_WRITE) || kind.equals(SHARED_VS_COPIED);
  }
}
