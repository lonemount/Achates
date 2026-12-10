import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.stream.Stream;

/**
 * The architect's census for J2's gap (docs/notes/m5-t2-f1-gap.md): the CONSTANT_Dynamic entries of a corpus,
 * read from the bytes alone (no ASM), with CF6's size and depth as the design defines them, by a work list.
 * Usage: GapCensus <label> jrt | <dir> | <jar>... Prints one summary line per corpus and one line per class that
 * has a dynamic constant (its name, entries, largest size, largest depth).
 */
public final class GapCensus {
    static final long CAP = 1L << 40;
    static int files, withDynamic, invalid, cycles;
    static long maxSize, maxDepth;
    static final Map<Long, Integer> bySize = new TreeMap<>();
    static final List<String> lines = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        String label = args[0];
        for (int i = 1; i < args.length; i++) {
            String a = args[i];
            if (a.equals("jrt")) {
                FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
                try (Stream<Path> s = Files.walk(jrt.getPath("/modules"))) {
                    for (Path p : (Iterable<Path>) s.filter(q -> q.toString().endsWith(".class"))::iterator) {
                        one(p.toString(), Files.readAllBytes(p));
                    }
                }
            } else if (Files.isDirectory(Path.of(a))) {
                try (Stream<Path> s = Files.walk(Path.of(a))) {
                    for (Path p : (Iterable<Path>) s.filter(q -> q.toString().endsWith(".class") && Files.isRegularFile(q))::iterator) {
                        one(p.toString(), Files.readAllBytes(p));
                    }
                }
            } else {
                try (JarFile jar = new JarFile(a, false)) {
                    for (JarEntry e : (Iterable<JarEntry>) jar.stream()::iterator) {
                        if (!e.isDirectory() && e.getName().endsWith(".class")) {
                            try (InputStream in = jar.getInputStream(e)) { one(a + "!" + e.getName(), in.readAllBytes()); }
                        }
                    }
                }
            }
        }
        System.out.println("corpus=" + label + " classFiles=" + files + " withDynamic=" + withDynamic + " cycles=" + cycles
                + " invalid=" + invalid + " maxSize=" + maxSize + " maxDepth=" + maxDepth + " classesByLargestSize=" + bySize);
        lines.forEach(System.out::println);
    }

    static int u1(byte[] b, int p) { return b[p] & 255; }
    static int u2(byte[] b, int p) { return (b[p] & 255) << 8 | b[p + 1] & 255; }
    static long u4(byte[] b, int p) { return (long) u2(b, p) << 16 | u2(b, p + 2); }

    static void one(String name, byte[] b) {
        files++;
        try {
            if (b.length < 10 || u4(b, 0) != 0xcafebabeL) { return; }
            int count = u2(b, 8);
            int[] tag = new int[count];
            int[] at = new int[count];
            int p = 10;
            boolean dynamic = false;
            for (int i = 1; i < count; i++) {
                int t = u1(b, p);
                tag[i] = t; at[i] = p + 1;
                switch (t) {
                    case 1 -> p += 3 + u2(b, p + 1);
                    case 3, 4, 9, 10, 11, 12, 17, 18 -> p += 5;
                    case 5, 6 -> { p += 9; i++; }
                    case 7, 8, 16, 19, 20 -> p += 3;
                    case 15 -> p += 4;
                    default -> { return; }
                }
                if (t == 17) { dynamic = true; }
            }
            if (!dynamic) { return; }
            withDynamic++;
            p += 6;
            p += 2 + 2 * u2(b, p);
            for (int m = 0; m < 2; m++) {
                int n = u2(b, p); p += 2;
                for (int i = 0; i < n; i++) { p += 6; p = skipAttributes(b, p); }
            }
            int n = u2(b, p); p += 2;
            List<Integer> bsm = new ArrayList<>();
            for (int i = 0; i < n; i++) {
                int nameIndex = u2(b, p);
                long length = u4(b, p + 2);
                if (tag[nameIndex] == 1 && utf(b, at[nameIndex]).equals("BootstrapMethods")) { bsm.add(p + 6); bsm.add((int) length); }
                p += 6 + (int) length;
            }
            if (bsm.size() != 2) { invalid++; lines.add(name + " invalid: " + bsm.size() / 2 + " BootstrapMethods"); return; }
            int start = bsm.get(0);
            int end = start + bsm.get(1);
            int methods = u2(b, start);
            int[] entry = new int[methods];
            int q = start + 2;
            for (int j = 0; j < methods; j++) { entry[j] = q; q += 4 + 2 * u2(b, q + 2); }
            if (q != end) { invalid++; lines.add(name + " invalid: BootstrapMethods length"); return; }
            long[] size = new long[count];
            long[] depth = new long[count];
            byte[] state = new byte[count]; // 0 unseen, 1 open, 2 done
            int dynamics = 0;
            long classSize = 0, classDepth = 0;
            for (int d = 1; d < count; d++) {
                if (tag[d] != 17) { continue; }
                dynamics++;
                Deque<Integer> work = new ArrayDeque<>();
                work.push(d);
                while (!work.isEmpty()) {
                    int x = work.peek();
                    if (state[x] == 2) { work.pop(); continue; }
                    int bi = u2(b, at[x]);
                    if (bi >= methods) { invalid++; lines.add(name + " invalid: bootstrap index"); return; }
                    int e = entry[bi];
                    int refs = 1 + u2(b, e + 2);
                    if (state[x] == 0) {
                        state[x] = 1;
                        for (int r = 0; r < refs; r++) {
                            int y = u2(b, r == 0 ? e : e + 2 + 2 * r);
                            if (y == 0 || y >= count || tag[y] == 0) { invalid++; lines.add(name + " invalid: reference " + y); return; }
                            if (tag[y] != 17) { continue; }
                            if (state[y] == 1) { cycles++; lines.add(name + " cycle at #" + y); return; }
                            if (state[y] == 0) { work.push(y); }
                        }
                    } else {
                        long s = 1, h = 1;
                        for (int r = 0; r < refs; r++) {
                            int y = u2(b, r == 0 ? e : e + 2 + 2 * r);
                            if (tag[y] == 17) { s = Math.min(CAP, s + size[y]); h = Math.max(h, 1 + depth[y]); }
                        }
                        size[x] = s; depth[x] = h; state[x] = 2;
                        work.pop();
                    }
                }
                classSize = Math.max(classSize, size[d]);
                classDepth = Math.max(classDepth, depth[d]);
            }
            maxSize = Math.max(maxSize, classSize);
            maxDepth = Math.max(maxDepth, classDepth);
            bySize.merge(classSize, 1, Integer::sum);
            lines.add(name + " dynamics=" + dynamics + " size=" + classSize + " depth=" + classDepth);
        } catch (RuntimeException e) {
            invalid++;
            lines.add(name + " unreadable here: " + e);
        }
    }

    static int skipAttributes(byte[] b, int p) {
        int n = u2(b, p); p += 2;
        for (int i = 0; i < n; i++) { p += 6 + (int) u4(b, p + 2); }
        return p;
    }

    static String utf(byte[] b, int p) {
        int length = u2(b, p);
        return new String(Arrays.copyOfRange(b, p + 2, p + 2 + length), java.nio.charset.StandardCharsets.ISO_8859_1);
    }
}
