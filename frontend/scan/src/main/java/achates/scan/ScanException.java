package achates.scan;

/** A scan report that cannot be read: not JSON, or not {@code achates-scan/0.2} as {@code docs/scan.md} defines it. */
public final class ScanException extends Exception {
    private static final long serialVersionUID = 1L;

    public ScanException(String message) {
        super(message);
    }
}
