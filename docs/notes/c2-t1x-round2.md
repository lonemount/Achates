# C2-T1x golden verdict checks

Ownership sections 5.1 and 8 put a marker method in the callable set S* when it passes the ordinary checks. Its manifest entry still carries `UNSUPPORTED_TYPE` with the marker descriptor and no `at` or `line`. A rejection chain must reach an independent reason for rejection because S* is the largest callable set. That rule applies to a cycle with reference types as well as a scalar cycle. See [Ownership](../ownership.md#51-calls-and-summaries).

Ownership section 7 applies `FIXPOINT_BLOCK` to every method with a function in an over-bound block. The fixture headers and catalog section 3.17 identify the block members and their outside callers independently of the manifest. The nine fixtures that take arrays add 81 block-method verdicts across the three compiler variants. See [Ownership, reasons](../ownership.md#7-reasons) and [Fixture catalog](../../tests/fixtures/CATALOG.md#317-the-bound-of-a-mutual-block-c2-t1x).
