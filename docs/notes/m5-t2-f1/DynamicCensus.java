package achates.lift;

import java.net.URI;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.zip.ZipFile;

/**
 * CF6 on record (docs/notes/m5-t2-f1.md): a measurement, not a check. Every class file of a corpus goes through the production
 * reader (CF1 to CF6, ClassFiles.reader). Independently of CF6's walk, a loop of its own reads each class file's constant-pool
 * tags (JVMS 4.4, Table 4.4-B) and counts its CONSTANT_Dynamic (17) and CONSTANT_InvokeDynamic (18) entries. A class file with
 * a CONSTANT_Dynamic entry is listed by name; none is expected. Compiled into scratch in package achates.lift, as Nesting.
 *
 * Usage: {@code DynamicCensus <corpus> <jar|dir|jrt>...}
 */
public final class DynamicCensus {
    private static int classes;
    private static int failures;
    private static int stops;
    private static int withDynamic;
    private static int withInvokeDynamic;
    private static long dynamicEntries;
    private static int poolFailures;
    private static final List<String> messages = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        for (int i = 1; i < args.length; i++) {
            String arg = args[i];
            if (arg.equals("jrt")) {
                tree(FileSystems.getFileSystem(URI.create("jrt:/")).getPath("/modules"), "jrt:");
            } else if (Files.isDirectory(Path.of(arg))) {
                tree(Path.of(arg), arg + "/");
            } else {
                try (var zip = new ZipFile(arg)) {
                    for (var entry : zip.stream().filter(e -> !e.isDirectory() && e.getName().endsWith(".class"))
                            .sorted((a, b) -> a.getName().compareTo(b.getName())).toList()) {
                        try (var in = zip.getInputStream(entry)) {
                            one(arg + "!" + entry.getName(), in.readAllBytes());
                        }
                    }
                }
            }
        }
        System.out.println("corpus " + args[0] + ": " + classes + " class files; " + failures + " reader failures (" + stops
                + " run stops, CF5 or CF6); " + withDynamic + " with a CONSTANT_Dynamic entry (" + dynamicEntries + " entries); "
                + withInvokeDynamic + " with a CONSTANT_InvokeDynamic entry; " + poolFailures + " pools the own loop could not read");
        for (String m : messages) { System.out.println("  " + m); }
    }

    private static void tree(Path root, String prefix) throws Exception {
        try (var files = Files.walk(root)) {
            for (Path file : files.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
                one(prefix + root.relativize(file), Files.readAllBytes(file));
            }
        }
    }

    private static void one(String name, byte[] bytes) {
        classes++;
        try {
            ClassFiles.reader(name, bytes);
        } catch (LiftFailure failure) {
            failures++;
            if (ClassFiles.runStop(failure)) { stops++; }
            if (messages.size() < 20) { messages.add("reader: " + name + ": " + failure.getMessage()); }
        }
        int[] counts = tags(bytes);
        if (counts == null) {
            poolFailures++;
            if (messages.size() < 20) { messages.add("pool: " + name); }
            return;
        }
        if (counts[17] > 0) {
            withDynamic++;
            dynamicEntries += counts[17];
            if (messages.size() < 20) { messages.add("CONSTANT_Dynamic: " + name + ": " + counts[17]); }
        }
        if (counts[18] > 0) { withInvokeDynamic++; }
    }

    /** The number of entries of each tag, or null when the pool does not parse. */
    private static int[] tags(byte[] b) {
        int[] counts = new int[256];
        if (b.length < 10) { return null; }
        int count = ((b[8] & 0xff) << 8) | (b[9] & 0xff);
        int at = 10;
        for (int i = 1; i < count; i++) {
            if (at >= b.length) { return null; }
            int tag = b[at] & 0xff;
            counts[tag]++;
            switch (tag) {
                case 1 -> {
                    if (at + 3 > b.length) { return null; }
                    at += 3 + (((b[at + 1] & 0xff) << 8) | (b[at + 2] & 0xff));
                }
                case 3, 4, 9, 10, 11, 12, 17, 18 -> at += 5;
                case 5, 6 -> { at += 9; i++; }
                case 7, 8, 16, 19, 20 -> at += 3;
                case 15 -> at += 4;
                default -> { return null; }
            }
        }
        return at <= b.length ? counts : null;
    }
}
