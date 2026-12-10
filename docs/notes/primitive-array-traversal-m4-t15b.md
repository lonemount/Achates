# M4-T15b round 2: primitive arrays in reference traversal

Review F1 distinguishes reference reachability from value comparison in
`HeapMonitor`. Arrays themselves belong to footprints, but a primitive
array's elements cannot reach another object (PLAN 7 and 9.2;
`docs/testing.md` 2.2). Creating a cell and path for every such element
made even scalar calls depend on the size of unrelated static arrays.

`referenceCells` returns no children for a primitive array. `walk` records
the array's identity before asking for children; `footprint` performs the
same forest and disjointness checks before asking. Thus static independence,
input freshness, result freshness and array sharing still count the array
itself, and reference arrays still lead to their rows and owned objects.

Snapshots and differences continue reading every element through `cells`:
rule 4 must detect writes to an unwritten parameter's primitive array.
Call-overlap evidence also keeps its own element snapshots for check (5).
The existing worker-code hash includes `HeapMonitor` bytecode, so the
change invalidates JVM and differential results without a key-format change.

Validation and timings are recorded in `docs/runs/M4.md`, "M4-T15b round 2".
The reviewer fixtures and their expectations are unchanged. The explicitly
identified untracked `M4-T16c/tools/__pycache__` was removed; review tools
run with `PYTHONDONTWRITEBYTECODE=1` to avoid recreating it.
