package achates.cli;

import picocli.CommandLine;

/** Entry point of the {@code achates} command. */
public final class Main {
    private Main() {}

    public static void main(String[] args) {
        try {
            achates.verify.JdkImage.recordStore(ImageStoreOptions.store(args));
            achates.verify.JdkImage.checkedTool();
            System.exit(commandLine().execute(args));
        } catch (achates.verify.JdkImage.Failure failure) {
            System.err.println(failure.getMessage().replaceAll("\\R", " "));
            System.exit(2);
        }
    }

    /** The command line builds selected models at parse time; tests run it in process. */
    public static CommandLine commandLine() {
        achates.verify.JdkImage.checkedTool();
        return new LazyCommandLine().setExecutionExceptionHandler((failure, command, parsed) -> {
            for (Throwable cause = failure; cause != null; cause = cause.getCause()) {
                if (cause instanceof achates.verify.JdkImage.Failure) {
                    command.getErr().println(cause.getMessage().replaceAll("\\R", " "));
                    return 2;
                }
            }
            var compile = achates.fixture.Compilers.compileFailure(failure);
            if (compile != null) {
                command.getErr().println(command.getCommandSpec().qualifiedName() + ": " + compile.getMessage());
                return 2;
            }
            var node = NodeFailures.find(failure);
            if (node == null) {
                throw failure; // picocli's default handling of unrelated execution failures
            }
            command.getErr().println(command.getCommandSpec().qualifiedName() + ": " + node.getMessage().replaceAll("\\R", " "));
            return 2;
        });
    }
}
