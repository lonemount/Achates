package review;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/**
 * Runs the CLI's own commands in one JVM (the M4-T8d review set: a JVM per tree would cost more CPU than the gate gives a set):
 * {@code achates.cli.Main.commandLine()}, the command line that {@code bin/achates} runs, with the arguments of each job.
 *
 * <p>Usage: {@code Adapt8d <jobs file>}. Each line of the jobs file is {@code <log file>\t<arg>\t<arg>...}; the command's output and
 * error go to the log file, followed by a line {@code exit <code>}.
 *
 * <p>A job whose one argument is {@code @readings} (round 4, M4-T8e) writes instead the product's table of reviewed readings,
 * {@code achates.license.ReviewedReadings.all()}, as JSON: each reading's record components by name (reflection, so that the
 * driver compiles whatever the table's fields), with {@code text()} and the SHA-256 of its UTF-8 bytes added. The judge compares it
 * with the reviewer's own reading of each text ({@code tools/readings8e.py}).
 */
public final class Adapt8d {
  private Adapt8d() {}

  public static void main(String[] args) throws Exception {
    List<String> lines = Files.readAllLines(Path.of(args[0]), StandardCharsets.UTF_8);
    for (String line : lines) {
      if (line.isBlank()) {
        continue;
      }
      String[] f = line.split("\t");
      List<String> cmd = new ArrayList<>(List.of(f).subList(1, f.length));
      StringWriter out = new StringWriter();
      int code;
      try (PrintWriter w = new PrintWriter(out)) {
        picocli.CommandLine cl = achates.cli.Main.commandLine();
        cl.setOut(w);
        cl.setErr(w);
        try {
          if (cmd.equals(List.of("@readings"))) {
            w.print(readings());
            code = 0;
          } else {
            code = cl.execute(cmd.toArray(new String[0]));
          }
        } catch (RuntimeException e) {
          e.printStackTrace(w);
          code = 99;
        }
      }
      Files.writeString(Path.of(f[0]), out + "exit " + code + "\n", StandardCharsets.UTF_8);
    }
  }

  private static String readings() throws Exception {
    Class<?> c = Class.forName("achates.license.ReviewedReadings");
    StringBuilder sb = new StringBuilder("[");
    String sep = "";
    for (Object r : (List<?>) c.getMethod("all").invoke(null)) {
      String text = (String) r.getClass().getMethod("text").invoke(r);
      byte[] h = java.security.MessageDigest.getInstance("SHA-256").digest(text.getBytes(StandardCharsets.UTF_8));
      String obj = json(r);
      sb.append(sep).append(obj, 0, obj.length() - 1).append(", \"@text\": ").append(json(text))
          .append(", \"@sha256\": ").append(json(java.util.HexFormat.of().formatHex(h))).append('}');
      sep = ",\n";
    }
    return sb.append("]\n").toString();
  }

  private static String json(Object o) throws Exception {
    if (o == null || o instanceof Boolean || o instanceof Number) {
      return String.valueOf(o);
    }
    if (o instanceof Enum<?> e) {
      return json(e.name());
    }
    if (o instanceof List<?> l) {
      StringBuilder sb = new StringBuilder("[");
      for (int i = 0; i < l.size(); i++) {
        sb.append(i == 0 ? "" : ", ").append(json(l.get(i)));
      }
      return sb.append(']').toString();
    }
    if (o instanceof Record) {
      StringBuilder sb = new StringBuilder("{");
      String sep = "";
      for (java.lang.reflect.RecordComponent rc : o.getClass().getRecordComponents()) {
        sb.append(sep).append(json(rc.getName())).append(": ").append(json(rc.getAccessor().invoke(o)));
        sep = ", ";
      }
      return sb.append('}').toString();
    }
    String s = o.toString();
    StringBuilder sb = new StringBuilder("\"");
    for (int i = 0; i < s.length(); i++) {
      char ch = s.charAt(i);
      if (ch == '"' || ch == '\\') {
        sb.append('\\').append(ch);
      } else if (ch < 0x20 || ch > 0x7e) {
        sb.append(String.format("\\u%04x", (int) ch));
      } else {
        sb.append(ch);
      }
    }
    return sb.append('"').toString();
  }
}
