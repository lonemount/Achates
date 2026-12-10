import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

class Refresh {
    static String git(String... args) throws Exception {
        var cmd = new ArrayList<String>(List.of("git")); cmd.addAll(List.of(args));
        var p = new ProcessBuilder(cmd).redirectError(ProcessBuilder.Redirect.INHERIT).start();
        String out = new String(p.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
        if (p.waitFor() != 0) throw new IllegalStateException(cmd.toString());
        return out;
    }
    static List<String> lines(String s) { return new ArrayList<>(List.of(s.split("\n", -1))).subList(0, s.split("\n", -1).length - 1); }
    static final Pattern H = Pattern.compile("@@ -(\\d+)(?:,(\\d+))? \\+(\\d+)(?:,(\\d+))? @@(.*)");
    static int count(String s) { return s == null ? 1 : Integer.parseInt(s); }
    static List<String> changes(List<String> ls) {
        return ls.stream().filter(s -> (s.startsWith("+") && !s.startsWith("+++")) || (s.startsWith("-") && !s.startsWith("---"))).toList();
    }
    public static void main(String[] args) throws Exception {
        for (String id : args) {
            Path patch = Path.of("mutation/patches/" + id + ".patch");
            List<String> old = lines(Files.readString(patch));
            List<String> out = new ArrayList<>();
            String file = null; int delta = 0, hunks = 0, ctxChanged = 0;
            List<String> base = null, now = null; Map<Integer,Integer> map = null;
            for (int n = 0; n < old.size();) {
                String ln = old.get(n++);
                if (ln.startsWith("--- a/")) {
                    file = ln.substring(6); delta = 0;
                    base = lines(git("show", "325f3d9a2:" + file));
                    now = lines(Files.readString(Path.of(file)));
                    map = new HashMap<>();
                    int b = 1, c = 1;
                    for (String d : git("diff", "--unified=0", "325f3d9a2", "HEAD", "--", file).split("\n", -1)) {
                        Matcher m = H.matcher(d);
                        if (!m.matches()) continue;
                        int at = Integer.parseInt(m.group(1)), removed = count(m.group(2)), added = count(m.group(4));
                        int first = removed == 0 ? at + 1 : at;
                        while (b < first) map.put(b++, c++);
                        b += removed; c += added;
                    }
                    while (b <= base.size()) map.put(b++, c++);
                }
                Matcher h = H.matcher(ln);
                if (!h.matches()) { out.add(ln); continue; }
                int oc = count(h.group(2)), nc = count(h.group(4));
                List<String> body = new ArrayList<>(); int consumedOld = 0, consumedNew = 0;
                while (consumedOld < oc || consumedNew < nc) {
                    String s = old.get(n++); body.add(s);
                    if (!s.startsWith("+")) consumedOld++;
                    if (!s.startsWith("-")) consumedNew++;
                }
                var pre = body.stream().filter(s -> !s.startsWith("+")).map(s -> s.isEmpty() ? "" : s.substring(1)).toList();
                var matches = new ArrayList<Integer>();
                for (int k = 0; k + pre.size() <= base.size(); k++) if (base.subList(k, k + pre.size()).equals(pre)) matches.add(k);
                if (matches.size() != 1) throw new IllegalStateException(id + " ambiguous base " + ln + " " + matches);
                int first = 0, last = body.size() - 1;
                while (!body.get(first).startsWith("+") && !body.get(first).startsWith("-")) first++;
                while (!body.get(last).startsWith("+") && !body.get(last).startsWith("-")) last--;
                int baseStart = matches.getFirst() + first + 1;
                Integer currentStart = map.get(baseStart);
                if (currentStart == null) throw new IllegalStateException(id + " changed protected anchor " + baseStart);
                List<String> run = body.subList(first, last + 1);
                int removedRun = (int)run.stream().filter(s -> !s.startsWith("+")).count();
                var runPre = run.stream().filter(s -> !s.startsWith("+")).map(s -> s.isEmpty() ? "" : s.substring(1)).toList();
                if (!now.subList(currentStart - 1, currentStart - 1 + removedRun).equals(runPre)) throw new IllegalStateException(id + " changed protected run");
                int newStart = currentStart - first;
                out.add("@@ -" + newStart + (h.group(2) == null ? "" : "," + oc) + " +" + (newStart + delta) + (h.group(4) == null ? "" : "," + nc) + " @@" + h.group(5));
                for (int k = 0; k < first; k++) {
                    String s = " " + now.get(newStart - 1 + k);
                    // Preserve the patch's existing representation of a blank context line.
                    if (s.equals(" ") && body.get(k).isEmpty()) s = "";
                    out.add(s); if (!s.equals(body.get(k))) ctxChanged++;
                }
                out.addAll(run);
                for (int k = last + 1; k < body.size(); k++) {
                    String s = " " + now.get(currentStart - 1 + removedRun + k - last - 1);
                    if (s.equals(" ") && body.get(k).isEmpty()) s = "";
                    out.add(s); if (!s.equals(body.get(k))) ctxChanged++;
                }
                delta += nc - oc; hunks++;
            }
            if (!changes(old).equals(changes(out))) throw new IllegalStateException(id + " changed edits");
            Files.writeString(patch, String.join("\n", out) + "\n");
            System.out.printf("%s\t%d\t%d\t%d\tidentical -/+ lines; hunk counts and metadata unchanged%n", id, hunks, ctxChanged, changes(old).size());
        }
    }
}
