package achates.jvmrun;

/** The harness could not run a method at all: a bad method id, a missing class or method, a worker that died. */
public final class JvmRunException extends Exception {
  private static final long serialVersionUID = 1L;

  public JvmRunException(String message) {
    super(message);
  }

  public JvmRunException(String message, Throwable cause) {
    super(message, cause);
  }
}
