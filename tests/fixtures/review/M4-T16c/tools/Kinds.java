// The facts of the class files that the leaf rule reads: for every class file under the directories given, the `kind` that
// docs/ir-spec.md 2.6 gives it (final: ACC_FINAL; class: neither final nor abstract; abstract: ACC_ABSTRACT and not an
// interface; interface: ACC_INTERFACE), its superclass, and which classes name it as their superclass. From those the
// classes that docs/ownership.md section 3 would take as leaf classes, were every class of the directory analysed (kind
// `class`, super java/lang/Object, named as super by no class). Reads the header's access_flags, as the lifter does
// (not the InnerClasses attribute, whose flags differ for a nested class). Output sorted by name, one line per class, then
// the leaf list: run.sh pins it per compiler in expected/kinds-<compiler>.txt.
//   java Kinds <dir>...
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;

public class Kinds {
    public static void main(String[] args) throws Exception {
        TreeMap<String, String[]> cls = new TreeMap<>();
        for (String d : args) {
            try (Stream<Path> s = Files.walk(Path.of(d))) {
                for (Path p : s.filter(x -> x.toString().endsWith(".class")).collect(Collectors.toList())) {
                    ClassReader r = new ClassReader(Files.readAllBytes(p));
                    int a = r.getAccess();
                    String kind = (a & Opcodes.ACC_INTERFACE) != 0 ? "interface" : (a & Opcodes.ACC_ABSTRACT) != 0 ? "abstract" : (a & Opcodes.ACC_FINAL) != 0 ? "final" : "class";
                    cls.put(r.getClassName(), new String[]{kind, r.getSuperName(), String.format("0x%04x", a)});
                }
            }
        }
        TreeMap<String, List<String>> subs = new TreeMap<>();
        for (var e : cls.entrySet()) subs.computeIfAbsent(e.getValue()[1], k -> new ArrayList<>()).add(e.getKey());
        List<String> leaves = new ArrayList<>();
        for (var e : cls.entrySet()) {
            String[] v = e.getValue();
            List<String> by = subs.getOrDefault(e.getKey(), List.of());
            System.out.println(e.getKey() + " kind=" + v[0] + " super=" + v[1] + " flags=" + v[2] + (by.isEmpty() ? "" : " extended-by=" + by));
            if (v[0].equals("class") && v[1].equals("java/lang/Object") && by.isEmpty()) leaves.add(e.getKey());
        }
        System.out.println("leaf classes by docs/ownership.md section 3: " + leaves);
    }
}
