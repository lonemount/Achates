package achates.jdkclosure;

/** A JVM method's three exact parts; owner uses internal names. */
public record MethodId(String owner, String name, String descriptor) implements Comparable<MethodId> {
    public String signature() { return name + descriptor; }
    @Override public String toString() { return owner + "#" + signature(); }
    @Override public int compareTo(MethodId other) { return toString().compareTo(other.toString()); }
}
