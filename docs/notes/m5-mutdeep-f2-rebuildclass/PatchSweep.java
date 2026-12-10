import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;

/**
 * Probe for the nineteenth note, part 2. For each patched copy (patched.list: id, component, copy, patched files): compile it by
 * RunCatalog's route (Rebuild.compile, the option list a parameter) under the typed list and under it with -g; print whether it
 * compiles under each, and, with -g, the class entries that differ from the install's (names), and whether each comes from a
 * patched file (its top-level name is a patched file's name).
 */
public class PatchSweep {
  public static void main(String[] a) throws Exception {
    Path lib = Path.of(a[1]);
    List<String> typed = Rebuild.TYPED;
    List<String> withG = new ArrayList<>(typed); withG.add("-g");
    Map<String, Map<String, byte[]>> cps = new HashMap<>(), installed = new HashMap<>();
    int total = 0, sameStatus = 0, onlyPatched = 0, none = 0;
    for (String line : Files.readAllLines(Path.of(a[2]))) {
      String[] f = line.split("\t");
      String id = f[0], component = f[1];
      Path src = Path.of(f[2]).resolve("frontend/" + component + "/src/main/java");
      Set<String> patchedTops = new TreeSet<>();
      for (String p : f[3].trim().split(" ")) patchedTops.add(p.substring(0, p.length() - ".java".length()));
      if (!cps.containsKey(component)) {
        List<Path> all;
        try (Stream<Path> s = Files.list(lib)) { all = s.filter(x -> x.toString().endsWith(".jar")).sorted().toList(); }
        Path own = all.stream().filter(x -> x.getFileName().toString().matches(java.util.regex.Pattern.quote(component) + "-[0-9][^/]*\\.jar")).findFirst().orElseThrow();
        Map<String, byte[]> cp = new LinkedHashMap<>();
        for (Path j : all) if (!j.equals(own) && !j.getFileName().toString().startsWith("kotlin-")) Rebuild.jarEntries(Files.readAllBytes(j)).forEach(cp::putIfAbsent);
        Map<String, byte[]> inst = new TreeMap<>();
        Rebuild.jarEntries(Files.readAllBytes(own)).forEach((n, b) -> { if (n.endsWith(".class")) inst.put(n, b); });
        cps.put(component, cp); installed.put(component, inst);
      }
      Map<String, byte[]> sources = new TreeMap<>();
      try (Stream<Path> s = Files.walk(src)) {
        for (Path x : s.filter(y -> y.toString().endsWith(".java")).sorted().toList()) sources.put(src.relativize(x).toString(), Files.readAllBytes(x));
      }
      String okTyped = status(sources, cps.get(component), typed), okG;
      Map<String, byte[]> out;
      try { out = Rebuild.compile(sources, cps.get(component), withG); okG = "compiles"; } catch (IOException e) { out = null; okG = e.getMessage().startsWith("does not compile") ? "does not compile" : "error"; }
      total++;
      if (okTyped.equals(okG)) sameStatus++;
      if (out == null) { System.out.printf("%s\t%s\ttyped %s\t-g %s%n", id, component, okTyped, okG); continue; }
      Map<String, byte[]> inst = installed.get(component);
      Set<String> names = new TreeSet<>(inst.keySet()); names.addAll(out.keySet());
      List<String> differ = new ArrayList<>(), outside = new ArrayList<>();
      for (String n : names) {
        if (Arrays.equals(inst.get(n), out.get(n))) continue;
        differ.add(n);
        String top = n.substring(0, n.length() - ".class".length()).replaceFirst("\\$.*$", "");
        if (!patchedTops.contains(top)) outside.add(n);
      }
      if (differ.isEmpty()) none++;
      if (outside.isEmpty()) onlyPatched++;
      System.out.printf("%s\t%s\ttyped %s\t-g %s\tdiffer %d\toutside-patched-files %d%s%n", id, component, okTyped, okG, differ.size(), outside.size(),
          outside.isEmpty() ? "" : "\t" + outside);
    }
    System.out.printf("patches %d; same compile status under both lists %d; with -g, entries differing only in classes of the patched files %d (of which none differ %d)%n",
        total, sameStatus, onlyPatched, none);
  }

  static String status(Map<String, byte[]> sources, Map<String, byte[]> cp, List<String> options) {
    try { Rebuild.compile(sources, cp, options); return "compiles"; }
    catch (IOException e) { return e.getMessage().startsWith("does not compile") ? "does not compile" : "error"; }
  }
}
