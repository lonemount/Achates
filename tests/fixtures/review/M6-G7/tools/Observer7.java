import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;

/**
 * M6-G7 round 1: the free form (ψ1/ψ2) under the tracer, judged by MutationNativeTraceTest's rules and by item 11's "Not allowed"
 * (plan/C1-tasks.md, C1-S5-f1, item 11): the observer opens no descriptor and makes no call the tracer traces between its arming and its act.
 * Compiled with the probe's units from a class directory that holds one variant of NativeTraceProbe (the branch's or a plant).
 *
 *   Observer7 <scratch> <gone|file|pipe> <ok|red> <set|module> [<seconds>]
 *
 * set: the tracer and the target with -XX:TieredStopAtLevel=1 -XX:+UseSerialGC (review/C1-S5-f1's Psi5 launch); module: without them
 * (MutationNativeTraceTest's launch). The target is -Xint in both.
 *
 * The checks, each at every order (Ξ1: none needs the race to happen):
 *   - the module test's: exit 0; the record whole; 200 open lines, each its own; 200 marker rows, row i against open i (real path, result,
 *     type regular-file or unknown/unnamed); the taker's number not open 100's; one open of /proc/self/fd; no getdents64 row on its table;
 *   - the observer's (F1, recorded at the step before round 1): the observer is the thread that loads NativeTraceProbe$RaceGetdents (it
 *     alone touches the class, before its ready line). Its rows in the record are exactly that one class load: any other row of that
 *     thread is a call the tracer traced, made after the observer's warm-up, so in or between its windows.
 * ok: every check holds (exit 1 otherwise, naming the first that failed). red: some check fails (exit 1 if all hold); prints `red: ...`.
 * Prints `changed <n>` (the exceptional rows; counted, never a condition) and the observer's row count.
 */
public final class Observer7 {
    static String cp=Path.of(System.getProperty("java.class.path")).toAbsolutePath().toString();
    static List<String> java(boolean set,String main,String... args) {
        var words=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED",
                "-XX:-UsePerfData"));
        if(set) words.addAll(List.of("-XX:TieredStopAtLevel=1","-XX:+UseSerialGC"));
        words.addAll(List.of("--class-path",cp,main)); words.addAll(List.of(args)); return words;
    }
    record Result(int exit,String text,boolean ended) {}
    static Result run(Path dir,List<String> args,long seconds) throws Exception {
        var process=new ProcessBuilder(args).directory(dir.toFile()).redirectErrorStream(true).start();
        var bytes=new ByteArrayOutputStream();
        Thread output=Thread.startVirtualThread(() -> { try { process.getInputStream().transferTo(bytes); } catch(IOException e) { throw new UncheckedIOException(e); } });
        boolean ended=process.waitFor(seconds,TimeUnit.SECONDS);
        if(!ended) { process.descendants().forEach(ProcessHandle::destroyForcibly); process.destroyForcibly(); process.waitFor(); }
        output.join();
        return new Result(ended ? process.exitValue() : -1,bytes.toString(StandardCharsets.UTF_8),ended);
    }
    static void need(boolean ok,String what) throws IOException { if(!ok) throw new IOException("check failed: "+what); }

    public static void main(String[] args) throws Exception {
        Path scratch=Path.of(args[0]).toAbsolutePath(); String mode=args[1], expect=args[2]; boolean set=args[3].equals("set");
        long seconds=args.length>4 ? Long.parseLong(args[4]) : 60;
        Files.createDirectories(scratch);
        String outcome, text;
        try { text=free(scratch,mode,set,seconds); outcome="ok"; } catch(IOException e) { outcome="red"; text=e.getMessage(); }
        if(expect.equals("ok") && !outcome.equals("ok")) { System.out.println("FAIL free "+mode+": "+text); System.exit(1); }
        if(expect.equals("red")) {
            if(outcome.equals("ok")) { System.out.println("FAIL free "+mode+": the plant passes every check"); System.exit(1); }
            text.lines().forEach(line -> System.out.println("red: "+line));
        }
        System.out.println("ok   free "+mode+" ("+args[3]+" launch)"+(expect.equals("red") ? " is red" : ""));
    }

    static String free(Path scratch,String mode,boolean set,long seconds) throws Exception {
        Path root=Files.createDirectories(scratch.resolve("psi-"+mode)), record=scratch.resolve("psi-"+mode+".trace");
        Files.deleteIfExists(record); Files.deleteIfExists(root.resolve("marker")); Files.deleteIfExists(root.resolve("other"));
        var command=java(set,"NativeTrace","--record",record.toString(),"--");
        var target=java(set,"NativeTraceProbe","psi-race",root.toString(),mode); target.add(1,"-Xint"); command.addAll(target);
        Result result=run(scratch,command,seconds);
        if(!result.ended()) throw new IOException("no completion within "+seconds+" s\n"+result.text());
        if(result.exit()!=0) throw new IOException("exit "+result.exit()+"\n"+result.text());
        TraceRecord.verifyNested(record);
        need(Files.readAllLines(record).getLast().startsWith("end\t"),"record ends with end");
        var rows=new ArrayList<TraceRecord.Open>(); TraceRecord.scan(record,rows::add);

        // item 11's Not allowed, read in the record: the observer thread's rows
        Path loader=Path.of(cp.split(":")[0]).resolve("NativeTraceProbe$RaceGetdents.class");
        var loads=rows.stream().filter(r -> r.call().equals("openat") && r.path().equals(loader)).toList();
        need(loads.size()==1,"one load of "+loader.getFileName()+" (the observer's warm-up), saw "+loads.size());
        long observer=loads.getFirst().pid();
        var observerRows=rows.stream().filter(r -> r.pid()==observer).toList();
        if(observerRows.size()!=1) {
            var calls=new TreeMap<String,Integer>();
            for(var r:observerRows) if(r!=loads.getFirst()) calls.merge(r.call()+" "+r.real(),1,Integer::sum);
            throw new IOException("check failed: the observer (thread "+observer+") made "+(observerRows.size()-1)+" traced call(s) after its warm-up: "+calls);
        }
        // the module test's checks
        String prefix="psi-race "+mode+" open ";
        var opens=result.text().lines().filter(line -> line.startsWith(prefix)).toList();
        need(opens.size()==200,"200 open lines, saw "+opens.size());
        var tables=rows.stream().filter(r -> r.call().equals("open") && r.path().equals(Path.of("/proc/self/fd"))).toList();
        need(tables.size()==1,"one open of /proc/self/fd, saw "+tables.size());
        Path table=tables.getFirst().real();
        long reads=rows.stream().filter(r -> r.call().equals("getdents64") && r.real().equals(table)).count();
        need(reads==0,"no traced getdents64 of the table, saw "+reads);
        String exceptional=mode.equals("gone") ? "unknown" : "unnamed"; int count=0,changed=0;
        Path marker=root.resolve("marker");
        for(TraceRecord.Open row:rows) if(row.call().equals("open") && row.path().equals(marker)) {
            need(count<200,"more than 200 marker rows");
            String[] own=opens.get(count).substring(prefix.length()).split(" ");
            need(Integer.parseInt(own[0])==count && own[1].equals("descriptor"),"open line "+count+" is its own: "+opens.get(count));
            need(row.real().equals(marker),"row "+count+" real path");
            need(row.result()==Long.parseLong(own[2]),"row "+count+" result "+row.result()+" against its open's "+own[2]);
            need(Set.of("regular-file",exceptional).contains(row.type()),"row "+count+" type "+row.type());
            count++; if(row.type().equals(exceptional)) changed++;
        }
        need(count==200,"200 marker rows, saw "+count);
        String summary=result.text().lines().filter(line -> line.startsWith("psi-race "+mode+" opens 200 taker ")).findFirst().orElse(null);
        need(summary!=null,"summary line 'psi-race <mode> opens 200 taker <t>'");
        long taker=Long.parseLong(summary.substring(summary.lastIndexOf(' ')+1));
        long open100=Long.parseLong(opens.get(100).substring(prefix.length()).split(" ")[2]);
        need(taker!=open100,"the taker's number differs from open 100's");

        System.out.println("changed "+changed+" taker "+taker+" open100 "+open100+" observer-rows 1");
        return result.text();
    }
}
