package achates.lift;

import java.util.Optional;

/**
 * Method ids, {@code docs/ir-spec.md} 2.2: {@code <class>#<name><descriptor>}. Written from the spec and independent
 * of {@code achates.ir.IrValidator}, which checks the same grammar on the document the lifter writes.
 */
final class MethodIds {
    private MethodIds() {}

    /** A parsed id: {@code className} with dots ({@code p.Outer$Inner}), the method name and its descriptor. */
    record Parsed(String className, String name, String descriptor) {
        String id() {
            return className + "#" + name + descriptor;
        }

        /** The name the class file uses for the class: {@code p/Outer$Inner}. */
        String internalName() {
            return className.replace('.', '/');
        }
    }

    /** The id's parts when it fits 2.2, else empty. */
    static Optional<Parsed> parse(String id) {
        int hash = id.indexOf('#');
        if (hash < 0) {
            return Optional.empty();
        }
        String cls = id.substring(0, hash);
        String rest = id.substring(hash + 1);
        int paren = rest.indexOf('(');
        if (paren < 0) {
            return Optional.empty();
        }
        String name = rest.substring(0, paren);
        String desc = rest.substring(paren);
        if (!validClass(cls, '.') || !validName(name) || !validDescriptor(desc)) {
            return Optional.empty();
        }
        return Optional.of(new Parsed(cls, name, desc));
    }

    private static boolean validName(String name) {
        return name.equals("<init>") || name.equals("<clinit>") || validPart(name);
    }

    /** A class name: non-empty parts between {@code sep}, each a valid part. */
    private static boolean validClass(String s, char sep) {
        if (s.isEmpty()) {
            return false;
        }
        int start = 0;
        for (int i = 0; i <= s.length(); i++) {
            if (i == s.length() || s.charAt(i) == sep) {
                if (!validPart(s.substring(start, i))) {
                    return false;
                }
                start = i + 1;
            }
        }
        return true;
    }

    /**
     * A non-empty string of Unicode scalar values (no lone surrogate) with none of U+0000-U+0020, U+007F and
     * {@code . ; [ / # ( ) < > " \}.
     */
    static boolean validPart(String s) {
        if (s.isEmpty()) {
            return false;
        }
        for (int i = 0; i < s.length(); ) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp >= 0xD800 && cp <= 0xDFFF) {
                return false; // a lone surrogate (a pair comes back as one code point above U+FFFF)
            }
            if (cp <= 0x20 || cp == 0x7f || ".;[/#()<>\"\\".indexOf(cp) >= 0) {
                return false;
            }
        }
        return true;
    }

    /** A method descriptor with 2.2's class names: field types between parentheses, then a field type or {@code V}. */
    private static boolean validDescriptor(String d) {
        if (d.isEmpty() || d.charAt(0) != '(') {
            return false;
        }
        int i = 1;
        while (i < d.length() && d.charAt(i) != ')') {
            i = fieldType(d, i);
            if (i < 0) {
                return false;
            }
        }
        if (i >= d.length()) {
            return false;
        }
        i++; // the ')'
        if (i < d.length() && d.charAt(i) == 'V') {
            return i + 1 == d.length();
        }
        i = fieldType(d, i);
        return i == d.length();
    }

    /** The index after the field type that starts at {@code i}, or -1. */
    private static int fieldType(String d, int i) {
        int dims = 0;
        while (i < d.length() && d.charAt(i) == '[') {
            dims++;
            i++;
        }
        if (dims > 255 || i >= d.length()) {
            return -1;
        }
        char c = d.charAt(i);
        if ("BCDFIJSZ".indexOf(c) >= 0) {
            return i + 1;
        }
        if (c != 'L') {
            return -1;
        }
        int semi = d.indexOf(';', i);
        if (semi < 0 || !validClass(d.substring(i + 1, semi), '/')) {
            return -1;
        }
        return semi + 1;
    }

    /** Byte-wise order of the UTF-8 encodings, which for scalar values is the order of code points. */
    static int compareUtf8(String a, String b) {
        int i = 0;
        int j = 0;
        while (i < a.length() && j < b.length()) {
            int x = a.codePointAt(i);
            int y = b.codePointAt(j);
            if (x != y) {
                return Integer.compare(x, y);
            }
            i += Character.charCount(x);
            j += Character.charCount(y);
        }
        return Integer.compare(a.length() - i, b.length() - j);
    }
}
