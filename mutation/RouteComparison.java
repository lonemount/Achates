import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Item 15 / acceptance step 6: rows from the real printed tables, listings from their measured record. */
public final class RouteComparison {
    public record Row(String name,String result) {}
    static final Pattern ROW=Pattern.compile("^(.*?) +(ok(?: \\(memoized\\))?|OVER (?:LIMIT|BUDGET|CAP)|FAILED(?: \\([0-9]+\\))?|cancelled|skipped \\(.*\\)|none present|accounting) +([0-9.]+|-) +(none|[0-9.]+|-) +([0-9.]+|-)(?: +.*)?$");
    public static Row row(String text) throws IOException {
        var match=ROW.matcher(text);
        if(!match.matches() || match.group(1).isEmpty()) throw new IOException("unknown printed table row: "+text);
        return new Row(match.group(1).stripTrailing(),match.group(2));
    }
    public static List<Row> rows(String route,Path log) throws IOException {
        boolean table=false,ended=false; int headers=0; var rows=new ArrayList<Row>();
        try(var input=Files.newBufferedReader(log)) { for(String text;(text=input.readLine())!=null;) {
            if(text.startsWith("tier "+route+": step ")) { if(++headers!=1) throw new IOException("more than one printed "+route+" table"); table=true; continue; }
            if(!table) continue;
            if(text.startsWith("Q sources:")) { ended=true; table=false; continue; }
            rows.add(row(text));
        } }
        if(headers!=1 || !ended || rows.isEmpty()) throw new IOException("missing/incomplete printed "+route+" table: "+log);
        return List.copyOf(rows);
    }
    public static SortedSet<String> missing(GateListing.Listing listing,List<Row> rows) throws IOException {
        var commands=new TreeMap<String,Set<List<String>>>(); var allowed=new TreeSet<String>();
        for(var line:listing.lines()) { commands.computeIfAbsent(line.name(),ignored -> new HashSet<>()).add(line.words()); allowed.add(line.name()); }
        for(var entry:commands.entrySet()) if(entry.getValue().size()>1) throw new IOException("one step names several commands: "+entry.getKey());
        for(String text:listing.rows()) allowed.add(row(text).name());
        var missing=new TreeSet<String>();
        for(Row row:rows) if(!row.result().equals("accounting") && !allowed.contains(row.name())) missing.add(row.name());
        return Collections.unmodifiableSortedSet(missing);
    }
    public static void main(String[] args) {
        try {
            if(args.length!=5) throw new IOException("route comparison takes K(d)'s record, t0 log, gate log, C1-deep-3.log and new output directory");
            Path record=Path.of(args[0]),out=Files.createDirectory(Path.of(args[4]));
            var listings=new TreeMap<String,GateListing.Listing>();
            for(String text:Files.readAllLines(record.resolve("SHA256SUMS"))) {
                String[] fields=text.split("  ",-1);
                if(fields.length!=2 || !fields[1].endsWith(".listing")) throw new IOException("malformed retained listing digest");
                if(listings.put(fields[1],GateListing.retained(record.resolve(fields[1]),fields[0]))!=null) throw new IOException("duplicate retained listing");
            }
            for(int index=1;index<=3;index++) {
                String route=List.of("t0","gate","deep").get(index-1),side=index==3 ? "A" : "B";
                String label=side+"-"+route+"-none-1700000000.listing";
                var listing=listings.get(label); if(listing==null) throw new IOException("missing retained route: "+label);
                var real=rows(route,Path.of(args[index])); var absent=missing(listing,real);
                Files.write(out.resolve(route+".real-rows"),real.stream().map(Object::toString).toList());
                Files.write(out.resolve(route+".listed-rows"),listing.rows());
                Files.write(out.resolve(route+".commands"),listing.lines().stream().map(Object::toString).toList());
                Files.write(out.resolve(route+".missing"),absent);
                System.out.println("route comparison\t"+route+"\treal="+real.stream().filter(row -> !row.result().equals("accounting")).count()+"\tlisted="+listing.lines().size()+"\town="+listing.rows().size()+"\tmissing="+absent.size());
                if(!absent.isEmpty()) throw new IOException("real rows absent from K0: "+absent);
            }
        } catch(Throwable e) { System.err.println("STOP: route comparison: "+e); System.exit(2); }
    }
}
