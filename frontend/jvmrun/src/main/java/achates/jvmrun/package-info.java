/**
 * {@code achates jvm-run}: the JVM side of the differential run (PLAN §6.5, §9.2, D13). A warm worker JVM per
 * classpath content hash runs a static method on the lines of an NDJSON input file and writes one outcome line per
 * input line, in the format of {@code docs/value-format.md}.
 */
package achates.jvmrun;
