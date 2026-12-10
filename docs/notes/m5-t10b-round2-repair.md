# M5-T10b: round-2 F3 repair (builder, 2026-10-10)

Starting commit: `6f6d5214`. Finding: `docs/reviews/M5-T10b.md`, round 2,
F3. The parse of a logged source must yield a path or skip that record;
an unrelated source must neither fail a passing run nor erase its trace.

`ReviewInstall.sourcePath` contains byte decoding, `URI.create`, `Path.of`
and the filename check inside one `try` with a `RuntimeException` catch.
It returns `Optional.empty()` for every parse exception and for a root
path with no filename. `collect` skips that record and continues its
existing result set. Inventory and log I/O failures still fail normally.
The reducer key hashes `ReviewInstall.java`, invalidating old passes.

## JDK API inspection

Inspected the pinned Temurin 21.0.12.1 bytecode with `javap -c` (the install
does not contain `lib/src.zip`): `java.net.URI`, `java.nio.file.Path` and
`sun.nio.fs.UnixUriUtils`. `URI.create` wraps `URISyntaxException` in
`IllegalArgumentException`. `Path.of(URI)` dispatches to the default file
provider for `file`, and otherwise looks up a provider, throwing
`FileSystemNotFoundException` when there is none. The Unix provider rejects
opaque URIs, authorities, queries, fragments, empty paths and bad escapes
with `IllegalArgumentException`. NUL paths can raise `InvalidPathException`,
a subclass of `IllegalArgumentException`. Security/provider failures are
also unchecked exceptions. UTF-8 conversion here replaces malformed bytes
rather than throwing a checked decoding exception. These operations have
no checked exception to propagate; the tightly scoped catch covers every
runtime exception, including `SecurityException` and `NullPointerException`.
VM errors are not parse exceptions and are not suppressed.

A source-launch probe confirmed an encoding distinction: `file:/tmp/é.jar`
is accepted via `File.toPath`, while `file:///tmp/é.jar` raises
`IllegalArgumentException: Bad escape`. `file:/tmp/%00` raises
`InvalidPathException`. The regression uses the latter two paths to
exercise both branches; valid percent-encoded paths remain accepted.

## Validation scope

The permanent loaded-world self-test checks URI syntax, file-URI
constraints, missing providers, NUL paths, root paths and valid encoded
paths. For each skipped source it places a valid install record before and
after the bad record and checks the exact retained trace. It also retains
the modified UTF-8 tests from F2. The unchanged review set exercises F1,
F2 and both F3 programs, including the condition that Main stays in the
trace and the cut passes. Commands, results and the single foreground gate
are recorded in `docs/runs/M5.md`, "M5-T10b — round-2 F3 repair".
