import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Step 0, round 2 of C1-S4-f1, question 4: the reviewer's own sweep of the call sites that the resolution's item 1 decides.
 * For every committed evidence result (tests/fixtures/expected/evidence/<compiler>/<path>.evidence.json) it reads the build of
 * that fixture under that compiler, and for each invokestatic, invokevirtual and invokeinterface of each method the weave takes
 * (every method but <clinit>, native and abstract ones) looks the named owner up as the weave does (a fresh URLClassLoader over
 * Compilers.classPath with the platform loader as parent, Class.forName without initializing), and again through the platform
 * loader alone. It sorts the sites by item 1's three outcomes (token, no token, refusal), names the fixtures with sites of no
 * token, says which of them have a witness run (a monitor, static-write or shared-vs-copied result), counts disagreements
 * between the two lookups on "defined by the boot or the platform loader", and checks that every boot or platform owner found
 * belongs to a module of the boot layer. Runs no fixture code.
 *
 *   java -cp '<install>/lib/*' Sweep2.java <repo root> <built fixtures> <kotlin-stdlib jar>
 */
public final class Sweep2 {
  static final Set<String> WOVEN = Set.of("monitor", "static-write", "shared-vs-copied");
  static final Set<Integer> CALLS = Set.of(Opcodes.INVOKESTATIC, Opcodes.INVOKEVIRTUAL, Opcodes.INVOKEINTERFACE);

  public static void main(String[] args) throws Exception {
    Path repo = Path.of(args[0]), built = Path.of(args[1]), stdlib = Path.of(args[2]);
    Path expected = repo.resolve("tests/fixtures/expected/evidence");
    List<Path> results;
    try (Stream<Path> s = Files.walk(expected)) { results = s.filter(p -> p.toString().endsWith(".evidence.json")).sorted().toList(); }
    Pattern kind = Pattern.compile("\"kind\": \"([a-z+-]+)\"");
    int classes = 0, sites = 0, clinitSites = 0, token = 0, noToken = 0, refuse = 0, other = 0, disagree = 0, notBootLayer = 0, wovenResults = 0;
    var noTokenSites = new TreeMap<String, List<String>>();
    var refusals = new TreeSet<String>();
    var outsideLayer = new TreeSet<String>();
    var missingBuilds = new TreeSet<String>();
    for (Path result : results) {
      String rel = expected.relativize(result).toString().replaceFirst("\\.evidence\\.json$", "");
      String compiler = rel.substring(0, rel.indexOf('/'));
      Path dir = built.resolve(rel);
      if (!Files.isDirectory(dir)) { missingBuilds.add(rel); continue; }
      var kinds = new TreeSet<String>();
      Matcher m = kind.matcher(Files.readString(result));
      while (m.find()) kinds.add(m.group(1));
      boolean woven = kinds.stream().anyMatch(WOVEN::contains);
      if (woven) wovenResults++;
      List<Path> path = compiler.equals("kotlinc") ? List.of(dir, stdlib) : List.of(dir);
      URL[] urls = new URL[path.size()];
      for (int i = 0; i < urls.length; i++) urls[i] = path.get(i).toUri().toURL();
      List<Path> files;
      try (Stream<Path> s = Files.walk(dir)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
      try (var hierarchy = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
        var cache = new TreeMap<String, String>();
        for (Path file : files) {
          classes++;
          var calls = new ArrayList<String[]>();   // {method, owner}
          new ClassReader(Files.readAllBytes(file)).accept(new ClassVisitor(Opcodes.ASM9) {
            @Override public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] exc) {
              boolean skipped = name.equals("<clinit>") || (access & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) != 0;
              return new MethodVisitor(Opcodes.ASM9) {
                @Override public void visitMethodInsn(int op, String owner, String n, String d, boolean itf) {
                  if (CALLS.contains(op)) calls.add(new String[] {skipped ? "<clinit>" : name + desc, owner});
                }
              };
            }
          }, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
          String cls = dir.relativize(file).toString().replaceFirst("\\.class$", "");
          for (String[] call : calls) {
            if (call[0].equals("<clinit>")) { clinitSites++; continue; }
            sites++;
            String owner = call[1];
            String outcome = cache.computeIfAbsent(owner, o -> lookup(o, hierarchy));
            String alone = lookup(owner, ClassLoader.getPlatformClassLoader());
            boolean h = outcome.startsWith("token"), a = alone.startsWith("token");
            if (h != a) disagree++;
            if (outcome.startsWith("token")) {
              token++;
              if (!outcome.endsWith("boot layer")) { notBootLayer++; outsideLayer.add(owner + " " + outcome); }
            } else if (outcome.startsWith("no token:")) {
              noToken++;
              noTokenSites.computeIfAbsent(rel + (woven ? "  [witness: " + String.join(",", kinds) + "]" : "  [no witness run: " + String.join(",", kinds) + "]"),
                  k -> new ArrayList<>()).add(cls + "#" + call[0] + " -> " + owner + " (" + outcome.substring(10) + ")");
            } else if (outcome.startsWith("refuse")) {
              refuse++; refusals.add(rel + " " + cls + "#" + call[0] + " -> " + owner + " (" + outcome + ")");
            } else other++;
          }
        }
      }
    }
    System.out.println("results " + results.size() + " (with a witness run: " + wovenResults + "), builds missing " + missingBuilds.size() + missingBuilds);
    System.out.println("classes " + classes + ", call sites the weave looks up " + sites + " (+ " + clinitSites + " in <clinit>, which the weave leaves)");
    System.out.println("item 1: token " + token + ", no token " + noToken + ", refusal " + refuse + ", application owner " + other);
    System.out.println("hierarchy vs platform loader alone, on boot-or-platform: " + disagree + " disagreement(s)");
    System.out.println("boot or platform owners outside the boot layer: " + notBootLayer + " " + outsideLayer);
    System.out.println("sites of no token, by result (" + noTokenSites.size() + " result(s)):");
    for (Map.Entry<String, List<String>> e : noTokenSites.entrySet()) {
      System.out.println("  " + e.getKey() + ": " + e.getValue().size());
      for (String s : e.getValue()) System.out.println("    " + s);
    }
    System.out.println("refusals (" + refusals.size() + "):");
    for (String r : refusals) System.out.println("  " + r);
  }

  /** "token[: boot layer|: not boot layer]", "no token: <throwable>", "refuse: <throwable>", or "app: <loader>". */
  static String lookup(String owner, ClassLoader loader) {
    try {
      Class<?> k = Class.forName(owner.replace('/', '.'), false, loader);
      ClassLoader l = k.getClassLoader();
      if (l == null || l == ClassLoader.getPlatformClassLoader()) {
        Class<?> e = k; while (e.isArray()) e = e.getComponentType();
        return e.isPrimitive() || (e.getModule().isNamed() && e.getModule().getLayer() == ModuleLayer.boot()) ? "token: boot layer" : "token: not boot layer";
      }
      return "app: " + l.getClass().getSimpleName();
    } catch (ClassNotFoundException | LinkageError e) {
      return "no token: " + e.getClass().getSimpleName();
    } catch (Throwable e) {
      return "refuse: " + e;
    }
  }
}
