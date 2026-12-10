import achates.ir.Ir;
import achates.kotlin.MetadataFacts;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

/** Dump1c <root dir>...: every member of every class file under each root that main's reader (KN1 to KN3) gives a true flag. */
public final class Dump1c {
    public static void main(String[] args) throws IOException {
        int classes = 0, facts = 0, flagged = 0;
        for (String a : args) {
            Path root = Path.of(a);
            List<Path> files;
            try (Stream<Path> s = Files.walk(root)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
            for (Path f : files) {
                ClassNode cls = new ClassNode();
                new ClassReader(Files.readAllBytes(f)).accept(cls, ClassReader.SKIP_CODE | ClassReader.SKIP_FRAMES);
                classes++;
                MetadataFacts facts1 = MetadataFacts.read(cls, Ir.Compiler.kotlinc);
                String rel = root.relativize(f).toString();
                for (var m : cls.methods) {
                    var mf = facts1.method(m.name, m.desc);
                    if (mf.isEmpty()) continue;
                    facts++;
                    List<String> parts = new ArrayList<>();
                    var ps = mf.get().parameters();
                    for (int i = 0; i < ps.size(); i++) {
                        if (ps.get(i).nullable()) parts.add("p" + i + ":nullable");
                        if (ps.get(i).unsigned()) parts.add("p" + i + ":unsigned");
                    }
                    if (mf.get().result().nullable()) parts.add("ret:nullable");
                    if (mf.get().result().unsigned()) parts.add("ret:unsigned");
                    if (!parts.isEmpty()) { flagged++; System.out.println(rel + "\t" + cls.name + "#" + m.name + m.desc + "\t" + String.join(",", parts)); }
                }
                for (var fd : cls.fields) {
                    if ((fd.access & Opcodes.ACC_STATIC) != 0) continue;
                    var ff = facts1.field(fd.name, fd.desc);
                    if (ff.isEmpty()) continue;
                    facts++;
                    List<String> parts = new ArrayList<>();
                    if (ff.get().nullable()) parts.add("field:nullable");
                    if (ff.get().unsigned()) parts.add("field:unsigned");
                    if (!parts.isEmpty()) { flagged++; System.out.println(rel + "\t" + cls.name + "." + fd.name + ":" + fd.desc + "\t" + String.join(",", parts)); }
                }
            }
        }
        System.err.println("classes " + classes + " members-with-fact " + facts + " flagged " + flagged);
    }
}
