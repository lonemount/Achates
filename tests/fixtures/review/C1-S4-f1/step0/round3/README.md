# C1-S4-f1 — reviewer's step 0, round 3 (the last before the person)

Probes for the round-3 design, `docs/notes/c1-s4-f1-design.md`, sections 2 to 6 and 8, with its section 14 questions.
No `run.sh`, no marker (these are drivers, not judged fixtures); single JVMs or a scratch read only; no gate, no
`evidence --all` on the tree, no store written, no `mutate`.

`tools/Round3.java` is an **independent** reading of the design's section 2 (the image-owner test), written not to
reuse the architect's `docs/notes/c1-s4-f1/R3Owner.java`. It loads no class to decide the rule. Modes:

- `launch` → `records/launch.txt`: the witness JVM's module options (the frame, section 5). The real witness runs in
  the CLI's own process (`EvidenceJudge` → `MonitorRun.run`); the installed launcher sets `DEFAULT_JVM_OPTS=""`, no
  `--add-opens`, no agent. (`--add-modules=ALL-DEFAULT` in the record is the single-file source launcher's, not the
  witness's — the witness runs compiled classes.)
- `opens` → `records/opens.txt`: the open-to-all packages, counted three ways (descriptor, eligible-complement, and
  the runtime `Module.isOpen`). Exactly two, both in `jdk.unsupported`; runtime == descriptor (no `--add-opens`).
- `proxynames` → `records/proxynames.txt`: image class files named `$Proxy<n>` (zero of 27,846).
- `rule <owner...>` → `records/rule.txt`: the rule owner by owner across a spread (primitives, image classes of the
  boot and platform loaders, arrays, proxies, app owners, run classes, the unnamed package, `achates/evidence/Probe`).
- `define` → `records/define.txt`: P1′. Every `Lookup.defineClass` route into a boot-layer package, for a new name
  and for a content name, plus where a proxy lands. Define **succeeds only in the open packages the rule excludes**;
  it is refused in every eligible (image-owner) package.
- `p1` → `records/p1.txt`: P1 (question 2). In one JVM, the rule's answer for a spread, then a witness's actions (two
  proxies, a run-bytes `sun/misc/Signal` defined into the open package, a child layer), then re-evaluated: 0 moved.
- `sweep <repo> <built fixtures> <stdlib jar>` → `records/sweep.txt`: section 6, question 4. Every call site the weave
  looks up on the inputs on record, the branch's round-2 weave (`item1`, `Class.forName` through a hierarchy loader)
  against my section-2 rule, site by site.

`tools/Unsafe8.java` → `records/define-routes.txt`: the remaining define routes — `sun.misc.Unsafe.defineClass`
(gone in 21), `jdk.internal.misc.Unsafe` (unreachable from the unnamed module), `defineHiddenClass` (mangled name,
not resolvable as a plain owner).

Run from the repository root, the installed CLI's `lib/` on the class path (`frontend/cli/build/install/achates/lib/*`),
`-XX:ActiveProcessorCount=1`; `build/fixtures` is the built-fixtures tree, `kotlin-stdlib-2.4.20.jar` the one in `lib/`.
Each run is seconds.
