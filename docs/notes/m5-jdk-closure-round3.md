# M5-T2d: round-2 closure findings

2026-10-09, builder, branch `M5-T2d`; rejection `62b4a50c`.
The person requested repairs under the current E3 and a round-3 request.
No review fixture or trusted path changes.

F6: the pinned HotSpot has `RegisterFinalizersAtInit = true` by default
(`java -XX:+PrintFlagsFinal -version`). The unchanged JDI fixture witnesses
`Finalizer.register(Object)` entered from `Object.<init>()V`, whose class
file has no invocation instruction. The renderer now follows that implicit
static call, including initialization and the callee's transitive closure,
for every reachable `Object.<init>`. This is conservative because it does
not distinguish finalizable receivers. `javap -c -p java.lang.ref.Finalizer`
confirms `register` allocates an `InternalError` on its disabled branch.
No opaque replacement hides this known JDK code.

F7: [JVMS SE 21, invokespecial](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokespecial)
defines selection through instance declarations, starting at the direct
superclass under ACC_SUPER. A static shadow must be skipped. A dedicated
search now does this and then considers superinterfaces; an empty search
fails rendering. Private instance declarations remain eligible here,
unlike virtual dispatch. Constructors still resolve exactly. Unit coverage
checks that distinction and that the selected ancestor's Error allocation
is followed; the review fixture witnesses the static-shadow path on the JVM.

The regenerated listing differs from `d99464b6` only in three added
methods (`Finalizer.register`, `Finalizer.<init>`, `FinalReference.<init>`),
one added throwable fact (`Finalizer.register` allocates `InternalError`),
and 24 Math/Arrays summaries. Their method counts rise by 3, Error
allocations by 1, `athrow` by 2 and `monitorenter` by 1. All other facts,
including all 11 small-root closures and summaries, remain byte identical.
F7 changes no fact of the pinned JDK listing. E3's admission verdicts stay
as before; review notes N1/N2 remain for M5-T2a's rule.

Listing: 448,139 facts, 76,373,472 bytes, SHA-256
`894d2e8324b471e8e513e4440af1c26801b7922690d8894c0a1021fc8af8522c`.
M5-T2a should cite the repaired listing commit. The separate redesigned
step 2 is not incorporated here. Output and timings: `docs/runs/M5.md`.
