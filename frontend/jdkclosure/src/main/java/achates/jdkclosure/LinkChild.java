package achates.jdkclosure;

import java.io.BufferedInputStream;
import java.io.DataInputStream;
import java.io.EOFException;
import java.io.FileDescriptor;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;

/**
 * F4 (M6-T2d-f1, round 5): the main class of the JVM that links the jar's classes, for {@link LinkProcess}.
 *
 * <p>The pinned JVM's run of the program is a main class on a class path with the tool's permitted arguments. A link in the renderer's own
 * JVM stands for that run only as far as the renderer's configuration is the program's, and a renderer's configuration has sources that no
 * reading of its arguments shows (a main jar's manifest: {@code Add-Exports}, {@code Add-Opens}, {@code Launcher-Agent-Class}; a launch
 * hidden by an argfile or by {@code _JAVA_OPTIONS}). So the renderer links nothing itself: this JVM is started by {@link LinkProcess} in the
 * program's run's form, and defines and links the jar's classes exactly as {@link JarLinker} does, in a JVM that has no configuration but
 * the one the parent gave it.
 *
 * <p>The protocol, from the parent's standard input (binary, {@link DataInputStream}): an int, the number of entries, then per entry a UTF
 * name (internal), an int length and the bytes; then any number of requests, each a UTF internal name, until the end of the input (the
 * parent closing it, or dying), which ends this JVM with status 0. Every reply is one line on the standard output that starts with
 * {@link #MARK}: {@code MARK seq TAB ok}, or {@code MARK seq TAB fail TAB message TAB cause-class TAB cause-message}, the fields escaped
 * ({@link #escape}), where {@code message} is the {@link IOException} that {@link JarLinker#link} threw and the cause is its cause, if any.
 * Lines without the mark are not replies (the parent skips them); what this JVM prints itself goes to the standard error.
 */
public final class LinkChild {
    private LinkChild() {}

    static final char MARK = '\u0001';

    public static void main(String[] args) throws Exception {
        // The replies are written to the original standard output; anything else that prints goes to the standard error.
        PrintStream replies = new PrintStream(new FileOutputStream(FileDescriptor.out), false, StandardCharsets.UTF_8);
        System.setOut(System.err);
        DataInputStream in = new DataInputStream(new BufferedInputStream(System.in, 1 << 16));
        Map<String, byte[]> entries = new HashMap<>();
        try {
            int count = in.readInt();
            if (count < 0) throw new IOException("negative entry count " + count);
            for (int i = 0; i < count; i++) {
                String name = in.readUTF();
                int length = in.readInt();
                if (length < 0) throw new IOException("negative length for " + name);
                byte[] bytes = in.readNBytes(length);
                if (bytes.length != length) throw new EOFException("entry " + name + " cut short");
                entries.put(name, bytes);
            }
        } catch (EOFException parentGone) {
            return;
        }
        JarLinker linker = new JarLinker(entries);
        for (long seq = 0; ; seq++) {
            String name;
            try { name = in.readUTF(); }
            catch (EOFException parentClosed) { return; }
            String reply;
            try {
                linker.link(name);
                reply = "ok";
            } catch (IOException stop) {
                reply = fail(stop.getMessage(), stop.getCause());
            } catch (Throwable other) {
                // Anything else is a stop too, never a guess: the parent ends the render.
                reply = fail("pinned JVM cannot derive or link jar class: " + name, other);
            }
            replies.print(MARK + Long.toString(seq) + "\t" + reply + "\n");
            replies.flush();
        }
    }

    private static String fail(String message, Throwable cause) {
        return "fail\t" + escape(String.valueOf(message)) + "\t" + escape(cause == null ? "" : cause.getClass().getName())
                + "\t" + escape(cause == null || cause.getMessage() == null ? "" : cause.getMessage());
    }

    /** Backslash, tab and the two line ends, so that a field is never more than part of one line. */
    static String escape(String field) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < field.length(); i++) {
            char c = field.charAt(i);
            switch (c) {
                case '\\' -> out.append("\\\\");
                case '\t' -> out.append("\\t");
                case '\n' -> out.append("\\n");
                case '\r' -> out.append("\\r");
                default -> out.append(c);
            }
        }
        return out.toString();
    }

    static String unescape(String field) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < field.length(); i++) {
            char c = field.charAt(i);
            if (c != '\\' || i + 1 == field.length()) { out.append(c); continue; }
            char next = field.charAt(++i);
            out.append(switch (next) { case 't' -> '\t'; case 'n' -> '\n'; case 'r' -> '\r'; default -> next; });
        }
        return out.toString();
    }
}
