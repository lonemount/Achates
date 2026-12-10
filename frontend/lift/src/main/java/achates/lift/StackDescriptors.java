package achates.lift;

/**
 * JVMS 4.3 descriptor syntax for stack effects, independent of the narrower method-id names of docs/ir-spec.md 2.2.
 * This asks no type, access or linking question: section 7's rows and step-3 verification supply those verdicts.
 */
final class StackDescriptors {
    private StackDescriptors() {}

    /** Field types between parentheses followed by a field type or V (JVMS 4.3.3). */
    static boolean method(String d) {
        if (d.isEmpty() || d.charAt(0) != '(') { return false; }
        int i = 1;
        while (i < d.length() && d.charAt(i) != ')') {
            i = fieldEnd(d, i);
            if (i < 0) { return false; }
        }
        if (i >= d.length()) { return false; }
        i++;
        if (i < d.length() && d.charAt(i) == 'V') { return i + 1 == d.length(); }
        return fieldEnd(d, i) == d.length();
    }

    /** Exactly one field type (JVMS 4.3.2). */
    static boolean field(String d) {
        return fieldEnd(d, 0) == d.length();
    }

    private static int fieldEnd(String d, int i) {
        int dims = 0;
        while (i < d.length() && d.charAt(i) == '[') {
            dims++;
            i++;
        }
        if (dims > 255 || i >= d.length()) { return -1; }
        char c = d.charAt(i++);
        if ("BCDFIJSZ".indexOf(c) >= 0) { return i; }
        if (c != 'L') { return -1; }
        // 4.2.1: slash-separated nonempty unqualified names. 4.2.2 excludes only . ; [ / within each name;
        // spaces, angle brackets, parentheses and the rest of the Unicode codespace remain permitted.
        int start = i;
        while (i < d.length()) {
            c = d.charAt(i);
            if (c == ';') { return i > start ? i + 1 : -1; }
            if (c == '.' || c == '[') { return -1; }
            if (c == '/') {
                if (i == start) { return -1; }
                start = i + 1;
            }
            i++;
        }
        return -1;
    }
}
