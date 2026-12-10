// P48 (architect, 2026-10-12; decision "M5-mutdeep-f2, round 17's form", items 2 and 3): check K (a), round 9's KeyCode.java with the
// assumptions it makes about what it reads stated and enforced (F37, F38), and round 16's nest-member and duplicate-name checks inside it.
//   java --class-path '<install>/lib/asm-9.10.1.jar:<install>/lib/asm-tree-9.10.1.jar' docs/notes/m5-mutdeep-f2-r17/KeyCode17.java \
//        <A: main's install lib> <B: the branch's install lib> <the declared nest list: X,Y,...>
// What it compares (A against B): every jar but the CLI's, by its entries' names and bytes (what the keys hash); in the CLI's jar the class
// files of every class of the nest set, by K (a)'s pattern achates/cli/<X> and achates/cli/<X>$<rest>, and every entry that is neither a
// class file nor beneath META-INF/, by name and bytes (achates-commands.tsv excepted: the build generates it from B's own command classes
// and LazyCommandLine alone reads it; not claimed).
// The nest set is read from main's compiled code (A's CLI jar): the class constants ExtractionMemo.<clinit> passes to List.of for
// OWN_CLASSES, and the class constant before each invokestatic of ExtractionMemo.nestHash in any class of the jar (a call on anything else
// only in ExtractionMemo.identity, the loop over OWN_CLASSES; any other reference to nestHash stops); it must equal the declared list.
// Stops (exit 2), each printed as "STOP: ...": the nest set differs from the declared list; B's CLI jar has a manifest attribute other
// than Manifest-Version, an entry beneath META-INF/ other than MANIFEST.MF, an entry name twice, a .class entry outside achates/cli/, or a
// class file whose this_class is not its entry's name; a binary name of B's CLI jar held by another jar of B. Differences (exit 1), each
// printed as "DIFF ...": a jar only in A or B; an entry's bytes, or an entry only in A or B, among the entries compared (a resource of the
// CLI's jar that A's does not hold is one); a member of a nest (NestMembers, as ExtractionMemo.nestHash reads it) outside the pattern's set.
// Exit 0 when A and B agree; 1 with each difference; 2 on a stop.
import java.io.InputStream;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.*;
import java.util.stream.Stream;
import java.util.zip.*;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.*;

public class KeyCode17 {
  static final String MEMO = "achates/cli/ExtractionMemo", NEST_HASH = "nestHash", NEST_HASH_DESC = "(Ljava/lang/Class;)Ljava/lang/String;";
  static final Pattern CLI = Pattern.compile("cli-[^/]*\\.jar");
  static final Set<String> NOT_CLAIMED_RESOURCES = Set.of("achates-commands.tsv");
  static final List<String> stops = new ArrayList<>();

  public static void main(String[] args) throws Exception {
    Path a = Path.of(args[0]), b = Path.of(args[1]);
    Set<String> declared = new TreeSet<>(Arrays.asList(args[2].split(",")));
    Path cliA = cliJar(a), cliB = cliJar(b);
    Set<String> nests = nestsFromCode(cliA);
    System.out.println("nest-hashed CLI classes, from main's compiled code: " + nests + "; declared: " + declared);
    if (!nests.equals(declared)) stops.add("the nest set in main's compiled code is " + nests + "; the declared list is " + declared);
    checkCliJar(cliB, b);
    if (!stops.isEmpty()) {
      for (String s : stops) System.out.println("STOP: " + s);
      System.exit(2);
    }
    Pattern nestEntry = Pattern.compile("achates/cli/(" + String.join("|", nests) + ")(\\$[^/]*)?\\.class");
    int differences = 0;
    SortedSet<String> jars = new TreeSet<>();
    for (Path lib : List.of(a, b)) {
      try (Stream<Path> s = Files.list(lib)) {
        s.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".jar")).forEach(jars::add);
      }
    }
    for (String jar : jars) {
      boolean cli = CLI.matcher(jar).matches();
      Path ja = a.resolve(jar), jb = b.resolve(jar);
      if (!Files.exists(ja) || !Files.exists(jb)) {
        System.out.println("DIFF " + jar + ": only in " + (Files.exists(ja) ? "A" : "B"));
        differences++;
        continue;
      }
      Map<String, String> ea = entries(ja), eb = entries(jb);
      if (cli) {
        ea.keySet().removeIf(n -> !compared(n, nestEntry));
        eb.keySet().removeIf(n -> !compared(n, nestEntry));
      }
      SortedSet<String> names = new TreeSet<>(ea.keySet());
      names.addAll(eb.keySet());
      int d = 0;
      for (String n : names) {
        if (!Objects.equals(ea.get(n), eb.get(n))) {
          System.out.println("DIFF " + jar + "!" + n + (ea.containsKey(n) ? eb.containsKey(n) ? ": bytes" : ": only in A" : ": only in B"));
          d++;
        }
      }
      System.out.println((d == 0 ? "same " : "DIFF ") + jar + (cli ? " (the nest-hashed classes and the resources: " + ea.size() + " entries)" : " (" + ea.size() + " entries)"));
      differences += d;
    }
    differences += nestMembers(cliB, nests);
    System.out.println(differences == 0 ? "K: the code that the keys hash is the same" : "K: " + differences + " differences");
    System.exit(differences == 0 ? 0 : 1);
  }

  /** A CLI entry K (a) compares: a class of the nest set by the pattern, or a resource (not a class, not beneath META-INF/, not excepted). */
  static boolean compared(String n, Pattern nestEntry) {
    if (n.endsWith(".class")) return nestEntry.matcher(n).matches();
    if (n.startsWith("META-INF/")) return false;
    return !NOT_CLAIMED_RESOURCES.contains(n);
  }

  static Path cliJar(Path lib) throws Exception {
    try (Stream<Path> s = Files.list(lib)) {
      List<Path> found = s.filter(p -> CLI.matcher(p.getFileName().toString()).matches()).toList();
      if (found.size() != 1) throw new IllegalStateException(found.size() + " jars named cli-<v>.jar in " + lib);
      return found.get(0);
    }
  }

  /** The classes of a jar beneath achates/cli/, by name, as ASM trees (debug and frames skipped). */
  static Map<String, ClassNode> classes(Path jar) throws Exception {
    Map<String, ClassNode> out = new TreeMap<>();
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) {
        if (!e.getName().endsWith(".class") || !e.getName().startsWith("achates/cli/")) continue;
        try (InputStream in = z.getInputStream(e)) {
          ClassNode c = new ClassNode();
          new ClassReader(in.readAllBytes()).accept(c, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
          out.put(c.name, c);
        }
      }
    }
    return out;
  }

  static AbstractInsnNode real(AbstractInsnNode i) {
    while (i != null && (i instanceof LabelNode || i instanceof LineNumberNode || i instanceof FrameNode)) i = i.getPrevious();
    return i;
  }

  static boolean namesNestHash(Object o) {
    return o instanceof Handle h && h.getOwner().equals(MEMO) && h.getName().equals(NEST_HASH) && h.getDesc().equals(NEST_HASH_DESC);
  }

  /** The nest set, from main's compiled code (the rule in the header). */
  static Set<String> nestsFromCode(Path cliJar) throws Exception {
    Set<String> out = new TreeSet<>();
    Map<String, ClassNode> classes = classes(cliJar);
    ClassNode memo = classes.get(MEMO);
    if (memo == null) { stops.add("the nests' jar holds no " + MEMO); return out; }
    boolean found = false;
    for (MethodNode m : memo.methods) {
      if (!m.name.equals("<clinit>")) continue;
      for (AbstractInsnNode i : m.instructions) {
        if (!(i instanceof FieldInsnNode f && f.getOpcode() == Opcodes.PUTSTATIC && f.name.equals("OWN_CLASSES"))) continue;
        found = true;
        AbstractInsnNode p = real(i.getPrevious());
        if (!(p instanceof MethodInsnNode of && of.owner.equals("java/util/List") && of.name.equals("of"))) { stops.add("OWN_CLASSES is not built by List.of"); break; }
        int arity = Type.getArgumentTypes(of.desc).length;
        if (of.desc.startsWith("([") || arity == 0) { stops.add("OWN_CLASSES is built by List.of" + of.desc + ", not from class constants"); break; }
        AbstractInsnNode q = real(p.getPrevious());
        for (int k = 0; k < arity; k++) {
          if (!(q instanceof LdcInsnNode l && l.cst instanceof Type t && t.getSort() == Type.OBJECT)) { stops.add("an element of OWN_CLASSES is not a class constant"); break; }
          out.add(simple(t.getInternalName()));
          q = real(q.getPrevious());
        }
        break;
      }
    }
    if (!found) stops.add("no putstatic OWN_CLASSES in ExtractionMemo.<clinit>");
    for (ClassNode c : classes.values()) {
      for (MethodNode m : c.methods) {
        boolean identity = c.name.equals(MEMO) && m.name.equals("identity") && m.desc.equals("(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;");
        boolean readsOwn = false, ldcClass = false;
        for (AbstractInsnNode i : m.instructions) {
          if (i instanceof FieldInsnNode f && f.getOpcode() == Opcodes.GETSTATIC && f.owner.equals(MEMO) && f.name.equals("OWN_CLASSES")) readsOwn = true;
          if (i instanceof LdcInsnNode l && l.cst instanceof Type t && t.getSort() == Type.OBJECT) ldcClass = true;
        }
        for (AbstractInsnNode i : m.instructions) {
          if (i instanceof LdcInsnNode l && namesNestHash(l.cst)) stops.add(c.name + "." + m.name + m.desc + " references nestHash by a handle (ldc)");
          if (i instanceof InvokeDynamicInsnNode d) {
            if (namesNestHash(d.bsm)) stops.add(c.name + "." + m.name + m.desc + " references nestHash as a bootstrap method");
            for (Object o : d.bsmArgs) if (namesNestHash(o)) stops.add(c.name + "." + m.name + m.desc + " references nestHash by a handle (a bootstrap argument)");
          }
          if (!(i instanceof MethodInsnNode mi && mi.owner.equals(MEMO) && mi.name.equals(NEST_HASH) && mi.desc.equals(NEST_HASH_DESC))) continue;
          if (mi.getOpcode() != Opcodes.INVOKESTATIC) { stops.add(c.name + "." + m.name + m.desc + " references nestHash by opcode " + mi.getOpcode()); continue; }
          AbstractInsnNode p = real(i.getPrevious());
          if (p instanceof LdcInsnNode l && l.cst instanceof Type t && t.getSort() == Type.OBJECT) out.add(simple(t.getInternalName()));
          else if (identity && readsOwn && !ldcClass) { /* the loop over OWN_CLASSES, read above */ }
          else stops.add(c.name + "." + m.name + m.desc + " calls nestHash on something that is not a class constant");
        }
      }
    }
    return out;
  }

  static String simple(String internal) {
    return internal.startsWith("achates/cli/") ? internal.substring("achates/cli/".length()) : internal;
  }

  /** The assumptions on B's CLI jar (the header's stops), and a binary name of it held by another jar of B. */
  static void checkCliJar(Path cliB, Path libB) throws Exception {
    String jar = cliB.getFileName().toString();
    Map<String, Integer> seen = new TreeMap<>();
    Set<String> resources = new TreeSet<>();
    try (ZipFile z = new ZipFile(cliB.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) seen.merge(e.getName(), 1, Integer::sum);
      for (Map.Entry<String, Integer> e : seen.entrySet()) if (e.getValue() > 1) stops.add("the entry " + e.getKey() + " is in " + jar + " " + e.getValue() + " times");
      ZipEntry mf = z.getEntry("META-INF/MANIFEST.MF");
      if (mf != null) {
        try (InputStream in = z.getInputStream(mf)) {
          for (String attr : manifestAttributes(new String(in.readAllBytes(), "UTF-8"))) {
            if (!attr.equals("Manifest-Version")) stops.add(jar + "'s manifest has the attribute " + attr + " (the install's manifests have Manifest-Version alone)");
          }
        }
      }
      for (String n : seen.keySet()) {
        if (n.endsWith("/")) continue;
        if (n.startsWith("META-INF/")) { if (!n.equals("META-INF/MANIFEST.MF")) stops.add(jar + " holds " + n + " (the install's jars hold nothing beneath META-INF/ but MANIFEST.MF)"); continue; }
        if (!n.endsWith(".class")) { resources.add(n); continue; }
        if (!n.startsWith("achates/cli/")) stops.add(jar + " holds " + n + " outside achates/cli/");
        try (InputStream in = z.getInputStream(z.getEntry(n))) {
          String name;
          try { name = new ClassReader(in.readAllBytes()).getClassName(); } catch (RuntimeException x) { stops.add(jar + "!" + n + ": not a class file (" + x + ")"); continue; }
          if (!(name + ".class").equals(n)) stops.add(jar + "!" + n + " holds the class " + name + " (an entry's name is its this_class)");
        }
      }
    }
    try (Stream<Path> s = Files.list(libB)) {
      for (Path other : s.filter(p -> p.getFileName().toString().endsWith(".jar") && !p.equals(cliB)).sorted().toList()) {
        try (ZipFile z = new ZipFile(other.toFile())) {
          for (ZipEntry e : Collections.list(z.entries())) {
            if (e.getName().endsWith(".class") && seen.containsKey(e.getName())) stops.add("the binary name " + e.getName().replace(".class", "") + " is held by " + jar + " and " + other.getFileName());
          }
        }
      }
    }
  }

  /** The names of every attribute of every section of a manifest. */
  static List<String> manifestAttributes(String text) {
    List<String> out = new ArrayList<>();
    String last = null;
    for (String ln : text.replace("\r\n", "\n").replace("\r", "\n").split("\n")) {
      if (ln.startsWith(" ")) continue;
      if (ln.isBlank()) continue;
      int c = ln.indexOf(':');
      out.add(c < 0 ? ln : ln.substring(0, c).trim());
    }
    return out;
  }

  /** Every member of every nest of the set (NestMembers, each naming the host as its NestHost) is in the pattern's set; else a difference. */
  static int nestMembers(Path cliB, Set<String> nests) throws Exception {
    Map<String, ClassNode> classes = classes(cliB);
    int bad = 0;
    for (String x : nests) {
      String host = "achates/cli/" + x;
      ClassNode h = classes.get(host);
      if (h == null) { System.out.println("DIFF " + host + ": the nest set names it, and the CLI's jar holds no " + host + ".class"); bad++; continue; }
      Pattern pattern = Pattern.compile("^" + Pattern.quote(host) + "(\\$[^/]*)?$");
      Set<String> key = new TreeSet<>(List.of(host)), set = new TreeSet<>();
      for (String c : classes.keySet()) if (pattern.matcher(c).matches()) set.add(c);
      for (String m : h.nestMembers == null ? List.<String>of() : h.nestMembers) {
        ClassNode mc = classes.get(m);
        if (mc != null && host.equals(mc.nestHostClass)) key.add(m);
        else System.out.println("   " + host + " names " + m + " as a nest member, which " + (mc == null ? "is not in the jar" : "does not name it as host"));
      }
      Set<String> missing = new TreeSet<>(key); missing.removeAll(set);
      Set<String> extra = new TreeSet<>(set); extra.removeAll(key);
      System.out.println((missing.isEmpty() ? "same " : "DIFF ") + host + ": K (a)'s set " + set.size() + " classes, the key's nest " + key.size()
          + (missing.isEmpty() ? "; every hashed class compared" : "; the key hashes what K (a) does not compare: " + missing) + (extra.isEmpty() ? "" : "; compared, not hashed: " + extra));
      if (!missing.isEmpty()) bad++;
    }
    return bad;
  }

  /** Each non-directory entry's name and the SHA-256 of its uncompressed bytes. */
  static Map<String, String> entries(Path jar) throws Exception {
    Map<String, String> out = new TreeMap<>();
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) {
        if (e.isDirectory()) continue;
        try (InputStream in = z.getInputStream(e)) {
          out.put(e.getName(), HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(in.readAllBytes())));
        }
      }
    }
    return out;
  }
}
