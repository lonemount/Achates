package achates.lift;

import java.lang.reflect.Array;
import java.net.URI;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeMap;
import java.util.zip.ZipFile;
import org.objectweb.asm.AnnotationVisitor;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.FieldVisitor;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.RecordComponentVisitor;
import org.objectweb.asm.TypePath;

/**
 * CF5 on record (docs/notes/m5-t2-f1.md): a measurement, not a check. Every class file of a corpus goes through the
 * production reader (CF1 to CF5, ClassFiles.reader); a class file it accepts is then read by ASM with a visitor that
 * counts the deepest element value, as ASM reports it (a count independent of CF5's walk). Depth as CF5 says: a value of
 * an annotation's pairs, or an AnnotationDefault's value, is 1; a member of an array, or a value of a nested annotation's
 * pairs, one deeper. ASM gives a non-empty array of one primitive tag as one visit(name, primitive[]): its members count
 * one deeper. Compiled into scratch in package achates.lift, as ReaderInventory (docs/notes/m5-t1-f2-reader.md).
 *
 * Usage: {@code Nesting <corpus> <jar|dir|jrt>...}
 */
public final class Nesting {
    private static int classes;
    private static int failures;
    private static int nesting;
    private static int asmFailures;
    private static int withValues;
    private static int deepest;
    private static final List<String> atDeepest = new ArrayList<>();
    private static final TreeMap<Integer, Integer> histogram = new TreeMap<>();
    private static final List<String> messages = new ArrayList<>();

    public static void main(String[] args) throws Exception {
        for (int i = 1; i < args.length; i++) {
            String arg = args[i];
            if (arg.equals("jrt")) {
                Path modules = FileSystems.getFileSystem(URI.create("jrt:/")).getPath("/modules");
                tree(modules, "jrt:");
            } else if (Files.isDirectory(Path.of(arg))) {
                tree(Path.of(arg), arg + "/");
            } else {
                try (var zip = new ZipFile(arg)) {
                    for (var entry : zip.stream().filter(e -> !e.isDirectory() && e.getName().endsWith(".class"))
                            .sorted((a, b) -> a.getName().compareTo(b.getName())).toList()) {
                        try (var in = zip.getInputStream(entry)) {
                            one(arg + "!" + entry.getName(), in.readAllBytes());
                        }
                    }
                }
            }
        }
        System.out.println("corpus " + args[0] + ": " + classes + " class files; " + failures + " reader failures ("
                + nesting + " of CF5); " + asmFailures + " ASM failures after the reader; " + withValues
                + " with an element value");
        System.out.println("deepest element value: " + deepest + " (" + atDeepest.size() + " class files"
                + (atDeepest.isEmpty() ? "" : ", first " + atDeepest.get(0)) + ")");
        System.out.println("class files by their deepest value: " + histogram);
        for (String m : messages) { System.out.println("  " + m); }
    }

    private static void tree(Path root, String prefix) throws Exception {
        try (var files = Files.walk(root)) {
            for (Path file : files.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
                one(prefix + root.relativize(file), Files.readAllBytes(file));
            }
        }
    }

    private static void one(String name, byte[] bytes) {
        classes++;
        try {
            ClassFiles.reader(name, bytes);
        } catch (LiftFailure failure) {
            failures++;
            if (ClassFiles.runStop(failure)) { nesting++; }
            if (messages.size() < 20) { messages.add("reader: " + name + ": " + failure.getMessage()); }
            return;
        }
        int[] max = {0};
        try {
            new ClassReader(bytes).accept(new Classes(max), ClassReader.SKIP_FRAMES);
        } catch (RuntimeException failure) {
            asmFailures++;
            if (messages.size() < 20) { messages.add("asm: " + name + ": " + failure); }
            return;
        }
        int d = max[0];
        if (d > 0) { withValues++; }
        histogram.merge(d, 1, Integer::sum);
        if (d > deepest) { deepest = d; atDeepest.clear(); }
        if (d == deepest && d > 0) { atDeepest.add(name); }
    }

    private static final class Values extends AnnotationVisitor {
        private final int level;
        private final int[] max;

        Values(int level, int[] max) { super(Opcodes.ASM9); this.level = level; this.max = max; }

        private void at(int depth) { max[0] = Math.max(max[0], depth); }

        @Override public void visit(String name, Object value) {
            at(level);
            if (value.getClass().isArray() && Array.getLength(value) > 0) { at(level + 1); }
        }
        @Override public void visitEnum(String name, String descriptor, String value) { at(level); }
        @Override public AnnotationVisitor visitAnnotation(String name, String descriptor) { at(level); return new Values(level + 1, max); }
        @Override public AnnotationVisitor visitArray(String name) { at(level); return new Values(level + 1, max); }
    }

    private static final class Classes extends ClassVisitor {
        private final int[] max;

        Classes(int[] max) { super(Opcodes.ASM9); this.max = max; }

        private AnnotationVisitor top() { return new Values(1, max); }

        @Override public AnnotationVisitor visitAnnotation(String d, boolean v) { return top(); }
        @Override public AnnotationVisitor visitTypeAnnotation(int r, TypePath p, String d, boolean v) { return top(); }
        @Override public RecordComponentVisitor visitRecordComponent(String n, String d, String s) {
            return new RecordComponentVisitor(Opcodes.ASM9) {
                @Override public AnnotationVisitor visitAnnotation(String d, boolean v) { return top(); }
                @Override public AnnotationVisitor visitTypeAnnotation(int r, TypePath p, String d, boolean v) { return top(); }
            };
        }
        @Override public FieldVisitor visitField(int a, String n, String d, String s, Object v) {
            return new FieldVisitor(Opcodes.ASM9) {
                @Override public AnnotationVisitor visitAnnotation(String d, boolean v) { return top(); }
                @Override public AnnotationVisitor visitTypeAnnotation(int r, TypePath p, String d, boolean v) { return top(); }
            };
        }
        @Override public MethodVisitor visitMethod(int a, String n, String d, String s, String[] e) {
            return new MethodVisitor(Opcodes.ASM9) {
                @Override public AnnotationVisitor visitAnnotationDefault() { return top(); }
                @Override public AnnotationVisitor visitAnnotation(String d, boolean v) { return top(); }
                @Override public AnnotationVisitor visitTypeAnnotation(int r, TypePath p, String d, boolean v) { return top(); }
                @Override public AnnotationVisitor visitParameterAnnotation(int i, String d, boolean v) { return top(); }
                @Override public AnnotationVisitor visitInsnAnnotation(int r, TypePath p, String d, boolean v) { return top(); }
                @Override public AnnotationVisitor visitTryCatchAnnotation(int r, TypePath p, String d, boolean v) { return top(); }
                @Override public AnnotationVisitor visitLocalVariableAnnotation(int r, TypePath p, Label[] s, Label[] e, int[] i,
                        String d, boolean v) { return top(); }
            };
        }
    }
}
