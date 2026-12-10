// Reviewer driver for M6-T5: assembles a listing with the product's test assembler (achates.fixture.Assembler, the one
// `achates fixtures build` uses) into a directory of class files, and prints the entry id of every static method of the
// listing's classes, one per line, from the class files it wrote (so run.sh asks `achates extract` about each of them).
// Usage: java -cp <install lib>/* Asm5 <listing.asm> <out dir>
import achates.fixture.Assembler;
import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

public final class Asm5 {
    public static void main(String[] args) throws Exception {
        Path src = Path.of(args[0]), out = Path.of(args[1]);
        Files.createDirectories(out);
        var problems = Assembler.assemble(src, out);
        if (!problems.isEmpty()) {
            for (var p : problems) System.err.println("Asm5: " + p);
            System.exit(1);
        }
        List<Path> classes = new ArrayList<>();
        try (var s = Files.walk(out)) { s.filter(p -> p.toString().endsWith(".class")).sorted().forEach(classes::add); }
        for (Path c : classes) {
            ClassNode cn = new ClassNode();
            new ClassReader(Files.readAllBytes(c)).accept(cn, ClassReader.SKIP_FRAMES);
            for (MethodNode m : cn.methods) {
                if ((m.access & Opcodes.ACC_STATIC) == 0 || m.name.startsWith("<")) continue;
                System.out.println(cn.name.replace('/', '.') + "#" + m.name + m.desc);
            }
        }
    }
}
