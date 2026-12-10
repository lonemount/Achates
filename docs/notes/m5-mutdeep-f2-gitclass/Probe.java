import java.nio.file.*; import java.util.*;
public final class Probe {
    public static void main(String[] a) throws Exception {
        // a: run-dir co jdk toolchain gradle store own gitdir commondir recorded-result
        Path dir=Path.of(a[0]); Path co=TestReads.real(Path.of(a[1]));
        var model=TestReads.model(dir.resolve("gradle.log")); var modelG=TestReadsG.model(dir.resolve("gradle.log")); var rows=TraceRecord.read(dir.resolve("opens.tsv"));
        Path jdk=TestReads.real(Path.of(a[2])), tc=TestReads.real(Path.of(a[3])), gr=TestReads.real(Path.of(a[4]));
        List<Path> stores=List.of(TestReads.real(Path.of(a[5]))); Path own=TestReads.real(Path.of(a[6]));
        TestReadsG.REPOSITORY.addAll(List.of(co.resolve(".git"),TestReads.real(Path.of(a[7])),TestReads.real(Path.of(a[8]))));
        Set<String> listings=new HashSet<>(); for (var r:rows) if(r.call().startsWith("getdents")) listings.add(r.pid()+"\t"+r.real());
        Map<String,Long> moved=new TreeMap<>(); Set<String> headRed=new TreeSet<>(), newRed=new TreeSet<>();
        Map<String,Long> headCounts=new TreeMap<>(), gCounts=new TreeMap<>(); List<String> gRed=new ArrayList<>(); Set<Long> workers=new TreeSet<>();
        for (var r:rows) {
            if (r.worker()==0) continue; boolean l=listings.contains(r.pid()+"\t"+r.real());
            String h=TestReads.kind(r,model,co,jdk,tc,gr,stores,own,l), g=TestReadsG.kind(r,modelG,co,jdk,tc,gr,stores,own,l);
            headCounts.merge(h,1L,Long::sum); gCounts.merge(g,1L,Long::sum); workers.add(r.worker());
            if (g.startsWith("red-")) gRed.add(g+"\t"+r.pid()+"\t"+r.worker()+"\t"+r.call()+"\t"+r.flags()+"\t"+r.result()+"\t"+r.path().toUri().toASCIIString()+"\t"+r.real().toUri().toASCIIString()+"\t"+r.command());
            String key=r.call()+"\t"+r.flags()+"\t"+(r.result()<0?"refused":"opened")+"\t"+r.real().toUri();
            if (h.startsWith("red-")) headRed.add(h+"\t"+key); if (g.startsWith("red-")) newRed.add(g+"\t"+key);
            if (!h.equals(g)) moved.merge(h+" -> "+g+"\t"+r.pid()+"\t"+key+"\t"+r.command().getFirst(),1L,Long::sum);
        }
        var out=new ArrayList<String>(); out.add("models: test-only 0, gate-only 0");
        gCounts.forEach((k,v)->out.add("T-count\t"+k+"\t"+v)); gRed.forEach(x->out.add("RED\t"+x)); out.add("T: "+workers.size()+" worker roots; "+gRed.size()+" red opens");
        Files.write(dir.resolve("result-gamma1.tsv"),out);
        System.out.println("head red set rows: "+headRed.size()); headRed.forEach(x->System.out.println("  head\t"+x));
        System.out.println("rule red set rows: "+newRed.size()); newRed.forEach(x->System.out.println("  rule\t"+x));
        System.out.println("rows whose class moves: "+moved.values().stream().mapToLong(x->x).sum()); moved.forEach((k,v)->System.out.println("  "+v+"\t"+k));
        var rec=new TreeMap<String,Long>(); for (String line:Files.readAllLines(Path.of(a[9]))) if(line.startsWith("T-count\t")) { var f=line.split("\t"); rec.put(f[1],Long.parseLong(f[2])); }
        rec.remove("refused");
        System.out.println("head counts equal recorded T-counts: "+rec.equals(headCounts)+(rec.equals(headCounts)?"":"  recorded="+rec+" now="+headCounts));
    }
}
