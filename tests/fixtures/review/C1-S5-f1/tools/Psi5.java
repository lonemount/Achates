import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;

/**
 * C1-S5-f1 item 11 (the descriptor race): runs one form of the probe under the tracer, as MutationNativeTraceTest does, and judges
 * the record by the test's own rules (row i against open i; one held row; whole record). Compiled with the probe's units from a
 * class directory that holds one variant of NativeTraceProbe (the branch's, main's methods spliced in, or a plant).
 *
 *   Psi5 <scratch> free <gone|file|pipe> <ok|red> [<seconds>]      ψ1/ψ2: NativeTrace --record ... -- java -Xint NativeTraceProbe psi-race
 *   Psi5 <scratch> held <gone|gone-nested|file|pipe> <ok|red> [<seconds>]   ψ1h/ψ2h: NativeTraceProbe held-trace ... psi-held-open
 *
 * ok: the run must exit 0 and every check of the test must hold (exit 1 otherwise, naming the first check that failed).
 * red: the run must not satisfy them (exit 0 and every check holding is the failure); its output is printed with a `red:` prefix.
 * Prints `changed <n>` for the free form (the exceptional rows, counted and not asserted, as Ξ1 left it) and `taker <t> open100 <d>`.
 */
public final class Psi5 {
    static String cp=Path.of(System.getProperty("java.class.path")).toAbsolutePath().toString();
    static List<String> java(String main,String... args) {
        var words=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED",
                "-XX:-UsePerfData","-XX:TieredStopAtLevel=1","-XX:+UseSerialGC","--class-path",cp,main)); words.addAll(List.of(args)); return words;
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
    static List<TraceRecord.Open> rows(Path record) throws IOException {
        var rows=new ArrayList<TraceRecord.Open>();
        TraceRecord.scan(record,rows::add);
        return rows;
    }
    static void need(boolean ok,String what) throws IOException { if(!ok) throw new IOException("check failed: "+what); }

    public static void main(String[] args) throws Exception {
        Path scratch=Path.of(args[0]).toAbsolutePath(); String form=args[1], mode=args[2], expect=args[3];
        long seconds=args.length>4 ? Long.parseLong(args[4]) : 60;
        Files.createDirectories(scratch);
        String outcome; String text;
        try {
            text=form.equals("free") ? free(scratch,mode,seconds) : form.equals("free-old") ? freeOld(scratch,mode,seconds) : held(scratch,mode,seconds);
            outcome="ok";
        } catch(IOException e) { outcome="red"; text=e.getMessage(); }
        if(expect.equals("ok") && !outcome.equals("ok")) { System.out.println("FAIL "+form+" "+mode+": "+text); System.exit(1); }
        if(expect.equals("red")) {
            if(outcome.equals("ok")) { System.out.println("FAIL "+form+" "+mode+": the plant passes every check"); System.exit(1); }
            text.lines().forEach(line -> System.out.println("red: "+line));
        }
        System.out.println("ok   "+form+" "+mode+(expect.equals("red") ? " is red" : ""));
    }

    /** The free form: the test's checks, verbatim in meaning. */
    static String free(Path scratch,String mode,long seconds) throws Exception {
        Path root=Files.createDirectories(scratch.resolve("psi-"+mode)), record=scratch.resolve("psi-"+mode+".trace");
        Files.deleteIfExists(record); Files.deleteIfExists(root.resolve("marker")); Files.deleteIfExists(root.resolve("other"));
        var command=java("NativeTrace","--record",record.toString(),"--");
        var target=java("NativeTraceProbe","psi-race",root.toString(),mode); target.add(1,"-Xint"); command.addAll(target);
        Result result=run(scratch,command,seconds);
        if(!result.ended()) throw new IOException("no completion within "+seconds+" s\n"+result.text());
        if(result.exit()!=0) throw new IOException("exit "+result.exit()+"\n"+result.text());
        TraceRecord.verifyNested(record);
        need(Files.readAllLines(record).getLast().startsWith("end\t"),"record ends with end");
        String prefix="psi-race "+mode+" open ";
        var opens=result.text().lines().filter(line -> line.startsWith(prefix)).toList();
        need(opens.size()==200,"200 open lines, saw "+opens.size());
        String exceptional=mode.equals("gone") ? "unknown" : "unnamed"; int count=0,changed=0;
        Path marker=root.resolve("marker");
        for(TraceRecord.Open row:rows(record)) if(row.call().equals("open") && row.path().equals(marker)) {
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
        System.out.println("changed "+changed+" taker "+taker+" open100 "+open100+" open0 "+opens.get(0).substring(prefix.length()).split(" ")[2]);
        return result.text();
    }

    /** main's free form under main's test (one predicted number for every row), for the hit-rate comparison. */
    static String freeOld(Path scratch,String mode,long seconds) throws Exception {
        Path root=Files.createDirectories(scratch.resolve("psi-old-"+mode)), record=scratch.resolve("psi-old-"+mode+".trace");
        Files.deleteIfExists(record); Files.deleteIfExists(root.resolve("marker")); Files.deleteIfExists(root.resolve("other"));
        var command=java("NativeTrace","--record",record.toString(),"--");
        var target=java("NativeTraceProbe","psi-race",root.toString(),mode); target.add(1,"-Xint"); command.addAll(target);
        Result result=run(scratch,command,seconds);
        if(!result.ended()) throw new IOException("no completion within "+seconds+" s\n"+result.text());
        if(result.exit()!=0) throw new IOException("exit "+result.exit()+"\n"+result.text());
        TraceRecord.verifyNested(record);
        String prefix="psi-race "+mode+" descriptor ";
        String printed=result.text().lines().filter(line -> line.startsWith(prefix)).findFirst().orElse(null);
        need(printed!=null,"main's summary line");
        long descriptor=Long.parseLong(printed.substring(prefix.length()).split(" ")[0]);
        String exceptional=mode.equals("gone") ? "unknown" : "unnamed"; int count=0,changed=0; Path marker=root.resolve("marker");
        for(TraceRecord.Open row:rows(record)) if(row.call().equals("open") && row.path().equals(marker)) {
            need(row.real().equals(marker) && row.result()==descriptor && Set.of("regular-file",exceptional).contains(row.type()),"row "+count+" "+row);
            count++; if(row.type().equals(exceptional)) changed++;
        }
        need(count==200,"200 marker rows, saw "+count);
        System.out.println("changed "+changed+" descriptor "+descriptor);
        return result.text();
    }

    /** The held form: the test's checks. */
    static String held(Path scratch,String form,long seconds) throws Exception {
        String mode=form.equals("gone-nested") ? "gone" : form;
        Path root=Files.createDirectories(scratch.resolve("psi-held-"+form)), marker=root.resolve("fifo"), record=scratch.resolve("psi-held-"+form+".trace");
        Files.deleteIfExists(record); Files.deleteIfExists(Path.of(record+".owner")); Files.deleteIfExists(marker); Files.deleteIfExists(root.resolve("other"));
        Result made=run(scratch,List.of("/usr/bin/mkfifo",marker.toString()),10);
        if(made.exit()!=0) throw new IllegalStateException("mkfifo: "+made.text());
        var command=java("NativeTraceProbe","held-trace",record.toString(),"psi-"+form);
        var target=java("NativeTraceProbe","psi-held-open",marker.toString(),mode); target.add(1,"-Xint"); command.addAll(target);
        Result result=run(scratch,command,seconds);
        if(!result.ended()) throw new IOException("no completion within "+seconds+" s\n"+result.text());
        if(result.exit()!=0) throw new IOException("exit "+result.exit()+"\n"+result.text());
        TraceRecord.verifyNested(record);
        need(Files.readAllLines(record).getLast().startsWith("end\t"),"record ends with end");
        String printed=result.text().lines().filter(line -> line.startsWith("psi-held-open "+mode+" descriptor ")).findFirst().orElse(null);
        need(printed!=null,"printed 'psi-held-open <mode> descriptor <d> taker <t>'");
        long descriptor=Long.parseLong(printed.split(" ")[3]);
        need(Long.parseLong(printed.split(" ")[5])!=descriptor,"the taker's number differs from the FIFO's");
        var selected=rows(record).stream().filter(row -> row.path().equals(marker)).toList();
        need(selected.size()==1,"exactly one row of the FIFO, saw "+selected.size());
        TraceRecord.Open row=selected.getFirst();
        need(row.call().equals("openat") && row.flags()==65L,"the row's call and flags: "+row.call()+" "+row.flags());
        need(row.result()==descriptor,"the row's result "+row.result()+" against the open's "+descriptor);
        need(row.path().equals(marker) && row.real().equals(marker),"the row's path and real path");
        need(row.type().equals(mode.equals("gone") ? "unknown" : "unnamed"),"the row's type "+row.type());
        need(Files.readAllLines(record).getLast().endsWith("\t0"),"exit 0 in the record");
        if(form.equals("gone-nested")) {
            Path owner=Path.of(record+".owner");
            TraceRecord.verifyDelegations(owner);
            need(Files.readAllLines(owner).getLast().endsWith("\t0"),"owner record exit 0");
            need(rows(owner).contains(row),"the owner's record holds the row");
        }
        System.out.println("held "+form+" descriptor "+descriptor+" taker "+printed.split(" ")[5]);
        return result.text();
    }
}
