import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 14: measured opens against each check's declared kinds, including refused attempts and the nest reader's class load. */
public final class TraceKinds {
    public record Config(Path checkout,Path scratch,Path traces,Path shared,Path jdk,Path toolchain,List<Path> a,List<Path> b,List<Path> own,
                         Set<Path> declared,List<Path> copies,List<Path> trees,Set<String> allowed,String reader) {}
    public record Result(Map<String,Set<String>> opened,Map<String,Set<String>> refused,long red,boolean readerOpened,long handles,long unknown,TraceRecord.Summary trace) {}
    static boolean under(Path path,Path root) { return root!=null && path.startsWith(root); }
    static boolean any(Path path,List<Path> roots) { return roots.stream().anyMatch(path::startsWith); }
    static boolean source(Path path) { return List.of(".java",".kt",".lean",".toml",".md").stream().anyMatch(path.toString()::endsWith); }
    static boolean git(Path path) { for (Path part:path) if (part.toString().equals(".git")) return true; return false; }
    static String tree(Path path,Path root,String prefix) {
        String relative=root.relativize(path).toString();
        if (source(path)) return prefix+"source-text";
        if (relative.startsWith("bin/") || relative.startsWith("scripts/") || relative.startsWith("ops/") || path.getFileName().toString().equals("Makefile")
                || List.of(".sh",".kts",".bat").stream().anyMatch(relative::endsWith)) return prefix+"scripts";
        return prefix+"other";
    }
    static boolean store(Path path) {
        Path parent=path.getParent(); if (parent==null) return false;
        String aa=parent.getFileName()==null ? "" : parent.getFileName().toString(), name=path.getFileName().toString();
        return aa.matches("[0-9a-f]{2}") && (name.matches(aa+"[0-9a-f]{62}(\\.[0-9]+)?") || name.matches("\\.tmp-[0-9]+\\.part"));
    }
    static String kind(TraceRecord.Open row,Config config) {
        Path path=row.real();
        if(row.type().equals("process")) return TraceRecord.processState(row) ? "system" : "process";
        if (under(path,config.traces)) return "trace-evidence";
        if (row.type().equals("unnamed")) return "unnamed";
        if (row.type().equals("endpoint")) return "endpoint";
        if (under(path,config.shared)) return "shared-cache";
        boolean directory=row.type().equals("directory");
        if (directory || TraceRecord.handle(row)) return "directories";
        for (Path root:config.trees) if (under(path,root)) return tree(path,root,"tree-");
        if (any(path,config.a)) return "A-jars";
        if (any(path,config.b)) return "B-jars";
        if (under(path,config.checkout.resolve("frontend/cli/build/install"))) return "install";
        if (any(path,config.own)) return "own-code";
        if (config.declared.contains(path)) return "declared";
        if (git(path)) return any(path,config.copies) ? "copy-git" : "git";
        for (Path root:config.copies) if (under(path,root)) return tree(path,root,"copy-");
        if (under(path,config.checkout) && !under(path,config.checkout.resolve("build"))) return tree(path,config.checkout,"checkout-").replace("checkout-source-text","source-text");
        if (store(path)) return "store";
        if (path.toString().endsWith(".class")) return "class-files";
        if (under(path,config.scratch) || under(path,config.checkout.resolve("build")))
            return path.getFileName()!=null && path.getFileName().toString().matches("conformance|diff|evidence|compile|gate|extract|[0-9a-f]{2}") ? "store" : "scratch";
        if (under(path,config.jdk) || path.toString().startsWith("/tmp/hsperfdata_")) return "jdk";
        if (under(path,Path.of("/tmp"))) return "tmp";
        if (under(path,config.toolchain)) return "toolchain";
        if (List.of("/etc","/usr","/lib","/lib64","/proc","/sys","/dev","/run","/var","/opt","/bin","/sbin")
                .stream().map(Path::of).anyMatch(path::startsWith)) return "system";
        return "other";
    }
    public static Result judge(List<TraceRecord.Open> rows,Config config,java.util.function.Consumer<String> red) {
        var judge=new Judge(config,red); rows.forEach(judge::row); return judge.result(null);
    }
    public static Result judge(List<TraceRecord.Open> rows,Config config) { return judge(rows,config,System.out::println); }
    public static Result judge(Path record,Config config,java.util.function.Consumer<String> red) throws IOException {
        var judge=new Judge(config,red); var trace=TraceRecord.scan(record,judge::row); return judge.result(trace);
    }
    static final class Judge {
        final Config config;
        final Map<String,Set<String>> opened=new TreeMap<>(), refused=new TreeMap<>(); final java.util.function.Consumer<String> output;
        long red=0,handles=0,unknown=0; boolean reader=false;
        Judge(Config config,java.util.function.Consumer<String> output) { this.config=config; this.output=output; }
        void red(String row) { red++; output.accept(row); }
        void row(TraceRecord.Open row) {
            if(TraceRecord.handle(row)) handles++;
            if(row.type().equals("unknown")) unknown++;
            String kind=kind(row,config); String path=row.path().toUri().toASCIIString();
            (row.result()>=0 ? opened : refused).computeIfAbsent(kind,k -> new TreeSet<>()).add(path);
            boolean sourceAttempt=under(row.real(),config.checkout) && !under(row.real(),config.checkout.resolve("build")) && source(row.real());
            if (kind.equals("trace-evidence") || kind.equals("unnamed") || kind.equals("process") || !kind.equals("endpoint") &&
                    (sourceAttempt || kind.equals("shared-cache") || !config.allowed.contains(kind)
                    || row.type().equals("unknown") && !config.allowed.contains("directories")))
                red(kind+"\t"+row.call()+"\t"+row.flags()+"\t"+row.result()+"\t"+path+"\t"+row.command());
            if (row.result()>=0 && row.path().getFileName()!=null && row.path().getFileName().toString().equals("ClassFiles$NestReader.class")) reader=true;
        }
        Result result(TraceRecord.Summary trace) {
            if (config.reader.equals("present") && !reader || config.reader.equals("absent") && reader) red("nest reader load differs from table: expected "+config.reader+", observed "+reader);
            return new Result(opened,refused,red,reader,handles,unknown,trace);
        }
    }
    static Path path(String value) throws IOException { return NativeDomain.real(Path.of(value)); }
    public static void main(String[] args) {
        try {
            Map<String,String> single=new HashMap<>(); Map<String,List<Path>> many=new HashMap<>();
            for (int i=0;i<args.length;i+=2) {
                if (i+1>=args.length) throw new IOException("missing kind option value"); String key=args[i];
                if (Set.of("--a","--b","--own","--declared","--copy","--tree").contains(key)) many.computeIfAbsent(key,k -> new ArrayList<>()).add(path(args[i+1]));
                else if (Set.of("--record","--co","--scratch","--traces","--shared","--jdk","--toolchain","--allowed","--reader").contains(key)) {
                    if (single.putIfAbsent(key,args[i+1])!=null) throw new IOException("duplicate kind option "+key);
                } else throw new IOException("unknown kind option "+key);
            }
            if (!single.keySet().containsAll(Set.of("--record","--co","--scratch","--traces","--shared","--jdk","--allowed","--reader"))) throw new IOException("kind options missing");
            String reader=single.get("--reader"); if (!Set.of("present","absent","any").contains(reader)) throw new IOException("unknown reader requirement");
            Config config=new Config(path(single.get("--co")),path(single.get("--scratch")),path(single.get("--traces")),path(single.get("--shared")),path(single.get("--jdk")),
                    single.containsKey("--toolchain") ? path(single.get("--toolchain")) : null,many.getOrDefault("--a",List.of()),many.getOrDefault("--b",List.of()),
                    many.getOrDefault("--own",List.of()),new HashSet<>(many.getOrDefault("--declared",List.of())),many.getOrDefault("--copy",List.of()),
                    many.getOrDefault("--tree",List.of()),Set.of(single.get("--allowed").split(",",-1)),reader);
            Result result=judge(Path.of(single.get("--record")),config,row -> System.out.println("STOP: trace row "+row));
            result.opened.forEach((kind,paths) -> System.out.println("kind\t"+kind+"\t"+paths.size()));
            result.refused.forEach((kind,paths) -> System.out.println("refused\t"+kind+"\t"+paths.size()));
            System.out.println("handles "+result.handles);
            System.out.println("unknown "+result.unknown);
            System.out.println("trace kinds: "+result.red+" differences; nest reader="+result.readerOpened);
            if (result.red!=0) System.exit(2);
        } catch (Throwable e) { System.out.println("STOP: trace kinds: "+e); System.exit(2); }
    }
}
