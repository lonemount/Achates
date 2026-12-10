package achates.jdkclosure;

import java.io.DataInputStream;
import java.io.EOFException;
import java.io.FileDescriptor;
import java.io.FileOutputStream;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;

/**
 * A child JVM for {@link LinkProcessTest} that speaks {@link LinkChild}'s protocol badly, in the way its first argument says:
 * {@code exit-at-once} (status 7, a line on the standard error, nothing read), {@code no-reply} (reads the entries and one request, ends with
 * status 0), {@code garbage} (a reply that is neither ok nor fail), {@code noise} (lines that are no replies, a reply with the wrong
 * sequence number, then ok), {@code fail-strange} / {@code fail-verify} / {@code fail-escapes} (a failed link with that cause),
 * {@code bad-exit} (ok, then status 3 when the input closes) and {@code hang} (ok, then it does not end when the input closes).
 */
public final class FakeLinkChild {
    private FakeLinkChild() {}

    public static void main(String[] args) throws Exception {
        String mode = args[0];
        if (mode.equals("exit-at-once")) {
            System.err.println("boom");
            System.exit(7);
        }
        PrintStream out = new PrintStream(new FileOutputStream(FileDescriptor.out), false, StandardCharsets.UTF_8);
        DataInputStream in = new DataInputStream(System.in);
        int count = in.readInt();
        for (int i = 0; i < count; i++) {
            in.readUTF();
            in.readNBytes(in.readInt());
        }
        for (long seq = 0; ; seq++) {
            try { in.readUTF(); }
            catch (EOFException closed) {
                if (mode.equals("bad-exit")) System.exit(3);
                if (mode.equals("hang")) Thread.sleep(120_000);
                return;
            }
            String mark = "\u0001" + seq + "\t";
            switch (mode) {
                case "no-reply" -> System.exit(0);
                case "garbage" -> out.print(mark + "maybe\n");
                case "noise" -> out.print("[0.1s][warning][os] a line of the JVM's own\n\u0001999\tok\n\u0001\n" + mark + "ok\n");
                case "fail-strange" -> out.print(mark + "fail\tcould not link\tcom.example.Strange\tits message\n");
                case "fail-verify" -> out.print(mark + "fail\tcould not link\tjava.lang.VerifyError\tbad body\n");
                case "fail-escapes" -> out.print(mark + "fail\ta\\tb\\nc\\\\d\\re\tjava.lang.IllegalAccessError\tx\\ty\n");
                default -> out.print(mark + "ok\n");
            }
            out.flush();
        }
    }
}
