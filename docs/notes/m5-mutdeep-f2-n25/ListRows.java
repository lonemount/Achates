import java.nio.file.*;
import java.util.*;

/**
 * The twenty-fifth note's sweep. For each line of the acceptance's step 4, its overlay pass's rows
 * (the listing's control and shared rows, by the calls KPass.listing makes), the lines KPass.seed
 * selects (by its own rule over mutation/gate-suite-lines.tsv), and, for each selected line, every
 * place in its words that a pass row writes with --out, with that row. Reads the checkout only.
 */
public final class ListRows {
    static String value(List<String> words,String key,String fallback) { int at=words.indexOf(key); return at<0 ? fallback : words.get(at+1); }
    public static void main(String[] args) throws Exception {
        Path repo=Path.of(args[0]);
        String[][] lines={
            {"runtime","quick","rt-ishl-mask6,rt-ishl-nomask,rt-ishl-mask4"},
            {"structure,own","quick","ir-break-outer,own-off-alias-store-params-borrowed"},
            {"lift","quick","lift-icmp-operands-swapped,lift-iushr-as-ishr"},
            {"runtime,structure,lift","deep","rt-ishl-mask6,ir-swap-arms,lift-icmp-operands-swapped"}};
        List<List<String>> gate=RunCatalog.gateSuiteDeclaration(repo.resolve("mutation/gate-suite-lines.tsv"));
        for(String[] line:lines) {
            RunCatalog.root=repo; RunCatalog.tier=line[1]; RunCatalog.withWaiting=false; RunCatalog.caseOps.clear();
            try(var files=Files.list(repo.resolve("conformance/cases"))) {
                files.map(f -> f.getFileName().toString()).filter(n -> n.endsWith(".case")).sorted().forEach(n -> RunCatalog.caseOps.add(n.substring(0,n.length()-5)));
            }
            var selected=RunCatalog.select(RunCatalog.parse(Files.readString(repo.resolve("mutation/catalog.toml"))),line[0],line[2]);
            var rows=RunCatalog.listedRunCommands(selected).stream().filter(c -> Set.of("control","shared").contains(c.role())).toList();
            System.out.println("== --targets "+line[0]+" --tier "+line[1]+" --only "+line[2]);
            for(int i=0;i<rows.size();i++) System.out.println("  row "+i+"\t"+rows.get(i).role()+"\t"+rows.get(i).suite()+"\t"+String.join(" ",rows.get(i).words()));
            int seeds=0;
            for(var row:rows) {
                if(!row.role().equals("control") || !(row.suite().startsWith("diff:") || row.suite().equals("diff"))) continue;
                String profile=value(row.words(),"--profile","quick");
                boolean whole=gate.stream().anyMatch(w -> w.getFirst().equals("diff") && !w.contains("--affected") && profile.equals(value(w,"--profile","quick")));
                if(whole) { System.out.println("  not seeded\t"+row.suite()+"\ta whole-tree gate line runs --profile "+profile); continue; }
                seeds++;
                System.out.println("  seeded\t"+row.suite()+"\tno whole-tree gate line runs --profile "+profile);
                for(String word:new LinkedHashSet<>(row.words())) {
                    if(!word.startsWith("<")) continue;
                    for(int i=0;i<rows.size();i++) {
                        var made=rows.get(i).words(); int out=made.indexOf("--out");
                        if(out>=0 && made.get(out+1).equals(word)) System.out.println("  seed reads\t"+word+"\twritten by row "+i+" ("+rows.get(i).role()+" "+rows.get(i).suite()+"), which the pass runs after the seed");
                    }
                }
            }
            System.out.println("  seeds\t"+seeds);
        }
    }
}
