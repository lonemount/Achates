import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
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
 * The architect's sweep for C1-S4-f1's unresolved-owner decision. For every committed evidence result, the fixture's built
 * classes are read with ASM; every invokestatic, invokevirtual and invokeinterface owner is resolved as the weave's hierarchy
 * loader resolves it (a URLClassLoader over Compilers.classPath with the platform loader as parent, no initialization), and
 * separately through the platform loader alone (the run loader's parent). Prints every owner that does not resolve, and
 * whether the two resolutions ever disagree on "defined by the boot or platform loader". Reads only; runs no fixture code.
 *
 * java -cp <install>/lib/asm-9.10.1.jar OwnerSweep.java <repo> <built fixtures> <kotlin-stdlib jar>
 */
public final class OwnerSweep {
  static final Set WITNESS = new Set();
  static final class Set extends TreeSet<String> { Set() { add("monitor"); add("static-write"); add("shared-vs-copied"); } }

  public static void main(String[] args) throws Exception {
    Path repo = Path.of(args[0]), built = Path.of(args[1]), stdlib = Path.of(args[2]);
    Path results = repo.resolve("tests/fixtures/expected/evidence");
    Pattern kind = Pattern.compile("\"kind\": \"([a-z+-]+)\"");
    List<Path> files;
    try (Stream<Path> s = Files.walk(results)) { files = s.filter(p -> p.toString().endsWith(".evidence.json")).sorted().toList(); }
    int fixtures = 0, woven = 0, classes = 0, sites = 0, platformSites = 0, disagree = 0;
    var unresolved = new TreeMap<String, String>();
    for (Path file : files) {
      fixtures++;
      String rel = results.relativize(file).toString().replaceFirst("\\.evidence\\.json$", "");
      String compiler = rel.substring(0, rel.indexOf('/'));
      var kinds = new TreeSet<String>();
      Matcher m = kind.matcher(Files.readString(file));
      while (m.find()) kinds.add(m.group(1));
      boolean runsWitness = kinds.stream().anyMatch(WITNESS::contains);
      Path dir = built.resolve(rel);
      if (!Files.isDirectory(dir)) { System.out.println("NOT-BUILT\t" + rel); continue; }
      if (runsWitness) woven++;
      List<Path> classPath = compiler.equals("kotlinc") ? List.of(dir, stdlib) : List.of(dir);
      URL[] urls = new URL[classPath.size()];
      for (int i = 0; i < urls.length; i++) urls[i] = classPath.get(i).toUri().toURL();
      try (URLClassLoader hierarchy = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader());
           Stream<Path> s = Files.walk(dir)) {
        for (Path cls : s.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
          classes++;
          byte[] bytes;
          try (InputStream in = Files.newInputStream(cls)) { bytes = in.readAllBytes(); }
          String className = new ClassReader(bytes).getClassName();
          var owners = new ArrayList<String[]>();
          new ClassReader(bytes).accept(new ClassVisitor(Opcodes.ASM9) {
            @Override public MethodVisitor visitMethod(int a, String name, String desc, String sig, String[] ex) {
              return new MethodVisitor(Opcodes.ASM9) {
                @Override public void visitMethodInsn(int op, String owner, String n, String d, boolean itf) {
                  if (op == Opcodes.INVOKESTATIC || op == Opcodes.INVOKEVIRTUAL || op == Opcodes.INVOKEINTERFACE)
                    owners.add(new String[] {name + desc, owner, n + d});
                }
              };
            }
          }, 0);
          for (String[] site : owners) {
            sites++;
            String owner = site[1].replace('/', '.');
            Boolean viaHierarchy = platform(owner, hierarchy), viaParent = platform(owner, ClassLoader.getPlatformClassLoader());
            if (Boolean.TRUE.equals(viaHierarchy)) platformSites++;
            boolean h = Boolean.TRUE.equals(viaHierarchy), p = Boolean.TRUE.equals(viaParent);
            if (h != p) { disagree++; System.out.println("DISAGREE\t" + ascii(rel + "\t" + className + "#" + site[0] + "\t" + site[1])); }
            if (viaHierarchy == null)
              unresolved.merge(compiler + "\t" + rel.substring(compiler.length() + 1) + "\t" + className + "#" + site[0] + "\t" + site[1] + "." + site[2],
                  runsWitness ? "woven (" + String.join(",", kinds) + ")" : "not woven (" + String.join(",", kinds) + ")", (x, y) -> x);
          }
        }
      }
    }
    for (var e : unresolved.entrySet()) System.out.println("UNRESOLVED\t" + ascii(e.getKey()) + "\t" + e.getValue());
    System.out.println("results " + fixtures + ", with a witness kind " + woven + ", classes " + classes + ", call sites " + sites
        + ", boot/platform owners " + platformSites + ", unresolved sites " + unresolved.size() + ", hierarchy/parent disagreements " + disagree);
  }

  /** Names outside printable ASCII (the control-character fixtures) as \\uXXXX, so the record is plain text. */
  static String ascii(String s) {
    var b = new StringBuilder();
    for (char c : s.toCharArray()) b.append(c == '\t' || (c >= 0x20 && c < 0x7f) ? String.valueOf(c) : String.format("\\u%04x", (int) c));
    return b.toString();
  }

  /** TRUE: boot or platform defined; FALSE: another loader; null: no class (any resolution failure). */
  static Boolean platform(String owner, ClassLoader loader) {
    try {
      ClassLoader l = Class.forName(owner, false, loader).getClassLoader();
      return l == null || l == ClassLoader.getPlatformClassLoader();
    } catch (ClassNotFoundException | LinkageError e) {
      return null;
    }
  }
}
