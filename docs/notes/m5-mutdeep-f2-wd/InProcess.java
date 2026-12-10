import java.io.ByteArrayOutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import javax.tools.ToolProvider;

/** The eleventh note's probe: an in-process javac's class path, omitted, the empty word, or an empty directory. */
public class InProcess {
    public static void main(String[] a) throws Exception {
        String mode = a[0];
        Path out = Path.of(a[1]), empty = Path.of(a[2]), source = Path.of(a[3]), launch = Path.of(a[4]);
        List<String> args = new ArrayList<>();
        switch (mode) {
            case "omitted" -> { }
            case "empty-word" -> args.addAll(List.of("--class-path", ""));
            case "empty-directory" -> args.addAll(List.of("--class-path", empty.toString(), "--source-path", empty.toString()));
            default -> throw new IllegalArgumentException(mode);
        }
        args.addAll(List.of("-d", out.toString(), source.toString()));
        ByteArrayOutputStream diagnostics = new ByteArrayOutputStream();
        int exit = ToolProvider.getSystemJavaCompiler().run(null, diagnostics, diagnostics, args.toArray(String[]::new));
        System.out.println("in-process, class path " + mode + ": exit " + exit
                + "; java.class.path is the launch's --class-path: " + launch.toString().equals(System.getProperty("java.class.path"))
                + "; Helper compiled from the working directory: " + Files.exists(out.resolve("Helper.class")));
    }
}
