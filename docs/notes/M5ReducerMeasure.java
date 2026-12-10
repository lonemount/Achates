import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.Pattern;
import java.util.zip.ZipFile;

/** Retrospective R4 entry fingerprints, not a pass store or reducer implementation. */
class M5ReducerMeasure {
    static final Map<String, SortedMap<String, byte[]>> jars = new HashMap<>();
    static final Map<Path, byte[]> rawHashes = new HashMap<>();
    static final Map<Path, byte[]> projectHashes = new HashMap<>();
    static final Map<Path, String> wholeInstalls = new HashMap<>();
    static final Map<String, SortedMap<String, String>> trees = new HashMap<>();
    static final Pattern load = Pattern.compile(".*\\[class,load\\] ([^ ]+) source: file:(.*)");
    static final Set<String> projects = new TreeSet<>();
    static SortedMap<String, byte[]> entries(Path file) throws Exception {
        String key = file.toString();
        if (jars.containsKey(key)) return jars.get(key);
        SortedMap<String, byte[]> entries = new TreeMap<>();
        try (ZipFile zip = new ZipFile(file.toFile())) {
            var it = zip.entries();
            while (it.hasMoreElements()) {
                var entry = it.nextElement();
                try(var in=zip.getInputStream(entry)) {
                    entries.put(entry.getName(), MessageDigest.getInstance("SHA-256").digest(in.readAllBytes()));
                }
            }
        }
        jars.put(key, entries); return entries;
    }
    static void part(MessageDigest hash, String name, byte[] bytes) {
        hash.update(name.getBytes(StandardCharsets.UTF_8)); hash.update((byte)0);
        hash.update(Long.toString(bytes.length).getBytes(StandardCharsets.US_ASCII)); hash.update((byte)0);
        hash.update(bytes);
    }
    static String install(Path dir, Map<String, Set<String>> trace, boolean whole) throws Exception {
        if (whole && wholeInstalls.containsKey(dir)) return wholeInstalls.get(dir);
        MessageDigest hash = MessageDigest.getInstance("SHA-256");
        for (String script : List.of("bin/achates", "bin/achates.bat")) part(hash, script, raw(dir.resolve(script)));
        try (var paths = Files.list(dir.resolve("lib"))) {
            for (Path jar : paths.sorted().toList()) {
                String name = jar.getFileName().toString();
                if (!name.endsWith(".jar")) continue;
                if (!projects.contains(name)) { part(hash, name, raw(jar)); continue; }
                boolean cli = name.startsWith("cli-");
                if (!whole && !cli && !trace.containsKey(name)) continue;
                part(hash, "jar", name.getBytes(StandardCharsets.UTF_8));
                if(whole || !cli) {part(hash,"entries",project(jar)); continue;}
                for (var entry : entries(jar).entrySet()) {
                    if (!whole && cli && entry.getKey().endsWith(".class")
                            && !trace.getOrDefault(name, Set.of()).contains(entry.getKey())) continue;
                    part(hash, entry.getKey(), entry.getValue());
                }
            }
        }
        String result=HexFormat.of().formatHex(hash.digest());
        if (whole) wholeInstalls.put(dir,result);
        return result;
    }
    static byte[] raw(Path path) throws Exception {
        if(!rawHashes.containsKey(path)) rawHashes.put(path,MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(path)));
        return rawHashes.get(path);
    }
    static byte[] project(Path path) throws Exception {
        if(!projectHashes.containsKey(path)) {
            MessageDigest hash=MessageDigest.getInstance("SHA-256");
            for(var entry:entries(path).entrySet()) part(hash,entry.getKey(),entry.getValue());
            projectHashes.put(path,hash.digest());
        }
        return projectHashes.get(path);
    }
    static SortedMap<String, String> tree(Path history, String rev) throws Exception {
        if (trees.containsKey(rev)) return trees.get(rev);
        SortedMap<String, String> result = new TreeMap<>();
        for (String line : Files.readAllLines(history.resolve(rev + ".tree.tsv"))) {
            String[] row = line.split("\t",2); result.put(row[0],row[1]);
        }
        trees.put(rev,result); return result;
    }
    static String text(Map<String, String> tree, String path) throws Exception {
        String id = tree.get(path);
        return id == null ? "" : new String(M5InstallHistory.blob(id), StandardCharsets.UTF_8);
    }
    static boolean under(String path, String selection) {
        return selection.endsWith("*") ? path.startsWith(selection.substring(0,selection.length()-1))
                : path.equals(selection) || path.startsWith(selection + "/");
    }
    // Compare the rest of reads by content identity. A git blob id names exactly
    // those bytes; the fingerprint is an equality test, not reads_key's encoding.
    static String rest(SortedMap<String,String> tree, String set) throws Exception {
        String dir = "tests/fixtures/review/" + set;
        String reads = text(tree,dir + "/reads");
        if (reads.isEmpty()) return "absent";
        List<String> selections = new ArrayList<>(List.of(dir,"bin/achates"));
        boolean milestone=false,waiting=false;
        for (String line : reads.split("\n")) {
            line=line.replaceFirst("#.*", "").strip();
            if (line.isEmpty()) continue;
            String[] fields=line.split("\\s+");
            switch(fields[0]) {
                case "path" -> selections.add(fields[1].replaceFirst("/+$", ""));
                case "fixture" -> {
                    selections.add(fields[1]); selections.add("versions.toml"); selections.add("gradle/libs.versions.toml");
                }
                case "output" -> {
                    String stem=fields[3].substring("tests/fixtures/".length()).replaceFirst("\\.[^.]*$", "");
                    String output="tests/fixtures/expected/" + fields[1] + "/" + fields[2] + "/" + stem;
                    selections.add(output); selections.add(output + ".*"); selections.add(fields[3]);
                    selections.add("versions.toml"); selections.add("gradle/libs.versions.toml");
                }
                case "status" -> { milestone=true; if(fields[1].equals("waiting")) waiting=true; }
                case "cli" -> { }
                default -> throw new IOException("unknown reads entry: " + line);
            }
        }
        StringBuilder bytes = new StringBuilder();
        SortedMap<String,String> selected=new TreeMap<>();
        for(String selection:selections) {
            boolean prefixOnly=selection.endsWith("*");
            if(!prefixOnly && tree.containsKey(selection)) selected.put(selection,tree.get(selection));
            String prefix=prefixOnly ? selection.substring(0,selection.length()-1) : selection + "/";
            for(var entry:tree.tailMap(prefix).entrySet()) {
                if(!entry.getKey().startsWith(prefix)) break;
                selected.put(entry.getKey(),entry.getValue());
            }
        }
        for(var entry:selected.entrySet()) bytes.append(entry.getKey()).append('\t').append(entry.getValue()).append('\n');
        if(milestone || waiting) {
            String status=text(tree,"STATUS.md");
            for(String ln:status.split("\n")) if(ln.startsWith("**Milestone:**")) {bytes.append(ln).append('\n'); break;}
            if(waiting) {
                String section="";
                List<String> wait=new ArrayList<>();
                Set<String> named=new TreeSet<>(),done=new TreeSet<>();
                Pattern task=Pattern.compile("M[0-9]+-[A-Za-z0-9-]+");
                for(String ln:status.split("\n")) {
                    if(ln.startsWith("## ")) section=ln;
                    if(section.equals("## Waiting fixtures") && !ln.startsWith("## ")) {
                        wait.add(ln); var match=task.matcher(ln); while(match.find()) named.add(match.group());
                    }
                    if(section.equals("## Done this milestone") && ln.startsWith("- ")) {
                        var match=task.matcher(ln); if(match.find()) done.add(match.group());
                    }
                }
                bytes.append(String.join("\n",wait)).append('\n');
                for(String id:named) bytes.append(id).append(done.contains(id) ? " done\n" : " waiting\n");
            }
        }
        return M5InstallHistory.sha(bytes.toString().getBytes(StandardCharsets.UTF_8));
    }
    public static void main(String[] args) throws Exception {
        Path history=Path.of(args[0]),store=Path.of(args[1]),traces=Path.of(args[2]),out=Path.of(args[3]);
        Files.createDirectories(out);
        try(var paths=Files.list(Path.of("frontend"))) {
            for(Path path:paths.toList()) if(Files.isRegularFile(path.resolve("build.gradle.kts"))) projects.add(path.getFileName() + "-0.1.0.jar");
        }
        projects.add("generator-0.1.0.jar");
        Map<String,Map<String,Set<String>>> loaded=new TreeMap<>();
        List<String> traceRows=new ArrayList<>(List.of("set\tjar\tclass_entry"));
        Map<String,Integer> exits=new TreeMap<>();
        for(String line:Files.readAllLines(traces.resolve("runs.tsv")).subList(1, Files.readAllLines(traces.resolve("runs.tsv")).size())) {
            String[] row=line.split("\t"); exits.put(row[0],Integer.parseInt(row[1]));
            Map<String,Set<String>> classes=new TreeMap<>();
            if(Files.isDirectory(traces.resolve(row[0]))) try(var logs=Files.list(traces.resolve(row[0]))) {
                for(Path log:logs.filter(p -> p.getFileName().toString().matches("classes-.*\\.log")).toList()) {
                    for(String ln:Files.readAllLines(log)) {
                        var match=load.matcher(ln); if(!match.matches()) continue;
                        String source=match.group(2),name=source.substring(source.lastIndexOf('/')+1);
                        if(!projects.contains(name) || !source.contains("/lib/")) continue;
                        String entry=match.group(1).replace('.','/') + ".class";
                        classes.computeIfAbsent(name,k -> new TreeSet<>()).add(entry);
                    }
                }
            }
            loaded.put(row[0],classes);
            for(var jar:classes.entrySet()) for(String entry:jar.getValue()) traceRows.add(String.join("\t",row[0],jar.getKey(),entry));
        }
        Files.write(out.resolve("traces.tsv"),traceRows);
        M5InstallHistory.cat=new ProcessBuilder("git","cat-file","--batch").start();
        M5InstallHistory.catOut=new BufferedInputStream(M5InstallHistory.cat.getInputStream());
        M5InstallHistory.catIn=M5InstallHistory.cat.getOutputStream();
        List<String> details=new ArrayList<>(List.of("merge\tset\ttrace_usable\tinstall_key_moves\twhole_entries_move\tcut_entries_move\tdeclared_inputs_move\tR4_moves"));
        List<String> summary=new ArrayList<>(List.of("merge\ttitle\teligible_cli_sets\tusable_traces\tR4_moves\tspared_candidates\tunknown"));
        for(String ln:Files.readAllLines(history.resolve("installs.tsv")).stream().skip(1).toList()) {
            String[] row=ln.split("\t"); var before=tree(history,row[1]); var after=tree(history,row[0]);
            Path b=store.resolve(row[2]),a=store.resolve(row[3]);
            int eligible=0,usable=0,moves=0,spared=0,unknown=0;
            for(var trace:loaded.entrySet()) {
                String set=trace.getKey(),path="tests/fixtures/review/" + set + "/reads";
                if(!text(before,path).matches("(?s).*?(?m)^cli\\s*(?:#.*)?$.*") || !text(after,path).matches("(?s).*?(?m)^cli\\s*(?:#.*)?$.*")) continue;
                eligible++;
                boolean restMove=!rest(before,set).equals(rest(after,set));
                boolean ok=exits.get(set)==0 && !trace.getValue().isEmpty() && Files.isDirectory(b) && Files.isDirectory(a);
                if(!ok) {
                    if(restMove) moves++; else unknown++;
                    details.add(String.join("\t",row[0],set,"false","true","?","?",""+restMove,restMove ? "true" : "?"));
                    continue;
                }
                usable++;
                boolean wholeMove=!install(b,trace.getValue(),true).equals(install(a,trace.getValue(),true));
                boolean cutMove=!install(b,trace.getValue(),false).equals(install(a,trace.getValue(),false));
                boolean r4Move=cutMove || restMove;
                if(r4Move) moves++; else spared++;
                details.add(String.join("\t",row[0],set,"true","true",""+wholeMove,""+cutMove,""+restMove,""+r4Move));
            }
            summary.add(String.join("\t",row[0],row[6],""+eligible,""+usable,""+moves,""+spared,""+unknown));
            System.out.println(row[0].substring(0,8) + " " + row[6] + " eligible=" + eligible + " moves=" + moves + " spared=" + spared + " unknown=" + unknown);
        }
        Files.write(out.resolve("keys.tsv"),details); Files.write(out.resolve("summary.tsv"),summary);
        M5InstallHistory.catIn.close(); M5InstallHistory.cat.waitFor();
    }
}
