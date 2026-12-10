import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Twenty-third note, Ч1–Ч3: raw streams are immutable; only the exact block has a reading. */
public final class CodeCacheReading {
    public static final String MESSAGE="CodeCache is full. Compiler has been disabled.";
    static final String TRY="Try increasing the code cache size using -XX:ReservedCodeCacheSize=";
    static final Pattern[] OUT={
        Pattern.compile("\\[([0-9]+\\.[0-9]{3})s\\]\\[warning\\]\\[codecache\\] "+Pattern.quote(MESSAGE)),
        Pattern.compile("\\[([0-9]+\\.[0-9]{3})s\\]\\[warning\\]\\[codecache\\] "+Pattern.quote(TRY)),
        Pattern.compile("CodeCache: size=49152Kb used=[0-9]+Kb max_used=[0-9]+Kb free=[0-9]+Kb"),
        Pattern.compile(" bounds \\[0x[0-9a-fA-F]{16}, 0x[0-9a-fA-F]{16}, 0x[0-9a-fA-F]{16}\\]"),
        Pattern.compile(" total_blobs=[0-9]+, nmethods=[0-9]+, adapters=[0-9]+, full_count=[0-9]+"),
        Pattern.compile("Compilation: disabled \\(not enough contiguous free space left\\), stopped_count=[0-9]+, restarted_count=[0-9]+")
    };
    static final Pattern[] ERR={Pattern.compile(Pattern.quote("OpenJDK 64-Bit Server VM warning: "+MESSAGE)),
        Pattern.compile(Pattern.quote("OpenJDK 64-Bit Server VM warning: "+TRY))};
    public record Reading(Path stdout,Path stderr,boolean filled,Path record,String numbers,String label) {}
    public static final class Failure extends IOException {
        public final boolean red;
        Failure(boolean red,String message,Exception cause) { super(message,cause); this.red=red; }
    }
    record Scan(Path reading,long messages,long blocks,List<String> removed,List<Long> numbers) {}
    record Line(byte[] bytes,boolean whole) {
        String text() { return new String(bytes,0,bytes.length-(whole ? 1 : 0),StandardCharsets.UTF_8); }
    }
    static Line line(InputStream input) throws IOException {
        var bytes=new ByteArrayOutputStream();
        for(int b;(b=input.read())!=-1;) { bytes.write(b); if(b=='\n') return new Line(bytes.toByteArray(),true); }
        return bytes.size()==0 ? null : new Line(bytes.toByteArray(),false);
    }
    static long messages(String text) {
        long count=0; for(int at=0;(at=text.indexOf(MESSAGE,at))>=0;at+=MESSAGE.length()) count++; return count;
    }
    /** One scan, with at most one block's lines buffered; the candidate file preserves all other bytes. */
    static Scan scan(Path raw,Pattern[] patterns) throws IOException {
        Path reading=raw.resolveSibling(raw.getFileName()+".reading");
        long messages=0,blocks=0,number=0; var window=new ArrayDeque<Line>();
        var removed=new ArrayList<String>(); var numbers=new ArrayList<Long>();
        try(var input=new BufferedInputStream(Files.newInputStream(raw)); var output=new BufferedOutputStream(Files.newOutputStream(reading))) {
            for(Line next;(next=line(input))!=null;) {
                number++; messages+=messages(next.text()); window.addLast(next);
                if(window.size()<patterns.length) continue;
                var block=window.toArray(Line[]::new); boolean match=true;
                for(int i=0;i<patterns.length;i++) match&=block[i].whole && patterns[i].matcher(block[i].text()).matches();
                if(match && patterns==OUT) {
                    var first=OUT[0].matcher(block[0].text()); var second=OUT[1].matcher(block[1].text());
                    first.matches(); second.matches(); match=first.group(1).equals(second.group(1));
                }
                if(match) {
                    blocks++;
                    if(blocks==1) for(int i=0;i<block.length;i++) { removed.add(block[i].text()); numbers.add(number-block.length+1+i); }
                    window.clear();
                } else output.write(window.removeFirst().bytes);
            }
            for(Line rest:window) output.write(rest.bytes);
        }
        return new Scan(reading,messages,blocks,List.copyOf(removed),List.copyOf(numbers));
    }
    public static Reading read(String label,Path stdout,Path stderr) throws IOException {
        Scan out=scan(stdout,OUT),err=scan(stderr,ERR);
        boolean filled=out.messages>0 || err.messages>0;
        boolean strip=out.blocks==1 && out.messages==1;
        boolean pair=strip && err.blocks==1;
        if(!strip) Files.delete(out.reading); if(!pair) Files.delete(err.reading);
        Path record=stdout.resolveSibling("fill");
        String numbers="stdout="+(strip ? out.numbers : List.of())+" stderr="+(pair ? err.numbers : List.of());
        if(filled) {
            var lines=new ArrayList<String>(); lines.add("code-cache-fill\t"+label+"\t"+numbers);
            lines.add("messages\tstdout="+out.messages+"\tstderr="+err.messages);
            if(strip) for(int i=0;i<out.removed.size();i++) lines.add("stdout\t"+out.numbers.get(i)+"\t"+out.removed.get(i));
            if(pair) for(int i=0;i<err.removed.size();i++) lines.add("stderr\t"+err.numbers.get(i)+"\t"+err.removed.get(i));
            Files.write(record,lines); System.out.println(lines.getFirst()+"\trecord="+record);
        }
        return new Reading(strip ? out.reading : stdout,pair ? err.reading : stderr,filled,record,numbers,label);
    }
    public static void failure(String label,boolean rerun,Exception cause,Reading... sides) throws IOException {
        var filled=new ArrayList<String>();
        for(Reading side:sides) if(side!=null && side.filled) filled.add(side.label+" "+side.record+" "+side.numbers);
        if(!filled.isEmpty()) throw new Failure(rerun,"code cache filled: "+label+"; side(s) "+filled+"; did not pass: "+cause.getMessage()
                +(rerun ? "; Blockers: C1-codecache, second occurrence" : ""),cause);
    }
    public static long count(Path log) throws IOException {
        long count=0;
        try(var input=Files.newBufferedReader(log)) { for(String line;(line=input.readLine())!=null;) count+=messages(line); }
        return count;
    }
}
