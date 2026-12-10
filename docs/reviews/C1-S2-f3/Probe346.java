import java.nio.file.*;
import java.util.*;

/** C1-S2-f3 probe: graph k of `Nop graphs <count> <seed>` alone, its two documents written out. */
public class Probe346 {
    public static void main(String[] a) throws Exception {
        int k = Integer.parseInt(a[0]); long seed = Long.parseLong(a[1]); Path out = Path.of(a[2]); int maxBlocks = a.length > 3 ? Integer.parseInt(a[3]) : 15;
        long s = seed * 7_919L + k;
        Random r = new Random(s);
        int n = 2 + r.nextInt(k % 4 == 0 ? maxBlocks - 1 : Math.max(1, maxBlocks / 2));
        String internal = "n/G" + k;
        byte[] bytes = Nop.cfg(r, internal, n);
        Map<String, byte[]> classes = Map.of(internal, bytes);
        String id = internal.replace('/', '.') + "#f(II)I";
        Files.createDirectories(out);
        Files.write(out.resolve("G" + k + ".class"), bytes);
        Files.write(out.resolve("G" + k + "-bare.class"), Nop.stripped(classes).get(internal));
        Files.writeString(out.resolve("with-nops.ir.json"), Nop.document(classes, List.of(id), "assembler"));
        Files.writeString(out.resolve("without-nops.ir.json"), Nop.document(Nop.stripped(classes), List.of(id), "assembler"));
        System.out.println("graph " + k + " seed " + s + " blocks " + n + " nops " + Nop.nopCount(classes));
    }
}
