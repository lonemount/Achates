package achates.affected;

import java.nio.file.*;
import java.util.*;
import java.util.stream.*;

public class Dirty2 {
    static Map<String, String> read(Path root) throws Exception {
        Map<String, String> m = new TreeMap<>();
        Path lean = root.resolve("lean");
        try (Stream<Path> s = Files.walk(lean)) {
            for (Path p : s.filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".lean")).toList()) {
                String rel = lean.relativize(p).toString();
                if (rel.startsWith("AchatesExec/") || rel.equals("AchatesExec.lean")) m.put(rel, Files.readString(p));
            }
        }
        return m;
    }
    public static void main(String[] a) throws Exception {
        RuntimeChange c = RuntimeChange.compare(read(Path.of(a[0])), read(Path.of(a[1])));
        for (int i = 2; i < a.length; i++) {
            String text = Files.readString(Path.of(a[i]));
            Set<String> toks = LeanSource.tokens(LeanSource.stripComments(text));
            List<String> hit = toks.stream().filter(t -> c.touches(Set.of(t))).toList();
            System.out.println(a[i] + ": " + toks.size() + " tokens, touching: " + hit);
        }
    }
}
