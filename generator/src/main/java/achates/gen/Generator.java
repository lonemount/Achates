package achates.gen;

import achates.gen.Ast.Method;
import achates.gen.Ast.Program;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/**
 * {@code achates gen}: random programs for the generated seed set of the differential run (PLAN §9.3 item 2).
 *
 * <p>The output of one run is a set of files. The same seed, count, language and feature set always give the same bytes.
 * {@code --lang} is {@code java}, {@code kotlin} or {@code both}; {@code --near-miss} changes one ownership rule of an m4 program.
 */
public final class Generator {
  private Generator() {}

  /** The schema string of {@code gen-manifest.json}. */
  public static final String SCHEMA = "achates-gen/0.1";
  /** The feature set of M1: straight-line {@code int}/{@code long}/{@code boolean} code. */
  public static final String FEATURES_M1 = "m1";
  /** The feature set of M2: M1's, with conditions, loops, switches, calls and recursion (docs/generator.md). */
  public static final String FEATURES_M2 = "m2";
  /** The feature set of M3: M2's, with constants of any size, and array methods over arrays of primitives and the narrow types (docs/generator.md section 9). */
  public static final String FEATURES_M3 = "m3";
  /** Bounded m3 programs with objects, leaf/value classes and calls. */
  public static final String FEATURES_M4 = "m4";
  /** Bounded m4 programs with primitive constant tables and the admitted JDK calls. */
  public static final String FEATURES_M5 = "m5";
  /** Bounded m5 programs with Kotlin's M6 source constructs and Java twins where available. */
  public static final String FEATURES_M6 = "m6";
  public static final String MANIFEST = "gen-manifest.json";
  public static final String HISTOGRAM_JSON = "histogram.json";
  public static final String HISTOGRAM_MD = "histogram.md";
  /** The count of the Kotlin constructs, written with Kotlin output of feature set m2 (m1 has none of them; docs/generator.md section 8). */
  public static final String HISTOGRAM_KOTLIN_JSON = "histogram-kotlin.json";
  public static final String HISTOGRAM_KOTLIN_MD = "histogram-kotlin.md";

  /** A request the generator cannot serve. */
  public static final class GenException extends Exception {
    private static final long serialVersionUID = 1L;

    public GenException(String message) {
      super(message);
    }
  }

  /** What to generate. */
  public record Options(long seed, int count, String lang, String features, boolean nearMiss) {}

  /** One generated method. {@code lang} is non-null only when the method exists in one source language. */
  public record MethodInfo(String id, String focus, String lang) {
    public MethodInfo(String id, String focus) {
      this(id, focus, null);
    }
  }

  /** The files of a run, by path relative to the output directory (sorted), and what they contain. */
  public record Result(Map<String, byte[]> files, Histogram histogram, List<MethodInfo> methods, Map<String, Integer> kotlin) {}

  /** Refuses what M1 cannot generate. */
  static void check(Options o) throws GenException {
    if (o.nearMiss() && !o.features().equals(FEATURES_M4)) {
      throw new GenException("--near-miss requires --features m4 (from M4)");
    }
    switch (o.lang()) {
      case "java", "kotlin", "both" -> { }
      default -> throw new GenException("unknown --lang " + o.lang() + " (java, kotlin or both)");
    }
    if (!List.of(FEATURES_M1, FEATURES_M2, FEATURES_M3, FEATURES_M4, FEATURES_M5, FEATURES_M6).contains(o.features())) {
      throw new GenException("unknown --features " + o.features() + " (m1, m2, m3, m4, m5 or m6)");
    }
    if (o.count() < 1) {
      throw new GenException("--count must be at least 1");
    }
    if (o.count() > 9999) {
      throw new GenException("--count is at most 9999");
    }
  }

  /** Generates the files of {@code o}. */
  public static Result generate(Options o) throws GenException {
    return generate(o, -1);
  }

  /** One independent program, with exactly the bytes it has in the complete run. */
  public static Result generate(Options o, int programIndex) throws GenException {
    check(o);
    if (programIndex < -1 || programIndex >= o.count()) throw new GenException("program index outside --count");
    if (programIndex >= 0 && o.nearMiss()) throw new GenException("selected generation does not take near misses");
    if (o.nearMiss()) return NearMissPrograms.generate(o);
    Map<String, byte[]> files = new TreeMap<>();
    boolean m6 = o.features().equals(FEATURES_M6);
    boolean m5 = m6 || o.features().equals(FEATURES_M5);
    boolean m4 = m5 || o.features().equals(FEATURES_M4);
    boolean m3 = m4 || o.features().equals(FEATURES_M3);
    boolean m2 = m3 || o.features().equals(FEATURES_M2);
    Histogram histogram = new Histogram(m2, m3, m4, m5);
    List<MethodInfo> methods = new ArrayList<>();
    boolean java = !o.lang().equals("kotlin");
    boolean kotlin = !o.lang().equals("java");
    Map<String, Integer> kotlinCounts = new java.util.LinkedHashMap<>();
    if (kotlin) {
      KotlinWriter.BINS.forEach(b -> kotlinCounts.put(b, 0));
      if (m6) M6Programs.BINS.forEach(b -> kotlinCounts.put(b, 0));
    }
    for (int i = programIndex < 0 ? 0 : programIndex; i < (programIndex < 0 ? o.count() : programIndex + 1); i++) {
      Program p;
      Map<String, String> foci = new java.util.HashMap<>();
      if (m2) {
        M2Programs.Composed c = m3 ? M3Programs.program(o.seed(), i) : M2Programs.program(o.seed(), i);
        p = c.program();
        foci.putAll(c.foci());
      } else {
        p = ProgramGenerator.program(o.seed(), i);
        for (Method m : p.methods()) {
          foci.put(m.name(), ProgramGenerator.focus(o.seed(), i, p.methods().indexOf(m)));
        }
      }
      histogram.add(p);
      if (m4) {
        for (Method method : p.methods()) {
          if (!MethodSize.fits(method, true, true)) {
            throw new GenException("m4 method exceeds MethodSize: " + p.className() + "#" + method.name());
          }
        }
      }
      M4Programs.Objects objects = m4 ? M4Programs.objects(o.seed(), i, p.className()) : null;
      M5Programs.Extras extras = m5 ? M5Programs.extras(o.seed(), i, p.className()) : null;
      M6Programs.Extras kotlinExtras = m6 ? M6Programs.extras(o.seed(), i, p.className()) : null;
      if (extras != null) {
        histogram.add(extras);
        methods.addAll(extras.methods());
      }
      if (objects != null) {
        histogram.add(objects);
        methods.addAll(objects.methods());
      }
      if (kotlinExtras != null) {
        List<MethodInfo> added = kotlinExtras.methods(o.lang());
        histogram.addM6(added.size());
        methods.addAll(added);
      }
      if (java) {
        String source = JavaWriter.write(p, o.seed());
        if (extras != null) source = extras.java(source);
        if (objects != null) source = objects.java(source);
        if (kotlinExtras != null) source = kotlinExtras.java(source);
        files.put("src/" + JavaWriter.PACKAGE + "/" + p.className() + ".java", utf8(source));
      }
      if (kotlin) {
        KotlinWriter.Written k = KotlinWriter.write(p, o.seed());
        String source = extras == null ? k.source() : extras.kotlin(k.source());
        if (objects != null) source = objects.kotlin(source);
        if (kotlinExtras != null) source = kotlinExtras.kotlin(source);
        files.put("src/" + JavaWriter.PACKAGE + "/" + p.className() + ".kt", utf8(source));
        k.counts().forEach((bin, n) -> kotlinCounts.merge(bin, n, Integer::sum));
        if (kotlinExtras != null) kotlinExtras.counts().forEach((bin, n) -> kotlinCounts.merge(bin, n, Integer::sum));
      }
      for (Method m : p.methods()) {
        methods.add(new MethodInfo(JavaWriter.PACKAGE + "." + p.className() + "#" + m.name() + m.descriptor(), foci.get(m.name())));
      }
    }
    files.put(HISTOGRAM_JSON, utf8(histogram.toJson(o.seed(), o.count())));
    files.put(HISTOGRAM_MD, utf8(histogram.toMarkdown(o.seed(), o.count())));
    if (kotlin && m2) {
      files.put(HISTOGRAM_KOTLIN_JSON, utf8(kotlinJson(o, kotlinCounts)));
      files.put(HISTOGRAM_KOTLIN_MD, utf8(kotlinMarkdown(o, kotlinCounts)));
    }
    files.put(MANIFEST, utf8(manifest(o, files.keySet(), methods)));
    return new Result(files, histogram, methods, kotlinCounts);
  }

private static List<String> zero(Map<String, Integer> counts) {
  return counts.entrySet().stream().filter(e -> e.getValue() == 0).map(Map.Entry::getKey).toList();
}

/** {@code histogram-kotlin.json}: how often the programs use each Kotlin construct; fixed key order, two-space indent, a final newline. */
private static String kotlinJson(Options o, Map<String, Integer> counts) {
  StringBuilder sb = new StringBuilder();
  sb.append("{\n  \"schema\": \"achates-gen-histogram-kotlin/0.1\",\n");
  sb.append("  \"seed\": ").append(o.seed()).append(",\n  \"count\": ").append(o.count()).append(",\n  \"bins\": {\n");
  int i = 0;
  for (Map.Entry<String, Integer> e : counts.entrySet()) {
    sb.append("    \"").append(e.getKey()).append("\": ").append(e.getValue()).append(++i < counts.size() ? ",\n" : "\n");
  }
  sb.append("  },\n  \"notGenerated\": {\n");
  i = 0;
  for (Map.Entry<String, String> e : new TreeMap<>(KotlinWriter.NOT_GENERATED).entrySet()) {
    sb.append("    \"").append(e.getKey()).append("\": \"").append(e.getValue()).append('"').append(++i < KotlinWriter.NOT_GENERATED.size() ? ",\n" : "\n");
  }
  sb.append("  },\n  \"zeroBins\": [");
  List<String> zero = zero(counts);
  for (int k = 0; k < zero.size(); k++) {
    sb.append(k == 0 ? "" : ", ").append('"').append(zero.get(k)).append('"');
  }
  return sb.append("]\n}\n").toString();
}

private static String kotlinMarkdown(Options o, Map<String, Integer> counts) {
  StringBuilder sb = new StringBuilder("# Kotlin constructs\n\nSeed ").append(o.seed()).append(", ").append(o.count()).append(" programs.\n\n| construct | count |\n|---|---:|\n");
  counts.forEach((bin, n) -> sb.append("| `").append(bin).append("` | ").append(n).append(" |\n"));
  sb.append("\nNot generated: ");
  sb.append(String.join("; ", new TreeMap<>(KotlinWriter.NOT_GENERATED).entrySet().stream().map(e -> "`" + e.getKey() + "` (" + e.getValue() + ")").toList())).append(".\n");
  List<String> zero = zero(counts);
  sb.append(zero.isEmpty() ? "No zero bins.\n" : "Zero bins (" + zero.size() + "): " + String.join(", ", zero) + "\n");
  return sb.toString();
}

static String manifest(Options o, Set<String> files, List<MethodInfo> methods) {
    StringBuilder sb = new StringBuilder();
    sb.append("{\n  \"schema\": \"").append(SCHEMA).append("\",\n");
    sb.append("  \"seed\": ").append(o.seed()).append(",\n");
    sb.append("  \"count\": ").append(o.count()).append(",\n");
    sb.append("  \"lang\": \"").append(o.lang()).append("\",\n");
    sb.append("  \"features\": \"").append(o.features()).append("\",\n");
    sb.append("  \"files\": [");
    int i = 0;
    for (String f : files) {
      sb.append(i++ == 0 ? "\n    " : ",\n    ").append('"').append(f).append('"');
    }
    sb.append("\n  ],\n  \"methods\": [");
    i = 0;
    for (MethodInfo m : methods) {
      sb.append(i++ == 0 ? "\n    " : ",\n    ");
      sb.append("{\"id\": \"").append(m.id()).append("\", \"focus\": \"").append(m.focus()).append('"');
      if (m.lang() != null) sb.append(", \"lang\": \"").append(m.lang()).append('"');
      sb.append('}');
    }
    sb.append("\n  ]\n}\n");
    return sb.toString();
  }

  private static byte[] utf8(String s) {
    return s.getBytes(StandardCharsets.UTF_8);
  }
}
