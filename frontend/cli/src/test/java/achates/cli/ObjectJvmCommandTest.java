package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class ObjectJvmCommandTest {
    @TempDir Path tmp;
    @Test void validatedDocumentSuppliesReceiverAndConstructorMetadataToTheWorker() throws Exception {
        var source = tmp.resolve("p/Box.java");
        Files.createDirectories(source.getParent());
        Files.writeString(source, """
            package p;
            public final class Box {
              public int x;
              public Box() {}
              public Box(int n) { x = n; }
              public int bump(int n) { x += n; return x; }
            }
            """);
        var classes = Files.createDirectories(tmp.resolve("classes"));
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null,
                "--release", "21", "-d", classes.toString(), source.toString()));
        var record = ObjectShapesTest.record("p.Box", Ir.ClassKind.FINAL, "java.lang.Object", true);
        var ctor = ObjectShapesTest.method("p.Box#<init>(I)V", List.of(ObjectShapesTest.param("this", "Lp/Box;"), ObjectShapesTest.param("n", "I")), Ir.Type.V);
        var bump = ObjectShapesTest.method("p.Box#bump(I)I", List.of(ObjectShapesTest.param("this", "Lp/Box;"), ObjectShapesTest.param("n", "I")), Ir.Type.I);
        var doc = new Ir.Document(List.of(ctor, bump), List.of(record));
        var ir = tmp.resolve("ir.json");
        Files.write(ir, IrWriter.write(doc));
        assertTrue(IrValidator.validate(Files.readAllBytes(ir)).isEmpty());
        var inputs = tmp.resolve("in.ndjson");
        Files.writeString(inputs, "{\"v\":\"achates-value/0.1\",\"args\":[{\"x\":2},3]}\n");
        var command = Main.commandLine();
        var out = new StringWriter();
        var err = new StringWriter();
        command.setOut(new PrintWriter(out, true));
        command.setErr(new PrintWriter(err, true));
        assertEquals(0, command.execute("jvm-run", "--classpath", classes.toString(), "--method", bump.id(), "--ir", ir.toString(),
                "--inputs", inputs.toString(), "--writes", "0", "--heap-check", "--no-cache"), err.toString());
        assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":5,\"post\":[{\"x\":5}]}\n", out.toString());
        out.getBuffer().setLength(0);
        Files.writeString(inputs, "{\"v\":\"achates-value/0.1\",\"args\":[7]}\n");
        assertEquals(0, command.execute("jvm-run", "--classpath", classes.toString(), "--method", ctor.id(), "--ir", ir.toString(),
                "--inputs", inputs.toString(), "--heap-check", "--no-cache"), err.toString());
        assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":{\"x\":7},\"post\":[]}\n", out.toString());
    }
}
