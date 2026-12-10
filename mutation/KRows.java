import java.io.*;
import java.util.*;
import java.util.regex.*;

/** C12: report columns by their header names; times and kept/run marks are records only. */
public final class KRows {
    static final List<String> METHOD=List.of("result","rows","mismatch","timeouts","not run","stop fail","jvm ms","model ms","method (unit)");
    static final List<String> UNIT=List.of("methods","pass","rows","mismatch","timeouts","not run","stop fail","jvm ms","model ms","unit");
    static final List<String> CONF=List.of("operation","result","rows","mismatch","timeouts","not run","stop fail","jvm ms","model ms");
    static final Set<String> TIMES=Set.of("jvm ms","model ms");
    static final Pattern DIFF_TOTAL=Pattern.compile("(\\d+) method\\(s\\) in (\\d+) unit\\(s\\): (\\d+) pass, (\\d+) fail, (\\d+) not modeled, (\\d+) error\\(s\\); (\\d+) row\\(s\\), (\\d+) mismatch\\(es\\); (\\d+) memoized");
    static final Pattern CONF_TOTAL=Pattern.compile("(\\d+) operation\\(s\\) run, (\\d+) failed");
    static final Pattern EVIDENCE_RESULTS=Pattern.compile("evidence results: (\\d+) equal to tests/fixtures/expected/evidence, (\\d+) differ or are stale or missing, (\\d+) missing \\(a fixture of M\\d+, listed\\)");
    static final Pattern EVIDENCE_TOTAL=Pattern.compile("evidence: (\\d+) method\\(s\\) judged, (\\d+) pass, (\\d+) pending, (\\d+) fail, milestone M\\d+, (\\d+) differential result\\(s\\) read");
    static final Pattern DIFF_DETAILS=Pattern.compile("(\\d+) JVM timeout\\(s\\), (\\d+) model timeout\\(s\\), (\\d+) crash\\(es\\); (\\d+) model row\\(s\\) not run; (\\d+) failure\\(s\\) stopped batches");
    static final Pattern CONF_DETAILS=Pattern.compile("(\\d+) JVM timeout\\(s\\), (\\d+) model timeout\\(s\\), (\\d+) crash\\(es\\); (\\d+) JVM row\\(s\\) not run, (\\d+) model row\\(s\\) not run; (\\d+) JVM failure\\(s\\), (\\d+) model failure\\(s\\) stopped batches");
    public record Report(SortedMap<String,String> rows,List<String> totals,boolean passed,long limits,long crashes) {}
    static String normal(String text) { return text.replaceAll(" +"," ").replaceFirst("^ ","").replaceFirst(" $",""); }
    static long number(String text) throws IOException {
        if(!text.matches("[0-9]+")) throw new IOException("non-decimal report count: "+text);
        try { return Long.parseLong(text); } catch(NumberFormatException e) { throw new IOException("report count overflows",e); }
    }
    static long n(Matcher matcher,int group) throws IOException { return number(matcher.group(group)); }
    static void put(Map<String,String> rows,String name,String value) throws IOException {
        if(rows.putIfAbsent(name,value)!=null) throw new IOException("duplicate report name: "+name);
    }
    public static Report read(String kind,String text) throws IOException {
        return read(kind,new BufferedReader(new StringReader(text)));
    }
    public static Report read(String kind,BufferedReader input) throws IOException {
        if(kind.equals("evidence")) return evidence(input);
        if(!Set.of("diff","conformance").contains(kind)) throw new IOException("unknown report kind: "+kind);
        var rows=new TreeMap<String,String>(); var totals=new ArrayList<String>();
        List<String> columns=null; boolean title=false,ended=false,details=false,passed=true,closed=false;
        long count=0,memo=0,limits=0,crashes=0,unitRows=0;
        for(String raw;(raw=input.readLine())!=null;) {
            String line=normal(raw);
            if(raw.startsWith("mutation-close\t")) {
                if(!ended || closed || raw.split("\t",-1).length!=9) throw new IOException("misplaced or malformed mutation close");
                closed=true; continue;
            }
            if(closed) throw new IOException("report continues after mutation close");
            if(line.matches(Pattern.quote(kind)+", profile [A-Za-z0-9_-]+")) {
                if(title || columns!=null || ended) throw new IOException("duplicate or misplaced report title");
                title=true; continue;
            }
            List<String> header=null;
            for(var form:kind.equals("diff") ? List.of(METHOD,UNIT) : List.of(CONF)) if(line.equals(String.join(" ",form))) header=form;
            if(header!=null) {
                if(!title || columns!=null || ended) throw new IOException("duplicate or misplaced report header");
                columns=header; continue;
            }
            Matcher summary=(kind.equals("diff") ? DIFF_TOTAL : CONF_TOTAL).matcher(line);
            if(summary.matches()) {
                if(columns==null || ended) throw new IOException("duplicate or misplaced report totals");
                ended=true;
                if(count!=n(summary,1)) throw new IOException("report row count differs from total");
                if(kind.equals("diff")) {
                    if(columns.equals(UNIT) && unitRows!=n(summary,2)) throw new IOException("unit row count differs from total");
                    if(columns.equals(METHOD) && memo!=n(summary,9)) throw new IOException("memoized count differs from rows");
                    passed&=n(summary,4)==0 && n(summary,5)==0 && n(summary,6)==0;
                    totals.add(line.replaceFirst("; [0-9]+ memoized$",""));
                } else { passed&=n(summary,2)==0; totals.add(line); }
                continue;
            }
            Matcher detail=(kind.equals("diff") ? DIFF_DETAILS : CONF_DETAILS).matcher(line);
            if(detail.matches()) {
                if(!ended || details) throw new IOException("duplicate or misplaced detailed totals");
                details=true; limits=Math.max(limits,Math.addExact(n(detail,1),n(detail,2))); crashes=n(detail,3); totals.add(line); continue;
            }
            if(columns==null || ended) throw new IOException("unexpected report line: "+raw);
            // Only headers and totals are whitespace-normalized. A name's blanks
            // are its bytes, as in keys_rows, including in the last column.
            String row=raw.replaceFirst("^ +","").replaceFirst(" +$","");
            boolean kept=row.endsWith(" (memoized)"); if(kept) row=row.substring(0,row.length()-11);
            List<String> form=columns;
            boolean methodDetail=columns.equals(UNIT) && row.matches("(pass|fail|error|not-modeled) .* \\([^()]+\\)");
            if(methodDetail) form=METHOD;
            String[] fields=row.split(" +",form.size());
            if(fields.length!=form.size()) throw new IOException("report row has wrong number of columns: "+raw);
            Map<String,String> values=new LinkedHashMap<>();
            for(int i=0;i<fields.length;i++) values.put(form.get(i),fields[i]);
            String name=values.getOrDefault("method (unit)",values.getOrDefault("operation",values.get("unit")));
            if(name==null || name.isBlank() || form.equals(METHOD) && !name.matches(".+ \\([^()]+\\)")) throw new IOException("invalid report name: "+raw);
            String status=values.get("result");
            if(status!=null && !Set.of("pass","fail","error","not-modeled").contains(status)) throw new IOException("unknown report result: "+status);
            StringBuilder value=new StringBuilder();
            for(String column:form) {
                if(Set.of("method (unit)","operation","unit").contains(column)) continue;
                if(!column.equals("result")) number(values.get(column));
                if(TIMES.contains(column)) continue;
                if(!value.isEmpty()) value.append('\t'); value.append(column).append('=').append(values.get(column));
            }
            put(rows,(methodDetail ? "detail:" : "")+name,value.toString());
            passed&=status==null ? number(values.get("methods"))==number(values.get("pass")) : status.equals("pass");
            passed&=number(values.get("mismatch"))==0;
            if(!methodDetail) { count=Math.addExact(count,form.equals(UNIT) ? number(values.get("methods")) : 1); unitRows++; if(kept) memo++; }
            limits=Math.addExact(limits,number(values.get("timeouts")));
        }
        if(!title || columns==null || !ended || !details) throw new IOException("incomplete report");
        return new Report(Collections.unmodifiableSortedMap(rows),List.copyOf(totals),passed,limits,crashes);
    }
    static Report evidence(BufferedReader input) throws IOException {
        var totals=new ArrayList<String>(); boolean results=false,judged=false,passed=true;
        for(String line;(line=input.readLine())!=null;) {
            Matcher a=EVIDENCE_RESULTS.matcher(line),b=EVIDENCE_TOTAL.matcher(line);
            if(a.matches()) {
                if(results) throw new IOException("duplicate evidence results summary");
                results=true; passed&=n(a,2)==0; totals.add(line);
            } else if(b.matches()) {
                if(judged || !results) throw new IOException("duplicate or misplaced evidence judgement summary");
                judged=true; passed&=n(b,4)==0; totals.add(line);
            } else if(line.startsWith("evidence results:") || line.startsWith("evidence:")) throw new IOException("unknown evidence summary: "+line);
        }
        if(!results || !judged) throw new IOException("missing evidence summaries");
        return new Report(Collections.unmodifiableSortedMap(new TreeMap<>()),List.copyOf(totals),passed,0,0);
    }
}
