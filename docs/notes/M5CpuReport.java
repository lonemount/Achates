import java.nio.file.*;
import java.util.*;
import java.util.regex.Pattern;

/** Weight retrospective key comparisons by completed recorded step CPU, never wall time. */
class M5CpuReport {
    record Cost(double raw, double judged) {}
    static final Pattern row = Pattern.compile("review fixtures: (\\S+)\\s+ok\\s+\\S+\\s+\\S+\\s+([0-9.]+)(?:\\s+\\S+\\s+([0-9.]+))?.*");
    static String section(String file, String heading) throws Exception {
        String text=Files.readString(Path.of(file));
        int start=text.indexOf(heading); if(start<0) throw new IllegalArgumentException(heading);
        int end=text.indexOf("\n## ",start+heading.length());
        return text.substring(start,end<0 ? text.length() : end);
    }
    static Map<String,Cost> parse(String text) {
        Map<String,Cost> costs=new TreeMap<>();
        for(String line:text.split("\n")) {
            var match=row.matcher(line);
            if(match.matches()) costs.put(match.group(1),new Cost(Double.parseDouble(match.group(2)),
                    Double.parseDouble(match.group(3)==null ? match.group(2) : match.group(3))));
        }
        return costs;
    }
    static Map<String,Map<String,Cost>> historical() throws Exception {
        Map<String,Map<String,Cost>> result=new HashMap<>();
        String runs="docs/runs/M5.md";
        result.put("2c801c86",parse(section(runs,"## M5-diffmemo round 2 —")));
        result.put("bd5c2ff6",parse(section(runs,"## M5-T9 —")));
        result.put("48453c40",parse(section(runs,"## M5-T2d — round-3 repair")));
        result.put("e48f4c31",parse(section(runs,"## M5-t0warm repair, round 3")));
        result.put("134af487",parse(section(runs,"## M5-T2d step 2 —")));
        result.put("76f18d98",parse(Files.readString(Path.of("docs/reviews/M5-T1-f2.md"))));
        result.put("4119f1f3",parse(Files.readString(Path.of("docs/notes/m5-t10-data/m5-t3-merge-gate.table"))));
        result.put("1944fcec",parse(section(runs,"## M5-F3a gate and final provenance refinement")));
        result.put("c6e77bce",parse(section(runs,"## 2026-10-09 · M5-T8 completion after the CPU-budget merge")));
        return result;
    }
    public static void main(String[] args) throws Exception {
        boolean related=args[1].equals("historical");
        Map<String,Cost> reference=related ? Map.of() : parse(Files.readString(Path.of(args[1])));
        Map<String,Map<String,Cost>> history=related ? historical() : Map.of();
        Path out=Path.of(args[2]); Files.createDirectories(out);
        List<String> details=new ArrayList<>(List.of("merge\tset\tstep_CPU\tstep_judged\ttrace_usable\tR4_moves"));
        Map<String,double[]> sums=new LinkedHashMap<>();
        for(String line:Files.readAllLines(Path.of(args[0])).stream().skip(1).toList()) {
            String[] fields=line.split("\t");
            Cost cost=(related ? history.get(fields[0].substring(0,8)) : reference).get(fields[1]);
            var sum=sums.computeIfAbsent(fields[0],k -> new double[8]);
            details.add(String.join("\t",fields[0],fields[1],cost==null ? "?" : ""+cost.raw(),
                    cost==null ? "?" : ""+cost.judged(),fields[2],fields[7]));
            if(cost==null) {sum[7]++; continue;}
            sum[0]+=cost.raw(); sum[1]+=cost.judged();
            if(Boolean.parseBoolean(fields[7])) {sum[2]+=cost.raw(); sum[3]+=cost.judged();}
            else if(!Boolean.parseBoolean(fields[2])) sum[6]+=cost.raw();
            else {sum[4]+=cost.raw(); sum[5]+=cost.judged();}
        }
        List<String> summary=new ArrayList<>(List.of("merge\tinstall_key_CPU\tinstall_key_judged\tR4_moves_CPU\tR4_moves_judged\tspared_CPU\tspared_judged\tunknown_trace_CPU\tsets_without_step_CPU"));
        for(var entry:sums.entrySet()) {
            List<String> fields=new ArrayList<>(List.of(entry.getKey()));
            for(double n:entry.getValue()) fields.add(String.format(Locale.ROOT,"%.1f",n));
            summary.add(String.join("\t",fields));
        }
        Files.write(out.resolve("cpu-by-set.tsv"),details);
        Files.write(out.resolve("cpu-summary.tsv"),summary);
    }
}
