package achates.ir;

import java.util.List;

/** A document that is not valid: carries every violation found. */
public final class IrException extends Exception {
    private static final long serialVersionUID = 1L;

    private final transient List<IrError> errors;

    public IrException(List<IrError> errors) {
        super(errors.isEmpty() ? "invalid document" : errors.get(0).toString() + (errors.size() > 1 ? " (and " + (errors.size() - 1) + " more)" : ""));
        this.errors = List.copyOf(errors);
    }

    public List<IrError> errors() {
        return errors;
    }
}
