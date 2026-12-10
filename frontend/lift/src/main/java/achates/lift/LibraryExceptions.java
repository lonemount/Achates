package achates.lift;

/** KS4's class-path query for clients such as the pinned-library closure listing. */
public final class LibraryExceptions {
    private LibraryExceptions() {}

    /** The name is binary, as in an IR throw. No library element means no modeled library exception. */
    public static boolean modeled(ClassPath classPath, String binaryName) throws LiftFailure {
        World world = new World(classPath, true);
        world.index();
        return world.libraryException(World.internal(binaryName));
    }
}
