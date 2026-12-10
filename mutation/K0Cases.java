import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 15's real-tree cases, outside Gradle (third note, item 6). */
public final class K0Cases {
    final K0 k;
    final Path owner,tree;
    final String gate,guard="if [ \"${BASH_SOURCE[0]}\" != \"$0\" ]; then return 0; fi";
    K0Cases(K0 k) throws Exception {
        this.k=k; owner=Files.createDirectory(k.scratch.resolve("K0-cases")); tree=owner.resolve("copy");
        k.archive(k.head,tree,owner); k.repository(tree,owner);
        K0.install(k.b,tree.resolve("frontend/cli/build/install/achates"));
        k.stub(tree.resolve("bin/achates"));
        try(var files=Files.list(tree.resolve("frontend/cli/build/install/achates/bin"))) { for(Path file:files.toList()) k.stub(file); }
        gate=Files.readString(tree.resolve("scripts/gate.sh"));
        if(gate.indexOf(guard)<0 || gate.indexOf(guard)!=gate.lastIndexOf(guard)) throw new IOException("case cannot locate the gate's sourced return exactly once");
    }
    void plant(String definitions) throws IOException {
        Files.writeString(tree.resolve("scripts/gate.sh"),gate.replace(guard,definitions+"\n"+guard));
    }
    void ok(String text,boolean condition) throws IOException {
        if(!condition) throw new IOException("K0 case failed: "+text);
        System.out.println("K0 case PASS\t"+text);
    }
    record Run(Path run,Path store,Path output,Path refused,int exit) {}
    Run run(String name,Path store,List<String> command) throws Exception {
        Path run=Files.createDirectory(owner.resolve(name)); Files.createDirectories(store);
        var env=k.env(run,store); env.put("ACHATES_GRADLE_SHARED","1");
        env.put("K0CONTROL",run.resolve("control").toString()); env.put("K0LOG",run.resolve("stub.log").toString()); env.put("K0REFUSED",run.resolve("stub.refused").toString()); env.put("K0_AFFECTED","none");
        Files.createFile(run.resolve("stub.log")); Files.createFile(run.resolve("stub.refused"));
        Path record=k.traces.resolve("case-"+name+".tsv"),out=run.resolve("listing.log");
        var words=k.javaCommand("NativeTrace","--record",record.toString(),"--");
        words.addAll(NativeDomain.command(k.classes,owner,k.denied,List.of(k.denied),false,command));
        int exit=k.run(tree,words,env,out,run.resolve("listing.err"));
        try {
            k.judgeTrace(record,owner,tree,tree.resolve("frontend/cli/build/install/achates"),"own-code,directories,jdk,system,toolchain,copy-source-text,copy-scripts,copy-git,copy-other,store,scratch,class-files");
            Files.delete(record);
        } catch(Throwable failure) {
            if(Files.exists(record)) k.run(owner,List.of("/usr/bin/xz","-T1",record.toString()),env,run.resolve("compress.out"),run.resolve("compress.err"));
            throw failure;
        }
        return new Run(run,store,out,run.resolve("stub.refused"),exit);
    }
    Run listing(String name,Path store) throws Exception {
        return run(name,store,List.of("/usr/bin/bash",k.own.resolve("gate-listing.sh").toString(),"t0","1700000000"));
    }
    GateListing.Listing read(Run run) throws Exception {
        k.require(run.exit,"K0 case listing");
        K0.noRefusal(run.refused);
        var masks=new LinkedHashMap<String,String>(); masks.put(tree.toString(),"<copy>"); masks.put(run.store.toString(),"<store>"); masks.put(run.run.resolve("control").toString(),"<control>");
        try(var files=Files.list(run.run.resolve("tmp"))) { for(Path p:files.toList()) masks.put(p.toString(),"<tmp>/"+p.getFileName().toString().replaceFirst("\\.[^.]+$",".<temporary>")); }
        var listing=GateListing.read(run.output,masks);
        String text=GateListing.render(listing),name="case-"+run.run.getFileName()+".listing";
        Files.writeString(k.records.resolve(name),text);
        Files.writeString(k.records.resolve("SHA256SUMS"),K0.sha(text)+"  "+name+"\n",StandardOpenOption.CREATE,StandardOpenOption.APPEND);
        return listing;
    }
    void run() throws Exception {
        try {
            for(String function:List.of("deep_modules","deep_all_modules")) {
                plant(function+"() { /usr/bin/timeout 1 /usr/bin/false; }\n");
                Run stopped=listing("no-runner-"+function,owner.resolve("store-"+function));
                ok("P27 missing runner "+function,stopped.exit==2 && Files.readString(stopped.run.resolve("listing.err")).contains("process runners differ"));
            }
        } finally { Files.writeString(tree.resolve("scripts/gate.sh"),gate); }
        p37();
    }
    void p37() throws Exception {
        Path shared=owner.resolve("same-store");
        Run first=listing("same-first",shared),second=listing("same-second",shared),a=listing("separate-a",owner.resolve("store-a")),b=listing("separate-b",owner.resolve("store-b"));
        var f=read(first); var s=read(second); var left=read(a); var right=read(b);
        var before=GateListing.multiset(f.lines()); var after=GateListing.multiset(s.lines());
        var names=new HashSet<String>(); for(var line:f.lines()) names.add(line.name());
        ok("P37 same store's memo pattern",StoreWalk.gateMemo(shared,names).isEmpty());
        var held=new TreeSet<String>();
        for(var entry:StoreWalk.walk(shared,false)) if(entry.kind().equals("file") && entry.path().matches("gate/[0-9a-f]{2}/[0-9a-f]{64}")) held.add(Files.readString(shared.resolve(entry.path())).stripTrailing());
        var expected=GateListing.multiset(f.lines().stream().filter(line -> !held.contains(line.name())).toList());
        ok("P37 repeated listing omits exactly its own memo hits",!held.isEmpty() && after.equals(expected) && before.size()>after.size());
        System.out.println("K0 P37 counts\t"+f.lines().size()+"\t"+s.lines().size()+"\t"+left.lines().size()+"\t"+right.lines().size()+"\thits="+held);
        GateListing.same(left,right); ok("P37 separate stores equal by name",true);
        for(Run run:List.of(first,second,a,b)) {
            ok("P37 store pattern "+run.run.getFileName(),StoreWalk.gateMemo(run.store,names).isEmpty());
        }
        Run swallowed=run("swallowed",owner.resolve("swallowed-store"),List.of("/usr/bin/bash","-c","bin/achates fixtures list --json > /dev/null 2>&1 || true"));
        ok("P37 route swallowed refusal",swallowed.exit==0 && Files.size(swallowed.refused)>0);
        boolean stopped=false; try { K0.noRefusal(swallowed.refused); } catch(IOException refusal) { stopped=true; }
        ok("P37 swallowed refusal stops the judge",stopped);
        Path planted=Files.createDirectories(tree.resolve("outside/gate/ab")).resolve("ab"+"0".repeat(62));
        Files.writeString(planted,"planted real row\n");
        ok("P37 planted real row found",StoreWalk.layout(owner,List.of(shared,a.store,b.store,swallowed.store,owner.resolve("store-deep_modules"),owner.resolve("store-deep_all_modules"))).stream().anyMatch(p -> p.contains("outside/gate/ab/")));
        Files.delete(planted);
        System.out.println("K0 first-step cases: all pass");
    }
    public static void main(String[] args) {
        try {
            boolean p37=args.length>0 && args[0].equals("--p37");
            var cases=new K0Cases(new K0(p37 ? Arrays.copyOfRange(args,1,args.length) : args));
            if(p37) cases.p37(); else cases.run();
        }
        catch(Throwable e) { System.err.println("STOP: K0 cases: "+e); System.exit(2); }
    }
}
