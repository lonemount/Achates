import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.nio.file.attribute.*;
import java.security.*;
import java.util.*;

/** Item 15's integration. Every listing owns its copy, environment, store, walk and retained record. */
public final class K0 {
    final Path checkout, scratch, classes, a, b, toolchain, denied, own, records, traces;
    final String base, head;
    final Map<String,String> locale=new LinkedHashMap<>();
    final String java=Path.of(System.getProperty("java.home"),"bin/java").toString();
    K0(String[] args) throws Exception {
        if(args.length!=9) throw new IOException("K0 takes checkout base head A B scratch classes pinned-toolchain session-store");
        checkout=Path.of(args[0]).toRealPath(); base=args[1]; head=args[2];
        a=Path.of(args[3]).toRealPath(); b=Path.of(args[4]).toRealPath(); scratch=Path.of(args[5]).toRealPath();
        classes=Path.of(args[6]).toRealPath(); toolchain=Path.of(args[7]).toRealPath(); denied=NativeDomain.real(Path.of(args[8]));
        if(!scratch.startsWith(Path.of("/var/tmp")) || scratch.equals(Path.of("/var/tmp")) || scratch.startsWith(checkout)
                || scratch.startsWith(denied) || denied.startsWith(scratch)) throw new IOException("K0 scratch overlaps checkout/session store or is not beneath /var/tmp");
        own=Files.createDirectory(scratch.resolve("own")); records=Files.createDirectory(scratch.resolve("record")); traces=Files.createDirectory(scratch.resolve("traces"));
        Files.copy(checkout.resolve("mutation/gate-listing.sh"),own.resolve("gate-listing.sh"));
        System.getenv().forEach((k,v) -> { if(k.equals("LANG") || k.startsWith("LC_")) locale.put(k,v); });
    }
    static String sha(String text) throws Exception { return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(text.getBytes(StandardCharsets.UTF_8))); }
    Map<String,String> env(Path owner,Path store) throws IOException {
        var values=new LinkedHashMap<String,String>(); values.putAll(locale);
        values.put("PATH",toolchain.resolve("bin")+":"+System.getProperty("java.home")+"/bin:/usr/local/bin:/usr/bin:/bin");
        values.put("JAVA_HOME",System.getProperty("java.home")); values.put("ACHATES_NO_REBUILD","1"); values.put("ACHATES_CACHE",store.toString());
        for(String name:List.of("home","tmp","elan","cache","config")) Files.createDirectories(owner.resolve(name));
        values.put("HOME",owner.resolve("home").toString()); values.put("TMPDIR",owner.resolve("tmp").toString());
        values.put("ELAN_HOME",owner.resolve("elan").toString()); values.put("XDG_CACHE_HOME",owner.resolve("cache").toString()); values.put("XDG_CONFIG_HOME",owner.resolve("config").toString());
        return values;
    }
    int run(Path cwd,List<String> command,Map<String,String> env,Path stdout,Path stderr) throws Exception {
        long cpu=cpuMicros(),start=System.nanoTime();
        var process=new ProcessBuilder(command).directory(cwd.toFile()); process.environment().clear(); process.environment().putAll(env);
        process.redirectInput(new File("/dev/null")); process.redirectOutput(stdout.toFile()); process.redirectError(stderr.toFile());
        int exit=process.start().waitFor();
        Files.writeString(records.resolve("commands.tsv"),cwd+"\t"+GateListing.encode(command)+"\t"+exit+"\t"+String.format(Locale.ROOT,"%.3f\t%.6f",(System.nanoTime()-start)/1e9,(cpuMicros()-cpu)/1e6)+"\n",StandardOpenOption.CREATE,StandardOpenOption.APPEND);
        return exit;
    }
    static long cpuMicros() throws IOException {
        for(String line:Files.readAllLines(Path.of("/sys/fs/cgroup/cpu.stat"))) if(line.startsWith("usage_usec ")) return Long.parseLong(line.substring(11));
        throw new IOException("container CPU usage is unavailable");
    }
    void require(int exit,String name) throws IOException { if(exit!=0) throw new IOException(name+": exit "+exit); }
    static void noRefusal(Path refused) throws IOException {
        if(Files.size(refused)!=0) throw new IOException("launcher refused an unlisted direct call: "+refused);
    }
    List<String> git(Path tree,String... args) {
        var words=new ArrayList<>(List.of("/usr/bin/git","-C",tree.toString(),"-c","gc.auto=0","-c","maintenance.auto=false")); words.addAll(List.of(args)); return words;
    }
    Map<String,String> gitEnv(Path owner) throws IOException {
        var environment=env(owner,owner.resolve("unused-store")); environment.put("GIT_CONFIG_NOSYSTEM","1"); environment.put("GIT_CONFIG_GLOBAL","/dev/null"); return environment;
    }
    void archive(String revision,Path target,Path owner) throws Exception {
        Files.createDirectory(target); var environment=gitEnv(owner); Path tar=owner.resolve("tree.tar");
        require(run(checkout,git(checkout,"archive",revision),environment,tar,owner.resolve("archive.err")),"git archive "+revision);
        require(run(owner,List.of("/usr/bin/tar","-xf",tar.toString(),"-C",target.toString()),environment,owner.resolve("tar.out"),owner.resolve("tar.err")),"extract archive");
        Files.delete(tar);
    }
    static void copy(Path source,Path target) throws IOException {
        Files.walkFileTree(source,new SimpleFileVisitor<>() {
            public FileVisitResult preVisitDirectory(Path dir,BasicFileAttributes attrs) throws IOException { Files.createDirectories(target.resolve(source.relativize(dir))); return FileVisitResult.CONTINUE; }
            public FileVisitResult visitFile(Path file,BasicFileAttributes attrs) throws IOException {
                if(!attrs.isRegularFile() || attrs.isSymbolicLink()) throw new IOException("copy input not a regular file: "+file);
                Files.copy(file,target.resolve(source.relativize(file)),StandardCopyOption.COPY_ATTRIBUTES); return FileVisitResult.CONTINUE;
            }
            public FileVisitResult postVisitDirectory(Path dir,IOException failure) throws IOException {
                if(failure!=null) throw failure;
                Files.setPosixFilePermissions(target.resolve(source.relativize(dir)),Files.getPosixFilePermissions(dir));
                return FileVisitResult.CONTINUE;
            }
        });
    }
    /** Prepare the whole install before any launcher is used, including an archive's absent parents. */
    static void install(Path source,Path target) throws IOException {
        if(!source.isAbsolute() || !target.isAbsolute() || Files.exists(target,LinkOption.NOFOLLOW_LINKS))
            throw new IOException("install copy needs absolute paths and an absent destination: "+target);
        Files.createDirectories(target.getParent());
        copy(source,target);
        List<Path> inputs,outputs;
        try(var paths=Files.walk(source)) { inputs=paths.map(source::relativize).sorted().toList(); }
        try(var paths=Files.walk(target)) { outputs=paths.map(target::relativize).sorted().toList(); }
        if(!inputs.equals(outputs)) throw new IOException("install copy entry names differ: "+target);
        for(Path relative:inputs) {
            Path from=source.resolve(relative),to=target.resolve(relative);
            if(Files.isDirectory(from,LinkOption.NOFOLLOW_LINKS)!=Files.isDirectory(to,LinkOption.NOFOLLOW_LINKS)
                    || !Files.getPosixFilePermissions(from).equals(Files.getPosixFilePermissions(to))
                    || Files.isRegularFile(from,LinkOption.NOFOLLOW_LINKS) && Files.mismatch(from,to)!=-1)
                throw new IOException("install copy differs: "+relative);
        }
        if(!Files.isExecutable(target.resolve("bin/achates"))) throw new IOException("copied launcher is not executable");
    }
    void repository(Path tree,Path owner) throws Exception {
        var environment=gitEnv(owner); int index=0;
        for(List<String> args:List.of(List.of("init","-q","--template="),List.of("add","-f","--all"),List.of("-c","user.name=K0","-c","user.email=k0@invalid","-c","commit.gpgsign=false","commit","-qm","K0 private tree"))) {
            String label="git-"+index++;
            require(run(tree,git(tree,args.toArray(String[]::new)),environment,owner.resolve(label+".out"),owner.resolve(label+".err")),label);
        }
    }
    static final String STUB="""
        #!/usr/bin/bash
        printf '%s\\0' "$0" "$@" >> "$K0LOG"
        printf '\\n' >> "$K0LOG"
        if [ "$#" -eq 5 ] && [ "$1" = affected ] && [ "$2" = --since ] && [ "$3" = probe-revision ] && [ "$4" = --list ]; then
            case "$5:$K0_AFFECTED" in
                files:fallback) exit 2 ;;
                files:units|files:no-units) printf 'lean/AchatesExec.lean\\n'; exit 0 ;;
                units:units) printf 'gen/K0\\n'; exit 0 ;;
                units:no-units) exit 0 ;;
            esac
        fi
        printf 'refused\\n' >> "$K0REFUSED"
        exit 2
        """;
    void stub(Path file) throws IOException { Files.writeString(file,STUB); Files.setPosixFilePermissions(file,PosixFilePermissions.fromString("rwxr-xr-x")); }
    List<String> javaCommand(String main,String... args) {
        var command=new ArrayList<>(List.of(java,"--enable-preview","--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path",classes.toString(),main)); command.addAll(List.of(args)); return command;
    }
    void judgeTrace(Path record,Path owner,Path tree,Path install,String allowed) throws Exception {
        var config=new TraceKinds.Config(checkout,scratch,traces,denied,Path.of(System.getProperty("java.home")),toolchain,List.of(a),List.of(b),List.of(classes,own),Set.of(),List.of(tree),List.of(),Set.of(allowed.split(",")),"absent");
        try(var out=new PrintWriter(Files.newBufferedWriter(records.resolve(record.getFileName()+".judgment")))) {
            var result=TraceKinds.judge(record,config,row -> out.println("RED\t"+row));
            result.opened().forEach((kind,paths) -> out.println("kind\t"+kind+"\t"+paths.size()));
            result.refused().forEach((kind,paths) -> out.println("refused\t"+kind+"\t"+paths.size()));
            out.println("handles "+result.handles()); out.println("unknown "+result.unknown()); out.println("red\t"+result.red());
            out.println("lines\t"+result.trace().lines()); out.println(result.trace().end()); out.println("sha256\t"+result.trace().digest());
            if(out.checkError()) throw new IOException("K0 trace judgement write failed");
            if(result.red()!=0) throw new IOException("K0 trace differs from its table: "+result.red()+" rows; see retained judgment");
        }
    }
    GateListing.Listing listing(String label,String revision,Path install,String route,String affected,String date) throws Exception {
        Path owner=Files.createDirectory(scratch.resolve(label)),tree=owner.resolve("copy"),store=Files.createDirectory(owner.resolve("store"));
        archive(revision,tree,owner);
        repository(tree,owner);
        Path copied=tree.resolve("frontend/cli/build/install/achates"); install(install,copied);
        stub(tree.resolve("bin/achates"));
        try(var files=Files.list(copied.resolve("bin"))) { for(Path file:files.sorted().toList()) { if(!Files.isRegularFile(file,LinkOption.NOFOLLOW_LINKS)) throw new IOException("non-file launcher: "+file); stub(file); } }
        Path log=owner.resolve("stub.log"),refused=owner.resolve("stub.refused"),out=owner.resolve("listing.log"); Files.createFile(log); Files.createFile(refused);
        var environment=env(owner,store); environment.put("ACHATES_GRADLE_SHARED","1"); environment.put("K0LOG",log.toString()); environment.put("K0REFUSED",refused.toString());
        environment.put("K0CONTROL",owner.resolve("control").toString()); environment.put("K0_AFFECTED",affected);
        Path record=traces.resolve(label+".tsv");
        var command=javaCommand("NativeTrace","--record",record.toString(),"--");
        command.addAll(NativeDomain.command(classes,owner,denied,List.of(denied),false,List.of("/usr/bin/bash",own.resolve("gate-listing.sh").toString(),route,date)));
        int exit=run(tree,command,environment,out,owner.resolve("listing.err"));
        try {
        judgeTrace(record,owner,tree,copied,"own-code,directories,jdk,system,toolchain,copy-source-text,copy-scripts,copy-git,copy-other,store,scratch,class-files");
        // A swallowed refusal is still a stop, independent of the route's exit.
        noRefusal(refused);
        require(exit,label+" listing");
        var masks=new LinkedHashMap<String,String>(); masks.put(tree.toString(),"<copy>"); masks.put(store.toString(),"<store>"); masks.put(owner.resolve("control").toString(),"<control>");
        try(var tmp=Files.list(owner.resolve("tmp"))) { for(Path path:tmp.sorted().toList()) masks.put(path.toString(),"<tmp>/"+path.getFileName().toString().replaceFirst("\\.[^.]+$",".<temporary>")); }
        var listing=GateListing.read(out,masks);
        var names=new HashSet<String>(); listing.lines().forEach(l -> names.add(l.name()));
        var invalid=StoreWalk.gateMemo(store,names);
        Files.write(owner.resolve("walk"),StoreWalk.walk(store,false).stream().map(Object::toString).toList());
        if(!invalid.isEmpty()) throw new IOException(label+": store outside K0 pattern: "+invalid);
        List<String> bad=StoreWalk.layout(owner,List.of(store)); Files.writeString(owner.resolve("layout"),String.join("\n",bad));
        if(!bad.isEmpty()) throw new IOException(label+": result outside store: "+bad);
        String masked=GateListing.render(listing); Files.writeString(records.resolve(label+".listing"),masked);
        Files.writeString(records.resolve("SHA256SUMS"),sha(masked)+"  "+label+".listing\n",StandardOpenOption.CREATE,StandardOpenOption.APPEND);
        System.out.println("K0 listing\t"+label+"\t"+listing.lines().size()+" commands\t"+listing.rows().size()+" rows\t"+sha(masked));
        Files.delete(record);
        return listing;
        } catch(Throwable failure) {
            if(Files.exists(record)) {
                int compressed=run(owner,List.of("/usr/bin/xz","-T1",record.toString()),environment,owner.resolve("compress.out"),owner.resolve("compress.err"));
                if(compressed!=0) failure.addSuppressed(new IOException("stopped trace compression failed: "+compressed));
            }
            throw failure;
        }
    }
    List<KLines.Line> runnerListing(String label,List<String> options) throws Exception {
        Path owner=Files.createDirectory(scratch.resolve(label)),store=Files.createDirectory(owner.resolve("store"));
        Path tree=scratch.resolve("F-B/tree"),out=owner.resolve("listing.jsonl");
        var target=new ArrayList<>(List.of(tree.resolve("frontend/cli/build/install/achates/bin/achates").toString(),"mutate","--root",tree.toString()));
        target.addAll(options); target.add("--list-commands");
        require(run(tree,NativeDomain.command(classes,owner,denied,List.of(denied),true,target),env(owner,store),out,owner.resolve("listing.err")),label);
        var lines=Files.size(out)==0 ? List.<KLines.Line>of() : KLines.read(b.resolve("lib"),out);
        Files.copy(out,records.resolve(label+".jsonl"));
        System.out.println("K0 runner listing\t"+label+"\t"+lines.size()+" rows");
        return lines;
    }
    record Lines(List<GateListing.Line> gate,KLines.Plan runner,List<String> fixtures) {}
    Lines run() throws Exception {
        // The archive trees and their fixture listings precede every route and use their own stores.
        var fixtureListings=new ArrayList<Map<String,Object>>();
        for(String side:List.of("A","B")) {
            Path owner=Files.createDirectory(scratch.resolve("F-"+side)),tree=owner.resolve("tree"),install=side.equals("A")?a:b;
            archive(side.equals("A")?base:head,tree,owner);
            install(install,tree.resolve("frontend/cli/build/install/achates"));
            Path store=Files.createDirectory(owner.resolve("store")); var environment=env(owner,store); Path out=owner.resolve("fixtures.json");
            var target=List.of(install.resolve("bin/achates").toString(),"fixtures","list","--json");
            require(run(tree,NativeDomain.command(classes,owner,denied,List.of(denied),true,target),environment,out,owner.resolve("fixtures.err")),"F fixture listing "+side);
            Map<String,Object> listing=FixtureSelection.read(install.resolve("lib"),out); FixtureSelection.selfTest(listing); fixtureListings.add(listing);
        }
        var cover=FixtureSelection.cover(fixtureListings); Files.write(records.resolve("F.paths"),cover.paths());
        System.out.println("K0 F\t"+cover.universe().size()+" kinds\t"+cover.paths().size()+" fixtures");
        new K0Cases(this).run();
        var listings=new LinkedHashMap<String,GateListing.Listing>();
        for(String side:List.of("A","B")) for(String route:List.of("t0","gate","deep","deep-affected"))
            for(String affected:route.equals("deep-affected")?List.of("fallback","units","no-units"):List.of("none"))
                for(String date:List.of("1700000000","1700000001")) {
                    String label=side+"-"+route+"-"+affected+"-"+date;
                    listings.put(label,listing(label,side.equals("A")?base:head,side.equals("A")?a:b,route,affected,date));
                }
        for(var entry:listings.entrySet()) if(entry.getKey().startsWith("A-")) GateListing.same(entry.getValue(),listings.get("B-"+entry.getKey().substring(2)));
        System.out.println("K0: both trees' route listings equal");
        var suites=new LinkedHashSet<List<String>>();
        for(var entry:listings.entrySet()) if(entry.getKey().endsWith("1700000000")) {
            var second=listings.get(entry.getKey().replace("1700000000","1700000001"));
            Set<String> fresh=GateListing.freshNames(entry.getValue(),second,"1700000000","1700000001");
            for(var line:entry.getValue().lines()) {
                String family=GateListing.family(line,fresh.contains(line.name()));
                Files.writeString(records.resolve("families.tsv"),entry.getKey()+"\t"+family+"\t"+line.name()+"\t"+GateListing.encode(line.words())+"\n",StandardOpenOption.CREATE,StandardOpenOption.APPEND);
                var words=line.words();
                if(words.size()>1 && words.getFirst().equals("bin/achates") && Set.of("conformance","diff","evidence").contains(words.get(1))) {
                    var command=new ArrayList<>(words.subList(1,words.size()));
                    int since=command.indexOf("--since"); if(since>=0) command.set(since+1,"<r>");
                    suites.add(List.copyOf(command));
                }
            }
            System.out.println("K0 dates\t"+entry.getKey()+"\tfresh="+new TreeSet<>(fresh));
        }
        var declared=new LinkedHashSet<List<String>>();
        for(String line:Files.readAllLines(checkout.resolve("mutation/gate-suite-lines.tsv"))) if(!line.isBlank() && !line.startsWith("#")) declared.add(List.of(line.split("\t",-1)));
        Files.write(records.resolve("gate-suites.tsv"),suites.stream().map(w -> String.join("\t",w)).toList());
        if(!suites.equals(declared)) throw new IOException("live gate suite lines differ from the declaration: "+suites);
        System.out.println("K0 gate suite declaration\t"+suites.size()+" word lists\tequal");
        var runner=new ArrayList<KLines.Line>();
        for(String tier:List.of("quick","deep")) {
            var lines=runnerListing("R-"+tier,List.of("--targets","all","--tier",tier));
            if(lines.isEmpty()) throw new IOException("empty all-targets runner listing: "+tier);
            runner.addAll(lines);
        }
        return lines(listings,cover.paths(),runner);
    }
    Lines lines(Map<String,GateListing.Listing> listings,List<String> fixtures,List<KLines.Line> runner) throws Exception {
        var plan=KLines.plan(a.resolve("lib"),scratch.resolve("F-B/tree/mutation/catalog.toml"),runner);
        KLines.record(records,plan);
        var emptyMutates=new HashSet<List<String>>();
        var seenMutates=new HashSet<List<String>>();
        for(var listing:listings.values()) for(var line:listing.lines()) if(line.words().size()>1 && line.words().subList(0,2).equals(List.of("bin/achates","mutate"))) {
            List<String> words=line.words().subList(1,line.words().size());
            if(seenMutates.add(words) && runnerListing("R-gate-"+seenMutates.size(),words.subList(1,words.size())).isEmpty()) emptyMutates.add(words);
        }
        var fresh=new HashSet<String>();
        for(var entry:listings.entrySet()) if(entry.getKey().endsWith("1700000000")) fresh.addAll(GateListing.freshNames(entry.getValue(),listings.get(entry.getKey().replace("1700000000","1700000001")),"1700000000","1700000001"));
        List<GateListing.Line> gate=KLines.gate(List.of(a.resolve("lib"),b.resolve("lib")),new ArrayList<>(listings.values()),fixtures,fresh,emptyMutates);
        try(var out=Files.newBufferedWriter(records.resolve("Lambda-W.tsv"))) {
            for(var line:gate) out.write(line.name()+"\t"+line.jvm()+"\t"+GateListing.encode(line.words())+"\n");
        }
        System.out.println("K0 Lambda-W\t"+gate.size()+" distinct word lists");
        return new Lines(gate,plan,List.copyOf(fixtures));
    }
    public static void main(String[] args) {
        try {
            if(args.length==3 && args[0].equals("--copy-install")) {
                install(Path.of(args[1]),Path.of(args[2]));
                System.out.println("K0 install copy: whole, equal, executable");
            } else new K0(args).run();
        }
        catch(Throwable e) { System.err.println("STOP: K0: "+e); System.exit(2); }
    }
}
