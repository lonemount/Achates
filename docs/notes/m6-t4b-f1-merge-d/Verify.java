import java.nio.file.*;
import java.util.*;

class Verify {
    public static void main(String[] args) throws Exception {
        for (String id : args) {
            String path = "mutation/patches/" + id + ".patch";
            var p = new ProcessBuilder("git", "show", "414e5785b:" + path).start();
            String original = new String(p.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
            if (p.waitFor() != 0) throw new IllegalStateException(path);
            String[] before = original.split("\n", -1), after = Files.readString(Path.of(path)).split("\n", -1);
            if (before.length != after.length) throw new IllegalStateException(path + ": line count");
            int contexts = 0, headers = 0;
            for (int k = 0; k < before.length; k++) {
                String a = before[k], b = after[k];
                if (a.equals(b)) continue;
                if (a.startsWith("@@ ") && b.startsWith("@@ ") &&
                    a.replaceAll("(?<=[-+])\\d+", "N").equals(b.replaceAll("(?<=[-+])\\d+", "N"))) headers++;
                else if (a.startsWith(" ") && b.startsWith(" ")) contexts++;
                else throw new IllegalStateException(path + ": forbidden change at patch line " + (k + 1));
            }
            System.out.printf("%s: PASS; %d context lines, %d header offsets; all other bytes identical%n", id, contexts, headers);
        }
    }
}
