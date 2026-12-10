# The heap-shape monitor (M3-T5)

PLAN §9.2, check 3; `docs/promise/same-behavior.md` 3.1, item 4; `docs/testing.md` section 2.2. Code: `frontend/jvmrun/.../HeapMonitor.java`; the worker's verb `check`; `JvmRunner.run(..., heapCheck)`; `Sides.Real` (always on); `Diff` (a violation fails the row).

## What it judges
After each call (a throw too; not after `stack-overflow` or `out-of-memory`, which are outside the verified domain), over the arguments as handed to the method, the returned reference and the statics:
1. **Forest.** The arrays below each argument and below the result are trees (an array reached twice, by two paths or a cycle, is a finding) and no array is in two footprints. `void f(int[][] a, int[][] b) { a[0] = b[0]; }` is the M3 form of PLAN's `a.arr = b.arr`.
2. **Statics.** An array of an entry footprint, a final footprint or the result that is reachable from a static after the call and was not before.
3. **Fresh result.** An array of the result that was reachable at entry from an argument or from a static.
4. **Unwritten parameters.** A reference parameter outside the summary's `writes` differs (length, element, class, a row replaced) from the deep copy taken before the call.

## Decisions
- **The finding is not in the outcome line.** The value format's `fail` codes are a closed set that the Lean bridge reads; the worker answers `<outcome line><TAB><findings>` on a `check` request, `JvmRunner.Result.violations()` carries one string per line (rules joined by `; `), and the memo stores the raw reply. The outcome line is unchanged, so every comparison of values is as before.
- **A row with a violation fails** in `Diff`: `Verdict.HEAP_VIOLATION` when the values agree, the value verdict otherwise; the finding is appended to the row's `jvm` text.
- **Keys.** `jvm-run`'s key has `heap-check` = `HeapMonitor.codeHash()` (the `HeapMonitor*` and `WorkerMain*` classes) or `off`, and the written parameters (`writes`); `Diff`'s has `heap-monitor` and `writes` (the summary the monitor read), `kind` is `diff-result/3`. `Diff`'s tool hash covers the whole `jvmrun` code besides.
- **Statics** are the declared static fields of the method's class, read through reflection. That class is already initialized (the worker loads it with `Class.forName(.., true, ..)`), and reading a field of another class would run its initializer, which changes `<clinit>` order. Nest members and helper classes are not read: M3's accepted methods call nothing but JDK models (`docs/ownership.md`); revisit at M4 (objects) and M5 (statics) with the list of loaded classes.
- **Non-array objects are opaque.** M3 has no other reference value.
- **No `Instrumentation`.** Reachability is a walk over arrays, which is exact for primitive arrays and arrays of arrays.

## For M3-T6 (`achates evidence`)
`monitor` evidence runs a witness driver and needs the violation to be reported for a witness's own calls. `HeapMonitor.before(args, ownerClass, writes)` and `.after(result)` are public and are the unit to reuse: the driver's activation of the fixture's method is wrapped by them (the aliasing is built by the driver, which `docs/value-format.md` section 12 says a value cannot express).
