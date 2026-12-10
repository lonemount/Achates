import java.io.*;
import java.nio.file.*;
import java.util.*;

/** K(c)'s M rule and instruction comparison. The nest set is always ClassFiles.nests on A's jar. */
public final class KeepCode {
    static boolean seed(ClassFiles.Klass cls, ClassFiles.Method method) throws IOException {
        for (var instruction : ClassFiles.instructions(method.code())) {
            int op = instruction.opcode();
            if (op == 187 && cls.cls(instruction.constant()).equals("achates/verify/CacheKey")) return true;
            if (ClassFiles.invoke(op)) {
                var member = cls.member(instruction.constant());
                if (member.owner().equals("achates/verify/MemoCache") && Set.of("get","put").contains(member.name())) return true;
            }
        }
        return false;
    }
    public static Map<ClassFiles.Member,List<ClassFiles.CodeLine>> methods(Map<String,ClassFiles.Klass> classes, Set<String> nests) throws IOException {
        Map<ClassFiles.Member,List<ClassFiles.CodeLine>> selected = new TreeMap<>(Comparator.comparing(ClassFiles.Member::toString));
        for (var cls : classes.values()) {
            if (ClassFiles.hashed(cls.name(),nests)) continue;
            Map<ClassFiles.Member,ClassFiles.Method> own = new HashMap<>(); Deque<ClassFiles.Member> todo = new ArrayDeque<>();
            for (var method : cls.methods()) {
                var id = new ClassFiles.Member(cls.name(),method.name(),method.desc()); own.put(id,method);
                if (seed(cls,method)) todo.add(id);
            }
            Set<ClassFiles.Member> seen = new HashSet<>();
            while (!todo.isEmpty()) {
                var id = todo.removeFirst(); if (!seen.add(id)) continue; var method = own.get(id);
                selected.put(id,ClassFiles.code(cls,method));
                for (var instruction : ClassFiles.instructions(method.code())) if (ClassFiles.invoke(instruction.opcode())) {
                    var member = cls.member(instruction.constant()); if (own.containsKey(member)) todo.add(member);
                }
            }
        }
        return Collections.unmodifiableMap(selected);
    }
    static Map<String,ClassFiles.Klass> classes(Path jar) throws IOException {
        Map<String,ClassFiles.Klass> out = new TreeMap<>();
        for (var entry : ClassFiles.jar(jar).entrySet()) if (entry.getKey().endsWith(".class")) {
            var cls = ClassFiles.parse(entry.getValue()); if (!entry.getKey().equals(cls.name()+".class")) throw new IOException("entry name differs from this_class");
            if (!cls.name().startsWith("achates/cli/") || out.putIfAbsent(cls.name(),cls) != null) throw new IOException("CLI package or duplicate identity: " + cls.name());
        }
        return out;
    }
    static Path cli(Path lib) throws IOException {
        List<Path> jars; try (var files = Files.list(lib)) { jars = files.filter(p -> References.cli(p.getFileName().toString())).toList(); }
        if (jars.size() != 1) throw new IOException("expected one CLI jar, found " + jars.size()); return jars.getFirst();
    }
    public static List<String> compare(Map<ClassFiles.Member,List<ClassFiles.CodeLine>> a, Map<ClassFiles.Member,List<ClassFiles.CodeLine>> b) {
        var ids = new TreeSet<ClassFiles.Member>(Comparator.comparing(ClassFiles.Member::toString)); ids.addAll(a.keySet()); ids.addAll(b.keySet());
        List<String> differences = new ArrayList<>();
        for (var id : ids) {
            var left = a.get(id); var right = b.get(id);
            if (left == null || right == null) { differences.add(id + ": only in " + (left == null ? "B" : "A")); continue; }
            if (left.equals(right)) continue;
            int i = 0; while (i < Math.min(left.size(),right.size()) && left.get(i).equals(right.get(i))) i++;
            differences.add(id + ": instruction " + i + ": A " + (i < left.size() ? left.get(i) : "end") + " | B " + (i < right.size() ? right.get(i) : "end"));
        }
        return List.copyOf(differences);
    }
    public static void main(String[] args) {
        try {
            if (args.length != 3) throw new IOException("K(c) keep takes A_LIB B_LIB DECLARED_NESTS");
            Path a = cli(Path.of(args[0])), b = cli(Path.of(args[1]));
            Set<String> nests = ClassFiles.nests(a,KeyCode.declaration(Path.of(args[2])));
            var ma = methods(classes(a),nests); var mb = methods(classes(b),nests);
            System.out.println("M: " + mb.keySet());
            var differences = compare(ma,mb); differences.forEach(s -> System.out.println("DIFF " + s));
            System.out.println("K(c) keep: " + differences.size() + " differences; " + ma.size() + " A methods; " + mb.size() + " B methods");
            if (!differences.isEmpty()) System.exit(1);
        } catch (Throwable e) { System.out.println("STOP: K(c) keep: " + e); System.exit(2); }
    }
}
