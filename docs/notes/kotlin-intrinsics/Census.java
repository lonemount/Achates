// Read-only evidence for docs/notes/kotlin-intrinsics.md, not a product tool.
// Run with the pinned ASM/asm-tree jars; arguments: stdlib.jar fixtures-dir output-dir [historical.jar ...].
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.jar.JarFile;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.AnnotationNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.LineNumberNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;

public class Census {
  static final String OWNER = "kotlin/jvm/internal/Intrinsics";

  static String sha(byte[] bytes) throws Exception {
    return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
  }

  static byte[] classBytes(Path jar) throws Exception {
    try (JarFile file = new JarFile(jar.toFile())) {
      var entry = file.getJarEntry(OWNER + ".class");
      if (entry == null) throw new IllegalArgumentException("no Intrinsics.class in " + jar);
      try (var in = file.getInputStream(entry)) { return in.readAllBytes(); }
    }
  }

  static ClassNode read(byte[] bytes) {
    ClassNode node = new ClassNode();
    // Retain code and line numbers. Frames are irrelevant to counting call instructions.
    new ClassReader(bytes).accept(node, ClassReader.SKIP_FRAMES);
    return node;
  }

  static String since(MethodNode method) {
    List<AnnotationNode> all = new ArrayList<>();
    if (method.visibleAnnotations != null) all.addAll(method.visibleAnnotations);
    if (method.invisibleAnnotations != null) all.addAll(method.invisibleAnnotations);
    for (AnnotationNode a : all) {
      if (a.desc.equals("Lkotlin/SinceKotlin;") && a.values != null) {
        for (int i = 0; i < a.values.size(); i += 2) {
          if (a.values.get(i).equals("version")) return (String) a.values.get(i + 1);
        }
      }
    }
    return "none";
  }

  static String access(int flags) {
    String visibility = (flags & Opcodes.ACC_PUBLIC) != 0 ? "public"
        : (flags & Opcodes.ACC_PRIVATE) != 0 ? "private"
        : (flags & Opcodes.ACC_PROTECTED) != 0 ? "protected" : "package";
    return visibility + ((flags & Opcodes.ACC_STATIC) != 0 ? " static" : " instance");
  }

  static void write(Path dir, String name, List<String> lines) throws Exception {
    Files.write(dir.resolve(name), lines, StandardCharsets.UTF_8);
  }

  public static void main(String[] args) throws Exception {
    if (args.length < 3) throw new IllegalArgumentException("stdlib.jar fixtures-dir output-dir [historical.jar ...]");
    Path jar = Path.of(args[0]), fixtures = Path.of(args[1]), out = Path.of(args[2]);
    Files.createDirectories(out);
    byte[] bytes = classBytes(jar);
    ClassNode intrinsics = read(bytes);
    if (!intrinsics.name.equals(OWNER)) throw new IllegalArgumentException(intrinsics.name);
    Set<String> keys = new HashSet<>();
    for (MethodNode m : intrinsics.methods) {
      if (!keys.add(m.name + m.desc)) throw new IllegalArgumentException("duplicate method " + m.name + m.desc);
    }

    Map<String, Integer> classes = new TreeMap<>(), methods = new TreeMap<>();
    Map<String, Map<String, Integer>> counts = new TreeMap<>();
    List<String> sites = new ArrayList<>();
    sites.add("callee\tcompiler\tclass_file\tcaller\topcode_index\tline\tinvoke_opcode\tinterface_ref");
    List<String> inventory = new ArrayList<>();
    List<Path> files;
    try (Stream<Path> walk = Files.walk(fixtures)) {
      files = walk.filter(p -> p.toString().endsWith(".class")).sorted().toList();
    }
    if (files.isEmpty()) throw new IllegalArgumentException("no built classes in " + fixtures);
    for (Path file : files) {
      String relative = fixtures.relativize(file).toString().replace('\\', '/');
      String compiler = relative.substring(0, relative.indexOf('/'));
      byte[] data = Files.readAllBytes(file);
      inventory.add(relative + "\t" + sha(data));
      ClassNode node = read(data);
      classes.merge(compiler, 1, Integer::sum);
      methods.merge(compiler, node.methods.size(), Integer::sum);
      for (MethodNode m : node.methods) {
        int opcodeIndex = 0, line = -1;
        for (AbstractInsnNode insn : m.instructions) {
          if (insn instanceof LineNumberNode ln) line = ln.line;
          if (insn.getOpcode() < 0) continue;
          if (insn instanceof MethodInsnNode call && call.owner.equals(OWNER)) {
            String key = call.name + call.desc;
            counts.computeIfAbsent(key, k -> new TreeMap<>()).merge(compiler, 1, Integer::sum);
            sites.add(key + "\t" + compiler + "\t" + relative + "\t" + node.name + "#" + m.name + m.desc
                + "\t" + opcodeIndex + "\t" + (line < 0 ? "none" : line) + "\t" + call.getOpcode() + "\t" + call.itf);
          }
          opcodeIndex++;
        }
      }
    }
    List<String> rows = new ArrayList<>();
    rows.add("method\taccess\tSinceKotlin\tkotlinc\tjavac\tecj\tassembler\ttotal");
    for (MethodNode m : intrinsics.methods) {
      String key = m.name + m.desc;
      Map<String, Integer> n = counts.getOrDefault(key, Map.of());
      rows.add(key + "\t" + access(m.access) + "\t" + since(m) + "\t" + n.getOrDefault("kotlinc", 0)
          + "\t" + n.getOrDefault("javac", 0) + "\t" + n.getOrDefault("ecj", 0)
          + "\t" + n.getOrDefault("assembler", 0) + "\t" + n.values().stream().mapToInt(Integer::intValue).sum());
    }
    write(out, "methods.tsv", rows);
    write(out, "sites.tsv", sites);
    write(out, "fixture-inventory.tsv", inventory);

    List<String> history = new ArrayList<>();
    history.add("jar\tjar_sha256\tclass_sha256\tmethod\taccess\tSinceKotlin");
    for (int i = 3; i < args.length; i++) {
      Path old = Path.of(args[i]);
      byte[] oldBytes = classBytes(old);
      ClassNode node = read(oldBytes);
      String prefix = old.getFileName() + "\t" + sha(Files.readAllBytes(old)) + "\t" + sha(oldBytes);
      for (MethodNode m : node.methods) history.add(prefix + "\t" + m.name + m.desc + "\t" + access(m.access) + "\t" + since(m));
      System.out.println("historical " + old.getFileName() + " methods=" + node.methods.size());
    }
    write(out, "history.tsv", history);
    System.out.println("jar " + jar.getFileName() + " sha256=" + sha(Files.readAllBytes(jar)));
    System.out.println("class " + intrinsics.name + " sha256=" + sha(bytes));
    System.out.println("class_method_count=" + intrinsics.methods.size());
    System.out.println("method_rows=" + (rows.size() - 1));
    System.out.println("fixture_classes=" + files.size() + " by_compiler=" + classes);
    System.out.println("fixture_methods_by_compiler=" + methods);
    System.out.println("fixture_inventory_sha256=" + sha((String.join("\n", inventory) + "\n").getBytes(StandardCharsets.UTF_8)));
    System.out.println("intrinsics_call_sites=" + (sites.size() - 1));
    counts.forEach((k, n) -> System.out.println("calls " + k + " " + n));
    Set<String> absent = new java.util.TreeSet<>(counts.keySet());
    absent.removeAll(keys);
    System.out.println("fixture_descriptors_absent_from_pinned_class=" + absent);
  }
}
