import java.io.*;
import java.nio.file.*;
import java.util.*;

/** K(c)'s target/header half, using the shared format reader and the one bracket declaration. */
public final class ShapeCode {
    public record Result(List<String> differences, List<String> stops) {}
    record Header(int flags, String parent, List<String> interfaces, List<String> permitted) {}
    static Header header(ClassFiles.Klass cls) { return new Header(cls.flags(),cls.parent(),cls.interfaces(),cls.permitted()); }
    public static Map<String,ClassFiles.Klass> classes(Path lib) throws IOException {
        List<Path> jars;
        try (var files = Files.list(lib)) { jars = files.filter(p -> p.toString().endsWith(".jar")).sorted().toList(); }
        Map<String,ClassFiles.Klass> out = new TreeMap<>();
        for (var loaded : References.load(jars)) out.put(loaded.cls().name(),loaded.cls());
        return Collections.unmodifiableMap(out);
    }
    static ClassFiles.Klass owner(Map<String,ClassFiles.Klass> classes, String name) throws IOException {
        var cls = classes.get(name); if (cls == null) throw new IOException("owner absent: " + name); return cls;
    }
    static ClassFiles.Method method(ClassFiles.Klass cls, ClassFiles.Member identity) throws IOException {
        var found = cls.methods().stream().filter(m -> m.name().equals(identity.name()) && m.desc().equals(identity.desc())).toList();
        if (found.size() != 1) throw new IOException("method held " + found.size() + " times: " + identity); return found.getFirst();
    }
    public static Result check(Map<String,ClassFiles.Klass> a, Map<String,ClassFiles.Klass> b, References.Declaration declaration) throws IOException {
        List<String> differences = new ArrayList<>(), stops = new ArrayList<>(); Set<String> owners = new TreeSet<>();
        for (String target : new TreeSet<>(References.TARGET_NAMES)) {
            int dot = target.lastIndexOf('.'); String name = target.substring(0,dot), method = target.substring(dot+1);
            var left = owner(a,name); var right = owner(b,name);
            if (owners.add(name)) {
                if (!header(left).equals(header(right))) differences.add(name + ": A " + header(left) + " | B " + header(right));
                if ((right.flags() & 16) == 0 || (right.flags() & (512|1024)) != 0 || !Objects.equals(right.parent(),"java/lang/Object")
                        || !right.interfaces().isEmpty() || !right.permitted().isEmpty()) stops.add(name + ": target owner is not final/Object/no-superinterface");
            }
            var ma = left.methods().stream().filter(m -> m.name().equals(method)).toList();
            var mb = right.methods().stream().filter(m -> m.name().equals(method)).toList();
            if (ma.size() != 1 || mb.size() != 1) { stops.add(target + ": methods of the name A=" + ma.size() + " B=" + mb.size()); continue; }
            if (ma.getFirst().flags() != mb.getFirst().flags() || !ma.getFirst().desc().equals(mb.getFirst().desc()))
                differences.add(target + ": method flags/descriptor differ");
        }
        for (var binding : declaration.brackets().values()) {
            var cls = owner(b,binding.method().owner()); var method = method(cls,binding.method());
            if (cls.flags() != binding.classFlags() || !Objects.equals(cls.parent(),binding.parent()) || !cls.interfaces().equals(binding.interfaces())
                    || !cls.permitted().isEmpty()) stops.add(binding.method().owner() + ": bracketing class differs from declaration");
            if (method.flags() != binding.methodFlags() || (method.flags() & (64|4096)) != 0)
                stops.add(binding.method() + ": bracketing method differs from declaration, is bridge or synthetic");
        }
        return new Result(List.copyOf(differences),List.copyOf(stops));
    }
    public static void main(String[] args) {
        try {
            if (args.length != 3) throw new IOException("K(c) shape takes A_LIB B_LIB BRACKETS");
            Result result = check(classes(Path.of(args[0])),classes(Path.of(args[1])),References.declaration(Path.of(args[2])));
            result.differences.forEach(s -> System.out.println("DIFF " + s)); result.stops.forEach(s -> System.out.println("STOP: " + s));
            System.out.println("K(c) shape: " + result.differences.size() + " differences; " + result.stops.size() + " stops");
            if (!result.stops.isEmpty()) System.exit(2); if (!result.differences.isEmpty()) System.exit(1);
        } catch (Throwable e) { System.out.println("STOP: K(c) shape: " + e); System.exit(2); }
    }
}
