import java.io.*;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.*;
import java.util.zip.GZIPInputStream;

/** Ninth note, Z1–Z4: compare T's complete red sets using each run's own store listing. */
public final class CompareTestReads {
    public record Listing(Path root, Map<Path,String> entries) {}
    public record Row(long pid, String kind, String call, long flags, boolean refused, Path real) {
        String key(Path path) { return kind+"\t"+call+"\t"+flags+"\t"+(refused ? "refused" : "opened")+"\t"+uri(path); }
    }
    static String uri(Path path) {
        String value=path.toUri().toASCIIString();
        return value.endsWith("/") && path.getParent()!=null ? value.substring(0,value.length()-1) : value;
    }
    static Path absolute(String value) throws IOException {
        try {
            URI uri=URI.create(value); Path path=Path.of(uri);
            if(!path.isAbsolute() || uri.getQuery()!=null || uri.getFragment()!=null)
                throw new IllegalArgumentException("not an absolute file URI");
            return path;
        } catch(RuntimeException e) { throw new IOException("bad path: "+value,e); }
    }
    static List<String> lines(Path path) throws IOException {
        try(InputStream input=path.toString().endsWith(".gz") ? new GZIPInputStream(Files.newInputStream(path)) : Files.newInputStream(path);
            var reader=new BufferedReader(new InputStreamReader(input,StandardCharsets.UTF_8))) { return reader.lines().toList(); }
        catch(UncheckedIOException e) { throw e.getCause(); }
    }
    /** Entries are lstat kinds and URI-encoded relative names; no symbolic link is traversed. */
    public static void list(Path store, Path output) throws IOException {
        if(!Files.isDirectory(store,LinkOption.NOFOLLOW_LINKS)) throw new IOException("store is not a directory: "+store);
        Path root=store.toRealPath(); String prefix=uri(root)+"/";
        var entries=new TreeMap<String,String>();
        Files.walkFileTree(root,new SimpleFileVisitor<Path>() {
            void entry(Path path,BasicFileAttributes attrs) {
                if(path.equals(root)) return;
                String encoded=uri(path).substring(prefix.length());
                String kind=attrs.isDirectory() ? "directory" : attrs.isRegularFile() ? "file" : attrs.isSymbolicLink() ? "link" : "other";
                entries.put(encoded,kind);
            }
            @Override public FileVisitResult preVisitDirectory(Path path,BasicFileAttributes attrs) { entry(path,attrs); return FileVisitResult.CONTINUE; }
            @Override public FileVisitResult visitFile(Path path,BasicFileAttributes attrs) { entry(path,attrs); return FileVisitResult.CONTINUE; }
        });
        var rows=new ArrayList<String>(); rows.add("store-listing/1\t"+uri(root));
        entries.forEach((path,kind) -> rows.add(kind+"\t"+path));
        Files.write(output,rows,StandardCharsets.UTF_8,StandardOpenOption.CREATE_NEW);
    }
    public static Listing listing(Path file) throws IOException {
        var lines=lines(file);
        if(lines.isEmpty() || !lines.getFirst().startsWith("store-listing/1\t")) throw new IOException("missing store listing header: "+file);
        Path root=absolute(lines.getFirst().substring("store-listing/1\t".length()));
        if(!root.equals(root.normalize())) throw new IOException("listing root is not normalized");
        var entries=new TreeMap<Path,String>();
        for(String line:lines.subList(1,lines.size())) {
            String[] fields=line.split("\t",-1);
            if(fields.length!=2 || !Set.of("directory","file","link","other").contains(fields[0])) throw new IOException("bad listing row: "+line);
            Path path=absolute(uri(root)+"/"+fields[1]);
            if(fields[1].isEmpty() || fields[1].startsWith("/") || !path.equals(path.normalize()) || !path.startsWith(root) || path.equals(root)
                    || !uri(path).equals(uri(root)+"/"+fields[1]) || entries.putIfAbsent(path,fields[0])!=null)
                throw new IOException("bad or duplicate relative listing path: "+line);
        }
        for(Path path:entries.keySet()) if(!path.getParent().equals(root) && !"directory".equals(entries.get(path.getParent())))
            throw new IOException("listing parent is not held as directory: "+path);
        return new Listing(root,Map.copyOf(entries));
    }
    public static List<Row> rows(Path file) throws IOException {
        var rows=new ArrayList<Row>(); boolean end=false;
        for(String line:lines(file)) {
            if(line.startsWith("STOP:")) throw new IOException("stopped T result: "+line);
            if(line.startsWith("T: ")) {
                if(end || !line.matches("T: [1-9][0-9]* worker roots; [0-9]+ red opens")) throw new IOException("bad T end: "+line);
                String count=line.substring(line.indexOf("; ")+2,line.length()-" red opens".length());
                if(Long.parseLong(count)!=rows.size()) throw new IOException("T end red count differs");
                end=true;
            } else if(line.startsWith("RED\t")) {
                if(end) throw new IOException("row after T end");
                String[] f=line.split("\t",-1);
                if(f.length!=10 || !f[1].startsWith("red-") || !Set.of("open","openat","openat2","creat","execve","execveat","getdents","getdents64").contains(f[4]))
                    throw new IOException("bad T row: "+line);
                try {
                    long pid=Long.parseLong(f[2]), worker=Long.parseLong(f[3]), flags=Long.parseLong(f[5]), result=Long.parseLong(f[6]);
                    if(pid<=0 || worker<=0) throw new NumberFormatException("nonpositive attribution");
                    absolute(f[7]); rows.add(new Row(pid,f[1],f[4],flags,result<0,absolute(f[8])));
                } catch(NumberFormatException e) { throw new IOException("bad T number: "+line,e); }
            } else if(line.matches("T-fill [0-9]+")) {
                // Ч6's count is read separately; it is never part of a red-set comparison.
            } else if(!line.startsWith("models: ") && !line.startsWith("test-only\t") && !line.startsWith("gate-only\t") && !line.startsWith("T-count\t"))
                throw new IOException("unknown T result line: "+line);
        }
        if(!end) throw new IOException("missing T end: "+file);
        return List.copyOf(rows);
    }
    static List<Row> projectedRows(List<Row> rows,Listing start,Listing end) throws IOException {
        if(!start.entries.isEmpty()) throw new IOException("store start listing is not empty");
        if(!start.root.equals(end.root)) throw new IOException("store listing roots differ");
        var temporaries=new TreeSet<Path>();
        for(Row row:rows) if(row.kind.equals("red-store")) {
            if(!row.real.startsWith(start.root)) throw new IOException("store row outside listed root: "+row.real);
            if(row.refused) continue;
            Path prefix=start.root;
            for(Path component:start.root.relativize(row.real)) {
                prefix=prefix.resolve(component);
                if(!end.entries.containsKey(prefix) && (prefix.getParent().equals(start.root) || end.entries.containsKey(prefix.getParent()))) {
                    temporaries.add(prefix); break;
                }
            }
        }
        var projected=new ArrayList<Row>();
        for(Row row:rows) {
            Path path=row.real;
            for(Path temporary:temporaries) if(path.startsWith(temporary)) {
                path=temporary.getParent().resolve("<temporary>").resolve(temporary.relativize(path)); break;
            }
            projected.add(new Row(row.pid,row.kind,row.call,row.flags,row.refused,path));
        }
        return List.copyOf(projected);
    }
    public static SortedSet<String> projected(List<Row> rows,Listing start,Listing end) throws IOException {
        var set=new TreeSet<String>();
        for(Row row:projectedRows(rows,start,end)) set.add(row.key(row.real));
        return set;
    }
    /** Exact five-column expectations, or process<TAB>pid<TAB>red-class from the plant's printout. */
    static SortedSet<String> expected(Path file,List<Row> plant,Listing start,Listing end) throws IOException {
        var exact=new TreeSet<String>(); var processes=new TreeMap<Long,String>();
        for(String line:lines(file)) {
            String[] f=line.split("\t",-1);
            try {
                if(f.length==3 && f[0].equals("process") && f[2].startsWith("red-")) {
                    long pid=Long.parseLong(f[1]);
                    if(pid<=0 || processes.putIfAbsent(pid,f[2])!=null) throw new IOException("bad expected process: "+line);
                } else if(f.length==5 && f[0].startsWith("red-") && Set.of("opened","refused").contains(f[3])
                        && Set.of("open","openat","openat2","creat","execve","execveat","getdents","getdents64").contains(f[1])) {
                    String key=new Row(1,f[0],f[1],Long.parseLong(f[2]),f[3].equals("refused"),absolute(f[4])).key(absolute(f[4]));
                    if(!exact.add(key)) throw new IOException("duplicate expected row: "+line);
                } else throw new IOException("bad expected row: "+line);
            } catch(NumberFormatException e) { throw new IOException("bad expected number: "+line,e); }
        }
        var projected=projectedRows(plant,start,end);
        for(var process:processes.entrySet()) {
            var selected=projected.stream().filter(row -> row.pid==process.getKey()).toList();
            if(selected.isEmpty()) exact.add("process\t"+process.getKey()+"\t"+process.getValue());
            for(Row row:selected) {
                exact.add(new Row(row.pid,process.getValue(),row.call,row.flags,row.refused,row.real).key(row.real));
            }
        }
        return exact;
    }
    public static List<String> check(Path baseResult,Path baseStart,Path baseEnd,Path plantResult,Path plantStart,Path plantEnd,Path expected) throws IOException {
        return check(baseResult,baseStart,baseEnd,plantResult,plantStart,plantEnd,expected,false);
    }
    static long fills(Path result) throws IOException {
        long count=0; boolean found=false;
        for(String line:lines(result)) if(line.startsWith("T-fill ")) {
            if(found || !line.matches("T-fill [0-9]+")) throw new IOException("bad/duplicate T-fill count");
            found=true;
            try { count=Long.parseLong(line.substring(7)); } catch(NumberFormatException e) { throw new IOException("T-fill count overflows",e); }
        }
        return count;
    }
    public static List<String> check(Path baseResult,Path baseStart,Path baseEnd,Path plantResult,Path plantStart,Path plantEnd,Path expected,boolean rerun) throws IOException {
        if(fills(baseResult)>0) throw new CodeCacheReading.Failure(rerun,"code cache filled: base T filled; "+baseResult+(rerun ? "; Blockers: C1-codecache, second occurrence" : "; start the series again once"),null);
        long plantFills=fills(plantResult);
        var bs=listing(baseStart); var be=listing(baseEnd); var ps=listing(plantStart); var pe=listing(plantEnd);
        if(!bs.root.equals(ps.root)) throw new IOException("series store roots differ");
        var baseRows=rows(baseResult); var plantRows=rows(plantResult);
        var base=projected(baseRows,bs,be); var plant=projected(plantRows,ps,pe); var wanted=expected(expected,plantRows,ps,pe);
        var removed=new TreeSet<>(base); removed.removeAll(plant);
        var added=new TreeSet<>(plant); added.removeAll(base);
        var extra=new TreeSet<>(added); extra.removeAll(wanted);
        var missing=new TreeSet<>(wanted); missing.removeAll(added);
        var errors=new ArrayList<String>();
        removed.forEach(row -> errors.add("REMOVED\t"+row)); extra.forEach(row -> errors.add("UNEXPECTED\t"+row)); missing.forEach(row -> errors.add("MISSING\t"+row));
        System.out.println("Z4: base="+base.size()+" plant="+plant.size()+" removed="+removed.size()+" added="+added.size()+" expected="+wanted.size());
        if(plantFills>0) {
            if(!errors.isEmpty()) throw new CodeCacheReading.Failure(rerun,"code cache filled: plant T Z4 did not hold; "+plantResult+" "+errors+(rerun ? "; Blockers: C1-codecache, second occurrence" : "; start the series again once"),null);
            System.out.println("Z4 fill recorded: plant="+plantResult+" count="+plantFills+"; PASS");
        }
        return List.copyOf(errors);
    }
    public static void main(String[] args) {
        try {
            if(args.length==3 && args[0].equals("--list")) { list(Path.of(args[1]),Path.of(args[2])); return; }
            boolean rerun=args.length==8 && args[7].equals("--rerun");
            if(args.length!=7 && !rerun) throw new IOException("takes base-result base-start base-end plant-result plant-start plant-end expected [--rerun]; or --list store output");
            var errors=check(Path.of(args[0]),Path.of(args[1]),Path.of(args[2]),Path.of(args[3]),Path.of(args[4]),Path.of(args[5]),Path.of(args[6]),rerun);
            errors.forEach(System.out::println); if(!errors.isEmpty()) System.exit(1);
        } catch(CodeCacheReading.Failure e) { System.err.println((e.red ? "RED: " : "INCONCLUSIVE: ")+e.getMessage()); System.exit(e.red ? 1 : 2); }
        catch(Throwable e) { System.err.println("STOP: Z1–Z4: "+e); System.exit(2); }
    }
}
