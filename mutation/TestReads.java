import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;

/** I4: CLI worker descendants' opens compared with the two Test tasks' actual Gradle models. */
public final class TestReads {
    static final Set<String> TASKS=Set.of(":frontend:cli:test",":frontend:cli:gateTest");
    public record Copy(Set<Path> inputs,Set<Path> roots,Set<Path> outputs) {}
    public record Model(Map<String,Set<Path>> files,Map<String,Set<Path>> directories,Map<String,Copy> copies) {}
    public record Judgment(Map<String,Long> counts,Set<Long> workers,long red,long unknown) {}
    static Path real(Path path) throws IOException { return NativeDomain.real(path); }
    public static Model model(Path log) throws IOException {
        Map<String,Set<Path>> files=new TreeMap<>(), dirs=new TreeMap<>();
        Map<String,Set<Path>> copyFiles=new TreeMap<>(), copyRoots=new TreeMap<>(), copyOutputs=new TreeMap<>();
        for (String line:Files.readAllLines(log)) {
            if (!line.startsWith("ACHATES_GRADLE_READ\t")) continue;
            String[] fields=line.split("\t",-1);
            if (fields.length!=4) throw new IOException("bad Gradle model row");
            if (!Set.of("input","input-dir","copy-input","copy-input-dir","copy-output-dir").contains(fields[2])) continue;
            Path path;
            try { path=real(Path.of(URI.create(fields[3]))); }
            catch (RuntimeException e) { throw new IOException("model input is not an absolute file URI",e); }
            if (fields[2].startsWith("copy-")) {
                (fields[2].equals("copy-input") ? copyFiles : fields[2].equals("copy-input-dir") ? copyRoots : copyOutputs)
                        .computeIfAbsent(fields[1],t -> new TreeSet<>()).add(path);
            } else if (TASKS.contains(fields[1])) (fields[2].equals("input") ? files : dirs).computeIfAbsent(fields[1],t -> new TreeSet<>()).add(path);
        }
        if (!files.keySet().equals(TASKS) || !dirs.keySet().equals(TASKS)) throw new IOException("both CLI Test models and their directory roots are required");
        Map<String,Copy> copies=new TreeMap<>();
        for (String task:copyOutputs.keySet()) copies.put(task,new Copy(copyFiles.getOrDefault(task,Set.of()),copyRoots.getOrDefault(task,Set.of()),copyOutputs.get(task)));
        return new Model(files,dirs,copies);
    }
    static boolean under(Path path,Path root) { return root!=null && path.startsWith(root); }
    static boolean bound(Path path,Model model) {
        return model.files.values().stream().anyMatch(s -> s.contains(path))
                || model.directories.values().stream().flatMap(Set::stream).anyMatch(path::startsWith);
    }
    static boolean copied(Path path,Model model) throws IOException {
        for (Copy copy:model.copies.values()) if(copy.inputs.contains(path)) for(Path root:copy.roots) if(path.startsWith(root))
            for(Path output:copy.outputs) {
                Path target=output.resolve(root.relativize(path));
                if(bound(target,model) && Files.isRegularFile(target) && Files.mismatch(path,target)==-1) return true;
            }
        return false;
    }
    static String hostKind(TraceRecord.Open row) {
        if(row.type().equals("directory")) return "directories";
        if(row.call().startsWith("exec")) return "exec";
        return "files";
    }
    static String kind(TraceRecord.Open row,Model model,Path checkout,Path gitDir,Path commonDir,Path jdk,Path toolchain,Path gradle,List<Path> stores,Path own,boolean listed) throws IOException {
        Path path=row.real();
        if(under(path,own)) return "red-T-own";
        if(row.type().equals("unnamed")) return "red-unnamed";
        if(row.type().equals("endpoint")) return "N1-endpoint";
        if(TraceRecord.handle(row)) return "N2-handle";
        if(row.type().equals("process")) return TraceRecord.processState(row) ? "N1-process" : "red-process";
        if(!row.call().startsWith("getdents") && row.type().equals("directory") && !listed) return "N2-unlisted-directory";
        if (stores.stream().anyMatch(path::startsWith)) return "red-store";
        if (bound(path,model)) return "bound";
        if (row.type().equals("regular-file") && copied(path,model)) return "bound-copy";
        if (path.equals(checkout.resolve(".git")) || under(path,gitDir) || under(path,commonDir)) return "red-git";
        if (path.startsWith(checkout)) {
            if (under(path,checkout.resolve("lean/.lake"))) return "Lean-output";
            if (under(path,checkout.resolve(".gradle")) || under(path,checkout.resolve(".gradle-user"))) return "Gradle-own";
            if (under(path,checkout.resolve("frontend/cli/build/tmp/test/achates")) || under(path,checkout.resolve("frontend/cli/build/tmp/gateTest/achates"))) return "scratch";
            return "red-checkout";
        }
        if (under(path,Path.of("/tmp"))) return "N1-tmp-"+hostKind(row);
        if (under(path,Path.of("/var/tmp"))) {
            Path relative=Path.of("/var/tmp").relativize(path);
            if (relative.getNameCount()>0 && relative.getName(0).toString().startsWith("domain-module-")) return "scratch";
            if (path.equals(Path.of("/var/tmp"))) return "N1-system-"+hostKind(row);
            return "red-other";
        }
        if (path.equals(Path.of("/")) || path.equals(Path.of("/var"))) return "N1-system-"+hostKind(row);
        if (under(path,jdk) || under(path,toolchain) || under(path,gradle) || under(path,Path.of("/tmp"))
                || List.of("/proc","/sys","/dev","/etc","/usr","/lib","/lib64","/bin").stream().map(Path::of).anyMatch(path::startsWith)) return "N1-system-"+hostKind(row);
        String elan=System.getenv("ELAN_HOME");
        if (elan!=null && under(path,Path.of(elan))) return "N1-toolchain-home-"+hostKind(row);
        if (row.call().startsWith("exec") && row.result()<0) {
            for(String entry:System.getenv().getOrDefault("PATH","").split(File.pathSeparator))
                if (!entry.isEmpty() && Path.of(entry).isAbsolute() && path.getParent().equals(real(Path.of(entry)))) return "N1-PATH-exec";
        }
        Path home=Path.of(System.getProperty("user.home"));
        if(path.equals(home.resolve(".gitconfig")) || path.startsWith(home.resolve(".config/git"))) return "N1-user-configuration-"+hostKind(row);
        return "red-other";
    }
    static void places(Path checkout,Path gitDir,Path commonDir,List<Path> stores,Path own) throws IOException {
        if (gitDir==null || commonDir==null) throw new IOException("checkout git dir and common dir are required");
        var places=new LinkedHashMap<String,Path>(); places.put("checkout",checkout); places.put("T scratch",own);
        for(int i=0;i<stores.size();i++) places.put("store "+i,stores.get(i));
        for(var place:places.entrySet()) for(Path repository:List.of(gitDir,commonDir))
            if(under(place.getValue(),repository)) throw new IOException(place.getKey()+" lies at or beneath checkout repository: "+place.getValue()+" beneath "+repository);
    }
    public static Judgment judge(List<TraceRecord.Open> rows,Model model,Path checkout,Path gitDir,Path commonDir,Path jdk,Path toolchain,Path gradle,List<Path> stores,Path own) throws IOException {
        return judge(rows,model,checkout,gitDir,commonDir,jdk,toolchain,gradle,stores,own,System.out::println);
    }
    public static Judgment judge(List<TraceRecord.Open> rows,Model model,Path checkout,Path gitDir,Path commonDir,Path jdk,Path toolchain,Path gradle,List<Path> stores,Path own,java.util.function.Consumer<String> red) throws IOException {
        places(checkout,gitDir,commonDir,stores,own);
        Set<String> listings=new HashSet<>();
        for (var row:rows) if(row.call().startsWith("getdents")) listings.add(row.pid()+"\t"+row.real());
        var judge=new Judge(model,checkout,gitDir,commonDir,jdk,toolchain,gradle,stores,own,listings,red);
        for(var row:rows) judge.row(row);
        return judge.result();
    }
    public static Judgment judge(Path record,Model model,Path checkout,Path gitDir,Path commonDir,Path jdk,Path toolchain,Path gradle,List<Path> stores,Path own,java.util.function.Consumer<String> red) throws IOException {
        places(checkout,gitDir,commonDir,stores,own);
        Set<String> listings=new HashSet<>();
        TraceRecord.scan(record,row -> { if(row.call().startsWith("getdents")) listings.add(row.pid()+"\t"+row.real()); });
        var judge=new Judge(model,checkout,gitDir,commonDir,jdk,toolchain,gradle,stores,own,listings,red);
        TraceRecord.scanRaw(record,(position,line,row) -> { if(row!=null) judge.row(row); });
        return judge.result();
    }
    static final class Judge {
        final Model model; final Path checkout,gitDir,commonDir,jdk,toolchain,gradle,own; final List<Path> stores;
        final Set<String> listings; final java.util.function.Consumer<String> output;
        final Map<String,Long> counts=new TreeMap<>(); final Set<Long> workers=new TreeSet<>(); long red,unknown;
        Judge(Model model,Path checkout,Path gitDir,Path commonDir,Path jdk,Path toolchain,Path gradle,List<Path> stores,Path own,Set<String> listings,java.util.function.Consumer<String> output) {
            this.model=model; this.checkout=checkout; this.gitDir=gitDir; this.commonDir=commonDir; this.jdk=jdk; this.toolchain=toolchain; this.gradle=gradle; this.stores=stores; this.own=own; this.listings=listings; this.output=output;
        }
        void row(TraceRecord.Open row) throws IOException {
            if (row.worker()==0) return;
            if(row.type().equals("unknown")) unknown++;
            workers.add(row.worker()); String kind=kind(row,model,checkout,gitDir,commonDir,jdk,toolchain,gradle,stores,own,listings.contains(row.pid()+"\t"+row.real()));
            counts.merge(kind,1L,Long::sum); if (row.result()<0) counts.merge("refused",1L,Long::sum);
            if (kind.startsWith("red-")) { red++; output.accept(kind+"\t"+row.pid()+"\t"+row.worker()+"\t"+row.call()+"\t"+row.flags()+"\t"+row.result()+"\t"
                    +row.path().toUri().toASCIIString()+"\t"+row.real().toUri().toASCIIString()+"\t"+row.command()); }
        }
        Judgment result() throws IOException {
            if (workers.isEmpty()) throw new IOException("no Gradle worker exec attribution found");
            return new Judgment(counts,workers,red,unknown);
        }
    }
    public static void main(String[] args) {
        try {
            Map<String,String> opts=new HashMap<>(); List<Path> stores=new ArrayList<>();
            for (int i=0;i<args.length;i+=2) {
                if (i+1>=args.length) throw new IOException("missing T option value");
                if (args[i].equals("--store")) stores.add(real(Path.of(args[i+1])));
                else if (Set.of("--record","--model","--co","--git-dir","--git-common-dir","--jdk","--toolchain","--gradle","--command-exit").contains(args[i])) {
                    if (opts.putIfAbsent(args[i],args[i+1])!=null) throw new IOException("duplicate T option");
                } else throw new IOException("unknown T option "+args[i]);
            }
            if (!opts.containsKey("--git-dir") || !opts.containsKey("--git-common-dir")) throw new IOException("checkout git dir and common dir are required");
            if (!opts.keySet().equals(Set.of("--record","--model","--co","--git-dir","--git-common-dir","--jdk","--toolchain","--gradle","--command-exit")) || stores.isEmpty()) throw new IOException("T options missing");
            Path checkout=real(Path.of(opts.get("--co"))), own=real(Path.of(opts.get("--record"))).getParent();
            Path gitDir=Path.of(opts.get("--git-dir")).toRealPath(), commonDir=Path.of(opts.get("--git-common-dir")).toRealPath();
            if (!Files.isDirectory(gitDir) || !Files.isDirectory(commonDir)) throw new IOException("checkout git dir and common dir must be directories");
            places(checkout,gitDir,commonDir,stores,own);
            Path log=Path.of(opts.get("--model"));
            System.out.println("T-fill "+CodeCacheReading.count(log));
            GradleReading.checkTests(log,Integer.parseInt(opts.get("--command-exit")),false,"T",
                    List.of(checkout.resolve("frontend/cli/build/test-results/test"),checkout.resolve("frontend/cli/build/test-results/gateTest")));
            Model model=model(Path.of(opts.get("--model")));
            TraceRecord.verifyDelegations(Path.of(opts.get("--record")));
            Judgment judgment=judge(Path.of(opts.get("--record")),model,checkout,gitDir,commonDir,real(Path.of(opts.get("--jdk"))),
                    real(Path.of(opts.get("--toolchain"))),real(Path.of(opts.get("--gradle"))),stores,own,row -> System.out.println("RED\t"+row));
            var difference=new TreeSet<>(model.files.get(":frontend:cli:test")); difference.removeAll(model.files.get(":frontend:cli:gateTest"));
            var reverse=new TreeSet<>(model.files.get(":frontend:cli:gateTest")); reverse.removeAll(model.files.get(":frontend:cli:test"));
            System.out.println("models: test-only "+difference.size()+", gate-only "+reverse.size());
            difference.forEach(p -> System.out.println("test-only\t"+p.toUri().toASCIIString())); reverse.forEach(p -> System.out.println("gate-only\t"+p.toUri().toASCIIString()));
            judgment.counts.forEach((kind,count) -> System.out.println("T-count\t"+kind+"\t"+count));
            System.out.println("T-unknown "+judgment.unknown);
            System.out.println("T: "+judgment.workers.size()+" worker roots; "+judgment.red+" red opens");
            if (Integer.parseInt(opts.get("--command-exit"))!=0) throw new IOException("forced Gradle run failed, exit "+opts.get("--command-exit"));
            if (judgment.red!=0) System.exit(1);
        } catch(CodeCacheReading.Failure e) { System.err.println((e.red ? "RED: " : "INCONCLUSIVE: ")+e.getMessage()); System.exit(e.red ? 1 : 2); }
        catch (Throwable e) { System.err.println("STOP: T: "+e); System.exit(2); }
    }
}
