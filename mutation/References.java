import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import java.util.regex.*;

/** Item 7's structural listings. The nest set always comes from ClassFiles, item 6's one reader. */
public final class References {
    static final Set<String> TARGET_NAMES = Set.of("achates/conformance/Harness.runOperation", "achates/conformance/Harness.runVectors",
            "achates/diff/Diff.run", "achates/cli/EvidenceJudge.run");
    static final Set<String> FLAG_CLASSES = Set.of("achates/conformance/Harness", "achates/diff/Diff", "achates/conformance/OpResult", "achates/diff/MethodResult");
    static final Set<String> RESULT_TYPES = Set.of("achates/conformance/OpResult", "achates/diff/MethodResult");
    static final Set<String> FLAGS = Set.of("asCached", "withCached", "<init>");
    static final Set<String> REFLECTIVE = Set.of("java/lang/Class.getMethod", "java/lang/Class.getDeclaredMethod", "java/lang/Class.getMethods",
            "java/lang/Class.getDeclaredMethods", "java/lang/Class.getConstructor", "java/lang/Class.getDeclaredConstructor", "java/lang/Class.getConstructors",
            "java/lang/Class.getDeclaredConstructors", "java/lang/Class.getRecordComponents", "java/lang/invoke/MethodHandles$Lookup.findVirtual",
            "java/lang/invoke/MethodHandles$Lookup.findStatic", "java/lang/invoke/MethodHandles$Lookup.findSpecial", "java/lang/invoke/MethodHandles$Lookup.findConstructor",
            "java/lang/invoke/MethodHandles$Lookup.unreflect", "java/lang/invoke/MethodHandles$Lookup.unreflectConstructor",
            "java/lang/invoke/MethodHandles$Lookup.unreflectSpecial", "java/lang/reflect/Method.invoke", "java/lang/reflect/Constructor.newInstance",
            "java/lang/reflect/Proxy.newProxyInstance", "sun/misc/Unsafe.allocateInstance", "java/io/ObjectInputStream.readObject", "java/lang/reflect/RecordComponent.getAccessor");
    public record Loaded(String jar, ClassFiles.Klass cls) {}
    public record Binding(ClassFiles.Member method, String target, int classFlags, String parent, List<String> interfaces, int methodFlags) {}
    public record Declaration(Map<ClassFiles.Member, Binding> brackets, ClassFiles.Member open, ClassFiles.Member close) {}
    public record Site(Loaded held, ClassFiles.Member method, ClassFiles.Member target, String path) {}
    public record Extra(Loaded held, String kind, ClassFiles.Member member, String string) {}
    public record Listing(List<Site> sites, List<Extra> extra) {}

    public static ClassFiles.Member member(String spec) throws IOException {
        int paren = spec.indexOf('('), dot = spec.lastIndexOf('.', paren);
        if (paren < 0 || dot < 1 || paren <= dot + 1 || spec.indexOf(')', paren) < 0) throw new IOException("bad member identity: " + spec);
        return new ClassFiles.Member(spec.substring(0, dot), spec.substring(dot + 1, paren), spec.substring(paren));
    }
    public static Declaration declaration(Path file) throws IOException {
        Map<ClassFiles.Member, Binding> bindings = new LinkedHashMap<>();
        ClassFiles.Member open = null, close = null;
        for (String line : Files.readAllLines(file)) {
            if (line.isBlank() || line.startsWith("#")) continue;
            String[] fields = line.split("\t", -1);
            if (fields[0].equals("bracket") && fields.length == 7) {
                var method = member(fields[1]);
                if (!TARGET_NAMES.contains(fields[2])) throw new IOException("binding is not one of the four targets: " + fields[2]);
                var binding = new Binding(method, fields[2], Integer.parseInt(fields[3]), fields[4],
                        fields[5].isEmpty() ? List.of() : List.of(fields[5].split(",", -1)), Integer.parseInt(fields[6]));
                if (bindings.putIfAbsent(method, binding) != null) throw new IOException("duplicate bracket identity: " + method);
            } else if (fields[0].equals("open") && fields.length == 2 && open == null) open = member(fields[1]);
            else if (fields[0].equals("close") && fields.length == 2 && close == null) close = member(fields[1]);
            else throw new IOException("bad declaration row: " + line);
        }
        Set<String> targets = new HashSet<>();
        for (var b : bindings.values()) if (!targets.add(b.target)) throw new IOException("target bound twice: " + b.target);
        if (!targets.equals(TARGET_NAMES) || open == null || close == null || open.equals(close)) throw new IOException("incomplete bracket declaration");
        return new Declaration(Collections.unmodifiableMap(bindings), open, close);
    }
    public static List<Loaded> load(List<Path> jars) throws IOException {
        List<Loaded> out = new ArrayList<>(); Set<String> binary = new HashSet<>(), jarNames = new HashSet<>(); int cli = 0;
        for (Path file : jars) {
            String name = file.getFileName().toString();
            if (!jarNames.add(name)) throw new IOException("jar filename held twice: " + name);
            try (var zip = new java.util.zip.ZipFile(file.toFile())) {
                if (zip.stream().noneMatch(e -> e.getName().startsWith("achates/"))) continue;
            }
            var entries = ClassFiles.jar(file);
            boolean isCli = cli(name); if (isCli) cli++;
            var manifest = new Manifest(new ByteArrayInputStream(entries.get("META-INF/MANIFEST.MF")));
            if (!manifest.getEntries().isEmpty() || manifest.getMainAttributes().keySet().stream().anyMatch(k -> !k.toString().equals("Manifest-Version")))
                throw new IOException(name + " manifest is not Manifest-Version alone");
            for (var e : entries.entrySet()) {
                if (e.getKey().startsWith("META-INF/") && !e.getKey().equals("META-INF/MANIFEST.MF") && !e.getKey().endsWith("/"))
                    throw new IOException(name + " holds " + e.getKey());
                if (!e.getKey().endsWith(".class") || e.getKey().startsWith("META-INF/")) continue;
                if (isCli && !e.getKey().startsWith("achates/cli/")) throw new IOException("CLI class outside achates/cli/: " + e.getKey());
                var cls = ClassFiles.parse(e.getValue());
                if (!e.getKey().equals(cls.name() + ".class")) throw new IOException("entry name differs from this_class: " + e.getKey());
                if (!binary.add(cls.name())) throw new IOException("binary name held twice: " + cls.name());
                out.add(new Loaded(name, cls));
            }
        }
        if (cli != 1) throw new IOException("expected one CLI jar, found " + cli);
        return List.copyOf(out);
    }
    static boolean cli(String name) { return name.matches("cli-[^/]*\\.jar"); }
    public static boolean hashed(Loaded held, Set<String> nests) {
        if (!cli(held.jar)) return true;
        return ClassFiles.hashed(held.cls.name(), nests);
    }
    public static Set<ClassFiles.Member> targets(List<Loaded> loaded) throws IOException {
        Set<ClassFiles.Member> out = new LinkedHashSet<>();
        for (String target : new TreeSet<>(TARGET_NAMES)) {
            int dot = target.lastIndexOf('.'); String owner = target.substring(0, dot), name = target.substring(dot + 1);
            var owners = loaded.stream().filter(c -> c.cls.name().equals(owner)).toList();
            if (owners.size() != 1) throw new IOException("target owner held " + owners.size() + " times: " + owner);
            var cls = owners.getFirst().cls;
            if ((cls.flags() & 16) == 0 || (cls.flags() & (512 | 1024)) != 0 || !Objects.equals(cls.parent(), "java/lang/Object") || !cls.interfaces().isEmpty())
                throw new IOException("target owner is not final/Object/no-superinterface: " + owner);
            var methods = cls.methods().stream().filter(m -> m.name().equals(name)).toList();
            if (methods.size() != 1) throw new IOException("target has " + methods.size() + " methods of its name: " + target);
            out.add(new ClassFiles.Member(owner, name, methods.getFirst().desc()));
        }
        return out;
    }
    public static Listing references(List<Loaded> loaded) throws IOException {
        List<Site> sites = new ArrayList<>(); List<Extra> extra = new ArrayList<>();
        for (var held : loaded) {
            var cls = held.cls; Set<Integer> reached = new HashSet<>();
            for (var method : cls.methods()) for (var insn : ClassFiles.instructions(method.code())) {
                if (insn.constant() == 0) continue;
                for (var ref : cls.follow(insn.constant(), ClassFiles.invoke(insn.opcode()) ? "invoke" : "op" + insn.opcode())) {
                    reached.add(ref.constant());
                    sites.add(new Site(held, new ClassFiles.Member(cls.name(), method.name(), method.desc()), cls.member(ref.constant()), ref.path()));
                }
            }
            for (int i = 1; i < cls.pool().length; i++) {
                var cp = cls.pool()[i]; if (cp == null) continue;
                if ((cp.tag() == 10 || cp.tag() == 11) && !reached.contains(i)) extra.add(new Extra(held, "unreached constant", cls.member(i), null));
                if (cp.tag() == 8) extra.add(new Extra(held, "string", null, cls.utf(cp.a())));
            }
        }
        return new Listing(List.copyOf(sites), List.copyOf(extra));
    }
    public static void brackets(List<Loaded> loaded, Declaration declaration, Set<ClassFiles.Member> targets) throws IOException {
        Set<ClassFiles.Member> found = new HashSet<>();
        for (Loaded held : loaded) if (cli(held.jar)) for (var method : held.cls.methods()) {
            var identity = new ClassFiles.Member(held.cls.name(), method.name(), method.desc());
            var binding = declaration.brackets.get(identity);
            List<Integer> opens = new ArrayList<>(), closes = new ArrayList<>(), hits = new ArrayList<>();
            var instructions = ClassFiles.instructions(method.code());
            for (int i = 0; i < instructions.size(); i++) {
                var insn = instructions.get(i); if (!ClassFiles.invoke(insn.opcode())) continue;
                var member = held.cls.member(insn.constant());
                if (member.equals(declaration.open)) opens.add(i);
                if (member.equals(declaration.close)) closes.add(i);
                if (binding != null && targets.contains(member) && (member.owner() + "." + member.name()).equals(binding.target)) hits.add(i);
            }
            if (!opens.isEmpty() && binding == null) throw new IOException("undeclared method opens a bracket: " + identity);
            if (binding == null) continue;
            if (!found.add(identity)) throw new IOException("bracket identity held twice: " + identity);
            if ((method.flags() & (64 | 4096)) != 0) throw new IOException("bridge or synthetic bracket: " + identity);
            if (opens.size() != 1 || hits.size() != 1 || closes.isEmpty() || opens.getFirst() >= hits.getFirst() || hits.getFirst() >= closes.getFirst())
                throw new IOException("bracket API order/count for " + identity + ": opens " + opens + ", hits " + hits + ", closes " + closes);
        }
        if (!found.equals(declaration.brackets.keySet())) throw new IOException("missing bracket methods: " + declaration.brackets.keySet().stream().filter(m -> !found.contains(m)).toList());
    }
    static String ownerName(ClassFiles.Member member) { return member.owner() + "." + member.name(); }
    static boolean flag(ClassFiles.Member member) { return RESULT_TYPES.contains(member.owner()) && FLAGS.contains(member.name()); }

    public static int check(Path nestJar, Set<String> declared, Declaration declaration, List<Path> jars, PrintStream out, boolean reflectOnly) throws IOException {
        Set<String> nests = ClassFiles.nests(nestJar, declared);
        List<Loaded> loaded = load(jars);
        for (String n : nests) if (loaded.stream().noneMatch(x -> cli(x.jar) && x.cls.name().equals("achates/cli/" + n))) throw new IOException("missing hashed nest: " + n);
        var targets = targets(loaded); brackets(loaded, declaration, targets);
        var listing = references(loaded);
        if (reflectOnly) {
            TreeSet<String> rows = new TreeSet<>();
            for (var site : listing.sites) if (REFLECTIVE.contains(ownerName(site.target)))
                rows.add(site.held.jar + "\t" + site.method + "\t" + site.path + "\t" + site.target);
            for (String row : rows) out.println(row);
            return 0;
        }
        Set<ClassFiles.Member> resultCode = new LinkedHashSet<>(targets); boolean changed;
        do {
            changed = false;
            for (var site : listing.sites) if (hashed(site.held, nests) && resultCode.contains(site.target)) changed |= resultCode.add(site.method);
        } while (changed);
        Set<String> resultNames = new HashSet<>(), distinctive = new HashSet<>();
        for (var member : resultCode) { resultNames.add(ownerName(member)); if (!member.name().equals("run")) distinctive.add(member.name()); }
        Map<ClassFiles.Member, Integer> ownInvokes = new HashMap<>(); Map<String, Integer> counts = new TreeMap<>();
        int refused = 0;
        out.println("nests: " + String.join(" ", nests));
        out.println("R: " + resultCode.stream().map(String::valueOf).sorted().toList());
        for (var site : listing.sites) {
            boolean side = hashed(site.held, nests);
            boolean isFlag = flag(site.target), isResult = resultNames.contains(ownerName(site.target));
            if (!isFlag && !isResult) continue;
            String why; boolean allowed;
            if (isFlag) {
                allowed = site.path.equals("invoke") && FLAG_CLASSES.contains(site.method.owner());
                why = allowed ? "flag/type invoke in its owners" : "flag/type reference outside its allowed invokes";
            } else if (side) { allowed = true; why = "hashed"; }
            else {
                var binding = declaration.brackets.get(site.method);
                allowed = resultCode.contains(site.target) && targets.contains(site.target) && site.path.equals("invoke") && binding != null
                        && binding.target.equals(ownerName(site.target)) && ownInvokes.merge(site.method, 1, Integer::sum) == 1;
                why = allowed ? "one invoke of its bound target" : "caller reference outside its one bound invoke";
            }
            String verdict = allowed ? "allowed" : "refused"; if (!allowed) refused++;
            counts.merge(verdict + " " + (side ? "hashed" : "caller"), 1, Integer::sum);
            out.println(verdict + "\t" + site.held.jar + "\t" + site.method + "\t" + site.path + "\t" + site.target + "\t" + why);
        }
        for (var extra : listing.extra) {
            boolean side = hashed(extra.held, nests), flag, result;
            if (extra.member != null) { flag = flag(extra.member); result = resultNames.contains(ownerName(extra.member)); }
            else { flag = Set.of("asCached", "withCached").contains(extra.string); result = distinctive.contains(extra.string); }
            if (!flag && !result) continue;
            boolean allowed = !flag && side;
            if (!allowed) refused++;
            counts.merge((allowed ? "allowed" : "refused") + " " + (side ? "hashed" : "caller"), 1, Integer::sum);
            out.println((allowed ? "allowed" : "refused") + "\t" + extra.held.jar + "\t" + extra.held.cls.name() + "\t" + extra.kind + "\t" + (extra.member != null ? extra.member : extra.string));
        }
        out.println("counts: " + counts);
        return refused == 0 ? 0 : 1;
    }
    public static void main(String[] args) {
        try {
            if (args.length < 5 || !(args[0].equals("check") || args[0].equals("reflective"))) throw new IOException("check|reflective NEST_JAR NESTS_FILE BRACKETS_FILE JAR...");
            Set<String> declared = new TreeSet<>(Files.readAllLines(Path.of(args[2])));
            List<Path> jars = Arrays.stream(args).skip(4).map(Path::of).toList();
            System.exit(check(Path.of(args[1]), declared, declaration(Path.of(args[3])), jars, System.out, args[0].equals("reflective")));
        } catch (Throwable e) { System.out.println("STOP: the listing failed: " + e); System.exit(2); }
    }
}
