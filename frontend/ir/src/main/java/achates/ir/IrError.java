package achates.ir;

/**
 * One violation of {@code docs/ir-spec.md} section 10. The text form is
 * {@code <rule> <method id, or - for the document> <JSON pointer>: <message>}; tests match on the rule.
 */
public record IrError(String rule, String method, String pointer, String message) {
    @Override
    public String toString() {
        return rule + " " + method + " " + (pointer.isEmpty() ? "(root)" : pointer) + ": " + message;
    }
}
