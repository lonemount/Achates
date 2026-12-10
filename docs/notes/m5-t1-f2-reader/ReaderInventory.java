package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.zip.ZipFile;

/** One-off acceptance measurement: every class file already on record, through the production reader. */
public final class ReaderInventory {
    public static void main(String[] args) throws Exception {
        for (String arg : args) {
            Path path = Path.of(arg);
            int count = 0;
            if (Files.isDirectory(path)) {
                try (var files = Files.walk(path)) {
                    for (Path file : files.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
                        ClassFiles.parse(path.relativize(file).toString(), Files.readAllBytes(file));
                        count++;
                    }
                }
            } else {
                try (var zip = new ZipFile(path.toFile())) {
                    for (var entry : zip.stream().filter(e -> !e.isDirectory() && e.getName().endsWith(".class")).toList()) {
                        try (var in = zip.getInputStream(entry)) {
                            ClassFiles.parse(arg + "!" + entry.getName(), in.readAllBytes());
                        }
                        count++;
                    }
                }
            }
            System.out.println(arg + ": " + count + " class files parsed, zero failures");
        }
    }
}
