import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Step 4's JSON records: selected verdicts and the complete attempt lines, never timings or memo marks. */
public final class MutationAcceptance {
    static SortedMap<String,Map<String,Object>> entries(Path lib,Path file) throws Exception {
        var report=FixtureSelection.read(lib,file);
        if(!"achates-mutation/1".equals(report.get("schema")) || !(report.get("entries") instanceof List<?> entries)) throw new IOException("unknown mutation report: "+file);
        var result=new TreeMap<String,Map<String,Object>>();
        for(Object value:entries) {
            var entry=FixtureSelection.map(value);
            if(!(entry.get("id") instanceof String id) || !(entry.get("status") instanceof String) || !(entry.get("attempts") instanceof List<?>)) throw new IOException("invalid mutation entry: "+entry);
            var compared=new LinkedHashMap<String,Object>(); compared.put("status",entry.get("status")); compared.put("attempts",entry.get("attempts"));
            if(result.put(id,Collections.unmodifiableMap(compared))!=null) throw new IOException("duplicate mutation entry: "+id);
        }
        return Collections.unmodifiableSortedMap(result);
    }
    static void caught(Path lib,Path file,Set<String> expected) throws Exception {
        var entries=entries(lib,file);
        if(!entries.keySet().equals(expected) || entries.isEmpty()) throw new IOException("acceptance report's selected IDs differ: "+entries.keySet()+" expected "+expected);
        for(var entry:entries.entrySet()) if(!entry.getValue().get("status").equals("caught")) throw new IOException("acceptance entry was not caught: "+entry);
        System.out.println("acceptance report: "+entries.size()+" caught");
    }
    static boolean clean(Map<String,Object> entry) throws IOException {
        if(entry==null || "harness error".equals(entry.get("status"))) return false;
        for(Object value:(List<?>)entry.get("attempts")) {
            var attempt=FixtureSelection.map(value);
            Object exit=attempt.get("exit"),detection=attempt.get("detection");
            if(!(exit instanceof Number n) || n.longValue()!=0 && n.longValue()!=1 || !Set.of("","oracle").contains(detection)) return false;
        }
        return true;
    }
    static void compare(SortedMap<String,Map<String,Object>> left,SortedMap<String,Map<String,Object>> right,boolean rerun) throws IOException {
        if(left.isEmpty()) throw new IOException("jobs comparison has no entries");
        if(left.equals(right)) return;
        var ids=new TreeSet<>(left.keySet()); ids.addAll(right.keySet());
        if(!rerun) for(String id:ids) if(!Objects.equals(left.get(id),right.get(id)) && (!clean(left.get(id)) || !clean(right.get(id))))
            throw new KSteps.Inconclusive("jobs comparison differs at an unclean attempt: "+id+"; run both lines again once, compare with --rerun");
        throw new IOException((rerun ? "rerun: " : "")+"jobs 2 and jobs 1 verdicts/attempt lines differ: "+left+" / "+right);
    }
    public static void main(String[] args) {
        try {
            boolean rerun=args.length==4 && args[3].equals("--rerun");
            if(args.length!=3 && !rerun) throw new IOException("jobs comparison takes install lib and the two JSON reports, optional --rerun");
            var left=entries(Path.of(args[0]),Path.of(args[1])); var right=entries(Path.of(args[0]),Path.of(args[2]));
            compare(left,right,rerun);
            System.out.println("jobs 2 versus jobs 1: "+left.size()+" verdicts and all attempt lines equal");
        } catch(KSteps.Inconclusive e) { System.err.println("INCONCLUSIVE: mutation acceptance: "+e.getMessage()); System.exit(2);
        } catch(Throwable e) { System.err.println("STOP: mutation acceptance: "+e); System.exit(2); }
    }
}
