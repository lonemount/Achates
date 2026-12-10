import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/** Observe per-JVM logs during the one foreground gate, without changing its scripts or review sets. */
class M5TraceGate {
    static final Pattern owner = Pattern.compile("(?:^|/)tests/fixtures/review/([^/]+)/run\\.sh$");
    static final Pattern row = Pattern.compile("review fixtures: (\\S+)\\s+(ok(?: \\(memoized\\))?|FAILED \\([^)]*\\)|OVER (?:CAP|LIMIT|BUDGET))\\s+([0-9.]+)\\s+\\S+\\s+([0-9.]+|-).*");
    static String set(long pid, long gate) {
        String set="";
        var process=ProcessHandle.of(pid);
        while(process.isPresent() && process.get().pid()!=gate) {
            for(String arg:process.get().info().arguments().orElse(new String[0])) {
                var match=owner.matcher(arg); if(match.find()) set=match.group(1);
            }
            process=process.get().parent();
        }
        return set;
    }
    public static void main(String[] args) throws Exception {
        Path out=Path.of(args[0]).toAbsolutePath(),all=out.resolve("all"); Files.createDirectories(all);
        Path log=out.resolve("gate.log");
        Map<String,String> owners=new TreeMap<>();
        long cpuStart=ProcessHandle.current().info().totalCpuDuration().orElseThrow().toNanos();
        try(var watch=FileSystems.getDefault().newWatchService()) {
            all.register(watch,StandardWatchEventKinds.ENTRY_CREATE);
            ProcessBuilder builder=new ProcessBuilder("nice","-n","1","make","gate").redirectErrorStream(true);
            String options=builder.environment().getOrDefault("JAVA_OPTS","");
            builder.environment().put("JAVA_OPTS",options + " -Xlog:class+load=info:file=" + all.resolve("classes-%p.log"));
            Process gate=builder.start();
            Thread pump=Thread.ofPlatform().start(() -> {
                try(var reader=new BufferedReader(new InputStreamReader(gate.getInputStream(),StandardCharsets.UTF_8));
                        var writer=Files.newBufferedWriter(log,StandardCharsets.UTF_8)) {
                    String line;
                    while((line=reader.readLine())!=null) {System.out.println(line); writer.write(line); writer.newLine(); writer.flush();}
                } catch(IOException e) {throw new UncheckedIOException(e);}
            });
            do {
                var key=watch.poll(200,TimeUnit.MILLISECONDS);
                if(key==null) continue;
                for(var event:key.pollEvents()) {
                    if(event.kind()==StandardWatchEventKinds.OVERFLOW) continue;
                    String file=event.context().toString();
                    if(!file.matches("classes-[0-9]+\\.log")) continue;
                    long pid=Long.parseLong(file.substring(8,file.length()-4));
                    owners.put(file,set(pid,gate.pid()));
                }
                key.reset();
            } while(gate.isAlive());
            int exit=gate.waitFor(); pump.join();
            List<String> mapping=new ArrayList<>(List.of("file\tset"));
            for(var entry:owners.entrySet()) {
                mapping.add(entry.getKey()+"\t"+entry.getValue());
                if(entry.getValue().isEmpty()) continue;
                Path dir=out.resolve(entry.getValue()); Files.createDirectories(dir);
                Files.copy(all.resolve(entry.getKey()),dir.resolve(entry.getKey()),StandardCopyOption.REPLACE_EXISTING);
            }
            Files.write(out.resolve("owners.tsv"),mapping);
            Map<String,String[]> results=new TreeMap<>();
            for(String line:Files.readAllLines(log)) {
                var match=row.matcher(line); if(!match.matches()) continue;
                results.put(match.group(1),new String[]{match.group(2).equals("ok") ? "0" : "1", match.group(3),match.group(4)});
            }
            List<String> runs=new ArrayList<>(List.of("set\texit\twall\tuser\tsystem"));
            try(var dirs=Files.list(Path.of("tests/fixtures/review"))) {
                for(Path dir:dirs.sorted().toList()) {
                    Path reads=dir.resolve("reads"); if(!Files.isRegularFile(reads)) continue;
                    if(Files.readAllLines(reads).stream().map(s -> s.replaceFirst("#.*", "").strip()).noneMatch(s -> s.equals("cli"))) continue;
                    String name=dir.getFileName().toString(); Files.createDirectories(out.resolve(name));
                    String[] result=results.getOrDefault(name,new String[]{"125","-","-"});
                    runs.add(String.join("\t",name,result[0],result[1],result[2],"0"));
                }
            }
            Files.write(out.resolve("runs.tsv"),runs);
            long cpu=ProcessHandle.current().info().totalCpuDuration().orElseThrow().toNanos()-cpuStart;
            Files.writeString(out.resolve("observer.txt"),"observer CPU seconds: "+cpu/1e9+"\ngate exit: "+exit+"\n");
            System.exit(exit);
        }
    }
}
