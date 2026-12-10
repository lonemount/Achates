import java.nio.file.*;
public class Variants {
    static String once(String source,String before,String after) {
        if(source.indexOf(before)<0 || source.indexOf(before)!=source.lastIndexOf(before)) throw new IllegalArgumentException(before);
        return source.replace(before,after);
    }
    public static void main(String[] args) throws Exception {
        for(String variant:new String[]{"old","after","lower"}) Files.createDirectories(Path.of("build/m6-g7",variant));
        String source=Files.readString(Path.of("mutation/NativeTraceProbe.java"));
        String old=Files.readString(Path.of("tests/fixtures/review/C1-S5-f1/tools/old/descriptorRace.txt"));
        int start=source.indexOf("    static void descriptorRace("),end=source.indexOf("    static long raceTable(");
        Files.writeString(Path.of("build/m6-g7/old/NativeTraceProbe.java"),source.substring(0,start)+old+source.substring(end));
        Files.writeString(Path.of("build/m6-g7/after/NativeTraceProbe.java"),once(source,"                    armed.acquire();","                    armed.acquire();\n                    while(returned.get()<0) Thread.onSpinWait();"));
        source=once(source,"        long fd=open(\"/dev/null\",0), source=replacement, directory=open(\"/proc/self/fd\",65536);","        long lower=open(\"/dev/null\",0);\n        long fd=open(\"/dev/null\",0), source=replacement, directory=open(\"/proc/self/fd\",65536);");
        Files.writeString(Path.of("build/m6-g7/lower/NativeTraceProbe.java"),once(source,"        long taker=-1;","        NativeDomain.close(lower);\n        long taker=-1;"));
    }
}
