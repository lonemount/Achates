import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;
/** List1c <dir>: every method id (<class>#<name><desc>, dots) of every class file under dir, one per line. */
public final class List1c {
    public static void main(String[] args) throws IOException {
        Path root = Path.of(args[0]);
        List<Path> files;
        try (Stream<Path> s = Files.walk(root)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
        for (Path f : files) {
            ClassNode cls = new ClassNode();
            new ClassReader(Files.readAllBytes(f)).accept(cls, ClassReader.SKIP_CODE | ClassReader.SKIP_FRAMES);
            for (var m : cls.methods) if (!m.name.equals("<clinit>") && (m.access & (org.objectweb.asm.Opcodes.ACC_ABSTRACT | org.objectweb.asm.Opcodes.ACC_NATIVE)) == 0) System.out.println(cls.name.replace('/', '.') + "#" + m.name + m.desc);
        }
    }
}
