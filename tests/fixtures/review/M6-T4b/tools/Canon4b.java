package review;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.List;

/**
 * M6-T4b reviewer step, check 4: review/M3-R2's reading of section 9 (Canon2, the canonical bytes by the member orders of the text) against
 * the product's writer on every valid document of tools/docs4b.py, which carry M6's forms (a marked record's `sealed` and `permitted` after
 * `fields`, 2.6.1; `test` with `k`, `class`, `arg`, 3.2.4; `narrow` after `value` and before `line`, 3.3). Usage:
 * {@code Canon4b <docs dir> <expect.txt>}: for each line {@code V <doc> valid}, IrWriter.write(IrReader.read(bytes)) must equal
 * Canon2.write(Json2.parse(bytes)), and the written bytes must read back to the same records. Prints ok/FAIL lines and the count.
 */
public final class Canon4b {
    private Canon4b() {}

    public static void main(String[] args) throws Exception {
        Path dir = Path.of(args[0]);
        List<String> lines = Files.readAllLines(Path.of(args[1]), StandardCharsets.UTF_8);
        int fails = 0, n = 0, tests = 0, narrows = 0, marks = 0;
        for (String l : lines) {
            String[] w = l.split(" ");
            if (w.length != 3 || !w[0].equals("V") || !w[2].equals("valid")) continue;
            n++;
            byte[] bytes = Files.readAllBytes(dir.resolve(w[1] + ".ir.json"));
            String text = new String(bytes, StandardCharsets.UTF_8);
            if (text.contains("\"test\"")) tests++;
            if (text.contains("\"narrow\"")) narrows++;
            if (text.contains("\"sealed\"")) marks++;
            Ir.Document doc = IrReader.read(bytes);
            byte[] product = IrWriter.write(doc);
            byte[] canon = Canon2.write(Json2.parse(bytes));
            if (!Arrays.equals(product, canon)) {
                System.out.println("FAIL " + w[1] + ": IrWriter and section 9 (Canon2) differ at byte " + firstDiff(product, canon)
                        + ": product " + around(product, firstDiff(product, canon)) + " / canon " + around(canon, firstDiff(product, canon)));
                fails++;
                continue;
            }
            if (!doc.equals(IrReader.read(product))) { System.out.println("FAIL " + w[1] + ": records differ after a round trip"); fails++; continue; }
            if (!Arrays.equals(product, IrWriter.write(IrReader.read(product)))) { System.out.println("FAIL " + w[1] + ": not stable"); fails++; continue; }
        }
        System.out.println((fails == 0 ? "ok   " : "FAIL ") + n + " valid documents (" + tests + " with a test, " + narrows + " with a narrowing, " + marks
                + " with a marked record): IrWriter and section 9's orders (review/M3-R2's Canon2) agree byte for byte, " + fails + " differ");
        if (fails != 0 || n == 0) System.exit(1);
    }

    static int firstDiff(byte[] a, byte[] b) {
        int i = 0;
        while (i < a.length && i < b.length && a[i] == b[i]) i++;
        return i;
    }

    static String around(byte[] a, int i) {
        int from = Math.max(0, i - 20), to = Math.min(a.length, i + 20);
        return "«" + new String(a, from, to - from, StandardCharsets.UTF_8).replace("\n", "\\n") + "»";
    }
}
