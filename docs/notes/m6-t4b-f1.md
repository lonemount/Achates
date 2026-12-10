# M6-T4b-f1: a bound for paths with a field step (architect, 2026-10-20; round 3)

The design that `plan/M6-tasks.md`, "M6-T4b-f1", asks for, revised in place after step 0's round 1 (`docs/reviews/M6-T4b-f1.md` at
`baf38ef5`: rejected, F1 to F3, with O1 to O7) and again after round 2 (at `dbc99557`: rejected, F4, with O8 to O12). Round 1's text is
`git show 8b1fda13:docs/notes/m6-t4b-f1.md`, and round 2's is `git show c3b05faa:docs/notes/m6-t4b-f1.md`. Section 12 maps each finding and
observation of rounds 1 and 2 to its answer here.

The task fixes a finding on `main`: `docs/reviews/M6-G4.md`, step 0, round 2, F1, read with `docs/notes/m6-g4.md` 1.7 on branch M6-G4 (at
`695c35fe`). It was routed here by decision "M6-G4-r2", item 5. The design follows rule 1: it works by construction, with no list of shapes or
of reports. It has three parts:
- TJ0, the classes of a path, and typed paths;
- TJ1 to TJ4, the junctions: what a junction forms, and when the state after it is `⊥`;
- TB, the one bound, checked at the budget's site, which takes in M6-G4's DF8.

The plan cites this file as "the M6-T4b-f1 note, section n". TQ1 to TQ10 are step 0's probes of round 1, TQ11 to TQ16 are new in round 2,
and TQ17 to TQ20 are new in round 3 (section 8). The base is `main` at `fbc3c8e6`. The checker there is M6-T4b's (`2e6307c6`). `main` is at
`afb69cb3` now, and `git diff --stat fbc3c8e6 afb69cb3` names no file under `frontend/own`, `frontend/ir`, `mutation/patches` or
`tests/fixtures/review/M6-T4b`, and not `docs/ownership.md`. DF8 is not merged: its trusted step is being built on branch M6-G4. M6-T1e's copy
groups and `M` bindings are not merged either: its round 2 approved it (`4a6149ad`), and it waits for its gate. Round 1's session ran seven
documents through `main`'s installed checker. Round 2's session ran two more there and through round 1's prototype (section 1). This session
(round 3) read round 2's review and its prototype's TJ0 and levels (`build/rv-t4bf1/proto2/src3/achates/own/MethodAnalysis.java`, read only).
It ran three new documents (`build/t4bf1-r3/p17.py`, not committed) through `main`'s install, round 2's placed prototype, and that prototype
with F4's repair (section 2.6). Then it ran the root Gradle command and the hook's `make t0`. It built nothing.

**Not for the test writer.** This note quotes the checker (`frontend/own`) and the emitter (`frontend/emit`). It names no fixture verdict.

## 0. In short

- **The finding.** `main`'s checker never ends on valid documents of two kinds (section 1):
  - narrowing documents: two loops, and a **recursion**, where 5.1's rounds grow `Σ` by one shape per round;
  - class-flow documents: a loop and a recursion through an argument, and, new in round 2, a loop whose root is the result of a call that
    returns an open class (`openflow`).

  A narrowing keeps the binding's path (3.1), and a class flow keeps the state (3). A later field step is then named by a field of a
  class that the path's node does not have. Through a node, through the flow or through an open class, the field types close a cycle. Each
  pass or round then adds a longer path or shape.
- **Round 1** (the review) found three places where the text gave two readings, or a limit, for one valid document. Each answer below is
  sound on its own, and the review measured that every untyped junction its probes reached was on an arm that no execution reaches.
  - F1: whether a move whose value is untyped writes its slot.
  - F2: which reports the junction's statement makes.
  - F3: what an `M(p)` argument does there. On M6-T1e's checker a valid kotlinc recursion met TB's limit.

  The review also found that "reached by no execution" is false at a place of an interface type (O2), and that L must count an outline's
  `new`s (O7). Five more observations came with them.
- **Round 2** (the review at `dbc99557`) closed F1 to F3 and O1 to O7, and found one claim false, F4. TJ0 took a step's classes from every
  class of the path before it, an open class included. A call's result of an open node has a reference variant and an open one. The open
  variant's field brought a class whose levels L does not count. So on a valid written document (`openvar`) a typed path had 4 steps against
  L = 3, and TB's limit refused the whole document, `openvarOk`'s accepted `ok` included. Observations O8 to O12 came with it (section 12).
- **TJ0.** The *classes* of a path are the types that the node at its end can have, read from the root's type through the steps; a node
  stands for its variants. **A step reads only the classes of the path before it that are reference types** (round 3, F4). A path is *typed*
  when each step is a step of a class of the path before it that is a reference type of section 3.
- **TJ1 to TJ3, the junctions.** A *junction* is a statement that puts the object at a path into a place whose class the IR names:
  - TJ1, a `field(b, C, f)` place, read or stored: typed at a path `p` of `b` when `C` is a class of `p`;
  - TJ2, a move: typed when a class of the moved root is a class of the slot;
  - TJ3, a call: typed at an argument's path `p` when a class of the parameter's type is a class of `p`.

  A copy, a `return`, a local's assignment, a narrowing and a test form no path and are not junctions (O6).
- **TJ4, two rules; everything else as the rows of sections 4 and 5 say** (round 2):
  - **(a) What a junction forms.** It forms paths from an operand's path only where it is typed there, and only typed paths. That holds at
    every junction and for every operand: `Ref`, `M`, and an unusable binding. A path that it does not form is *left out*:
    - a binding or group that would hold it is stale;
    - its read or write is not made.
  - **(b) When no execution reaches it.** Take a junction that is not typed at the path `p` of an operand bound to `Ref(p)`, where the classes
    of the place and of `p` are reference types. It is reached by no execution (C3, C1, the verifier, 10f). Its statement is judged in its
    state before as its rows say, with (a): every report, every resolution fact, and the reads and writes at the paths that it forms. The
    state after it is `⊥`.
- **The answers** (section 12).
  - *F1.* The write at a typed slot is made whatever the value, so KN4 (a′)'s "the value ... never whether a write happened" stays true. The
    move's rewrite is left out, and the state after it is `⊥`: `g01`'s `dmv` keeps `main`'s `writes=[h]`.
  - *F2.* The reports are every report of the statement's rows, as on `main`. There is no list.
  - *F3.* (b) never applies at an `M`. An `M(p)` can be null on an execution that reaches the call: a join with null, as kotlinc's `as?`
    writes it. So `⊥` there would drop the rest of the method, and `writes` would lose `p` (`asq`, section 9). Under (a) the untyped `M`
    argument has no effect, and the call goes on.
  - *O2.* (b)'s scope excludes it: an interface-typed place, and a root of an open class.
  - *O7.* L counts the outlines' statements.
- **Round 3's answers** (section 12).
  - *F4.* Two sentences, each measured (2.6). First, the review's repair: a step reads only the reference types among the classes before it.
    A path gets a step only at a junction typed there, and in the judged pass that junction's place is a reference type, so on every execution
    that passes it the object is of one of those classes (3.1). Second, that repair alone is not enough. Where a call returns an open node, two
    of its reference variants can declare fields of one name, and a path can then follow the deeper variant's chain (`openvar2`). The levels of
    an open node were 0, so L missed that chain, and TB's limit refused the document. So **the levels of a node are the most of its variants',
    whether or not it is a type** (3.7). Under both, the six documents of F4 and of round 3 should end with `main`'s manifests. That is
    measured in parts here (2.6): with TB off, the repaired TJ0 gives `main`'s manifests, and no path of a binding is longer than the L
    that the node's rule gives. The control, `refvar2`, has the same paths and a node that is a type, and it ends under TB. Round 3's TQ17
    measures it whole.
  - *O8.* 3.6 names a third way in which a rejected method's reasons move. The verdict can go from REJECTED to ACCEPTED, and never the other way.
  - *O9.* TJ2 is read at the moved value's own path, which is `(A(s))` on every move that the rules make (3.2).
  - *O10.* Section 7's patch rule locates each hunk as `git apply` does, and no longer gives a list for `fbc3c8e6`.
  - *O11.* L's call results do bind, through a node's variants (`openvar2`). Its `new`s do not in the first form, and they stay (3.5).
  - *O12.* 3.3 now gives (b)'s scope for the move as section 4 does.
- **TB.** Every formed path is typed, so it has at most the levels of its root's type. Before it judges a statement, the analysis checks that
  no path of its state and no shape of the method's own `Σ` as the round began has more than L steps (3.7). L is unchanged, except in two
  places. Its `new`s and calls include the outlines' bodies (O7). A node's levels are its variants', open or not (F4). A longer path or shape
  is section 1's third limit. On a document with no class type, L is DF8's D, so TB replaces DF8, whichever merges second (section 10).
- **Coverage.** TJ refuses nothing that `main` accepts (3.6). On an arm that executions reach every junction is typed, so javac's `instanceof`
  forms there are judged as today. Round 2 changes less than round 1:
  - the statement at an untyped junction keeps all of `main`'s reports, resolution facts, and reads and writes at typed paths;
  - only the statements after it go;
  - on a method that `main` rejects, the reasons can lose a dead tail's. When the tail held all of its own reasons, the method is accepted, or
    it enters S and section 8's `UNKNOWN_EXTERNAL` is its reason (O8);
  - where a path from a root of an open class is left out, a later use of the stale binding adds `AMBIGUOUS_PATH`. Only a written document
    has such a root (section 3, L36).

  Round 3 changes none of this. F4's documents get `main`'s manifests again. Nothing goes to "Needs a human" (section 5).
- **What moves.** No lifted golden. `review/M6-T4b`'s dead-arm lines: round 2 measured 9, fewer than round 1's 20, since F1's writes stay.
  Check 5's `post` moves wherever `writes` moves (O3). The other sets' class-flow lines that round 1 found. Round 3's two sentences move
  none of round 2's measurements. With F4's repair, round 2's TQ2, TQ4, TQ8 and TQ11 gave the same answers. A node's levels decide only L, and
  L decides only TB, which no valid document meets. A reviewer step re-pins the lines before the gate (section 7).

## 1. The finding, measured on `main` (TQ0)

Round 1: seven documents in review/M6-T4b's DSL (`tools/docs4b.py`), written by `build/t4bf1/probes.py`. Round 2: two more, written by
`build/t4bf1-r2/p3.py` with the reviewer's helpers (`build/rv-t4bf1/p1.py`). The files are not committed: this section gives their shapes.
Each was run with `timeout 25 bin/achates check <doc> --out <manifest>` on the install of `fbc3c8e6`, and `achates validate-ir` says that
each is valid. The 1-minute load was between 3 and 7 around round 1's runs, and between 8 and 10 around round 2's.

| Document | Shape | `main` |
|---|---|---|
| `siblingloop` | tree `r.S` with variants `V1 {final int n}` and `V2 {final V1 x}`. `walk(V1 p) { S s = p; loop { if (!(s instanceof V2)) break; V2 v = narrow s; s = v.x; } return 0; }` | **still running at 25 s** (exit 124) |
| `siblingloop2` | the same with `p : V2`: the body runs once on every execution | **still running at 25 s** |
| `siblingrec` | `rec(V2 p) { S s = p.x; if (s instanceof V2) { V2 v = narrow s; return rec(v); } return 0; }` | **still running at 25 s** |
| `sibling` | `f(V1 p) { S s = p; if (s instanceof V2) { V2 v = narrow s; V1 w = v.x; return w.n; } return 0; }` (round 2's shape) | ACCEPTED, `reads [p]`, 0.0 s |
| `flowline3` | classes `t.C {final E g}` and `t.E {final int v}`. `line(C p) { C y = p; y = y.g; y = y.g; y = y.g; return 0; }` | REJECTED `UNSUPPORTED_TYPE:Lt/C;` |
| `flowloop` | `loop(C p, int k) { C y = p; loop { if (k == 0) break; y = y.g; } return 0; }` | **still running at 25 s** |
| `flowrec` | `rec(C a) { E e = a.g; return rec(e); }`: the argument's class flow is reported | **still running at 25 s** |
| `openflow` (round 2) | `t.C` and `t.E` as above, and `t.D {D g}`, open (a cycle of field types). `mkD()Lt/D;` returns null. `loopD(int k) { C y = mkD(); loop { if (k == 0) break; y = y.g; } return 0; }` | **still running at 25 s** |
| `openline` (round 2) | `lineD() { C y = mkD(); y = y.g; y = y.g; y = y.g; return 0; }`, lines 1 to 4 | REJECTED `UNSUPPORTED_TYPE:Lt/C;` at lines 1 to 4, 0.5 s |

What the documents show:
- **`siblingrec` and `flowrec` do not end through 5.1's rounds** (round 1). No loop is involved. In round r, the call's effect at `P(0).x` adds
  `(0, .x ++ w)` to `R` for every shape `(0, w)` that round r − 1 left in `Σ`. So `Σ` gains a longer shape each round. The budget counts
  the rounds' statements, so it bounds their number (a few hundred thousand rounds of a few statements). It does not bound their cost,
  which grows each round.
- **`siblingloop2`'s arm runs** (round 1). It is javac's form of a walk that executions take: the loop's body runs once. On `main` it does not
  end. Under today's other rules its head joins two paths, and that join is `AMBIGUOUS_PATH` (3.6).
- **`openflow` does not end through an open class** (round 2). The root `A(s)` has the class `t.D`, whose field `g` has its own type. A step
  `.g` taken at the place `field(y, t.C, g)` names `D`'s field, so the path grows at each pass, with no reference type to bound it. Only a
  written document has such a root. A flow out of an open class into a local of a reference type is no upcast: the reference type's
  superclass is `Object`, `Record` or a node, and an upcast into it from an analysed subclass would make it open. So verified code needs a
  `checkcast` that can throw, which L36 refuses.

Round 1's prototype (the reviewer's `build/rv-t4bf1/root2`) ends both new documents, through a `⊥` whose premise fails here (3.4):
- `openflow`: REJECTED `UNSUPPORTED_TYPE:Lt/C;` at lines 1 and 3;
- `openline`: REJECTED at lines 1 and 2.

## 2. What the text keeps, and where it stops (read)

### 2.1 Paths name fields by name

Section 4, *Paths*: "A step `.f` is the name of a field: the child of an object node has one declaring class, so the name is enough". In
the code, `PathStep.Field(String name)` holds no class. That is right as long as every path is a path *of its root's type*: walked from
the root's type, each step is a step of the node it meets. Section 4's lattice sentence assumes exactly that ("a path has at most one step
for each level of its root's type"), and so does 5.1's ("field steps of an acyclic graph of classes").

### 2.2 Where a path meets a class

The rules form a field step in four places:
- `loadField`, the target's paths and the read's shape;
- `storeField`, the slot `q = p ++ .f` and its write;
- `move`, the slot, and its rewrite of every path rooted at the moved root;
- `call`, the effects `p ++ w` of each shape of `Σ(f)` (`CallAccess`).

In a verified document the class at each of these is the class of the path's node:
- V-FIELD-1: a field place's class is the class of the base's type, since no superclass of a type of section 3 declares a field. In a method
  whose locals all have types of section 3 (the others get only section 3's class-flow pass, `OwnChecker.run`), that class is a reference
  type;
- V-STORE-1 and V-CALL-1, with section 3's class flow;
- for arrays, V-ASG-1, V-STORE-1 and V-CALL-1 give equal types, so an index step always meets an array (the M6-G4 note, 1.7).

### 2.3 The routes by which they differ

- **3.1's narrowing.** "The binding retains its original root and path". On an arm that no execution reaches with that path, the narrowed
  local holds a path of another variant. The narrowing is checked by 10f's must-analysis and is a `checkcast` on the JVM: no execution
  passes it with an object of another class. This route is the only one in a lifted document (once M6-T4c lifts narrowings).
- **3's class flow.** After the report "the state goes on as it was". This happens at a local's assignment, a heap read's target, a call's
  result, a `new`, a store's value (the move rewrites under a slot of another class) and an argument (the shapes compose at another
  class). It happens only in written documents, and the method is rejected. A flow out of an open class (round 2, `openflow`) gives a
  root whose class is not a reference type.
- **5.1's rounds** compose a callee's shapes at the argument's path. If the argument's class is not the parameter's, the composed shapes
  are not typed. That is the third place where paths grow (section 1).

Through a node (`V1 → S → V2 → .x → V1`), through a flow (`C → .g → E`, into a `C` place) or through an open class (`D → .g → D`), the
names close a cycle that the reference types do not. So the text's two finiteness sentences fail exactly for paths that are not typed.

### 2.4 The emitter already reads such a path as unreachable

M6-T4b's review, rounds 2 to 4, F5 and F6: `ObjectTypes.hasPathView` walks the binding's path from the root's concrete type. It ends at the
local's type or at a variant below the local's node. `Heap.access` gives `Own(local)` when the walk fails. `Own` is the same form as for a
statement with no resolution entry, and the comment there reads: "A checked sibling narrowing can also leave a path that the concrete root
cannot have ... that access uses the same form". The reviewer's argument (round 3, F5, "Why this is sound on live code") is that a root's
type is its object's class, so a path with no view "denotes no object on any execution, and the access never runs". The checker today
judges those statements as reachable, and the emitter does not. TJ makes the checker give the same answer at the junctions.

### 2.5 Two operands and two places that round 1 did not read (round 2)

- **An `M(p)` operand** (F3). Section 4, *Uses*, admits `M(p)` "as a value at section 5.0's nullable boundaries only": an argument for a
  nullable parameter, and a value stored into a nullable field. 5.0 says that "summary effects (rule 4) treat `M(p)` as `Ref(p)`", and 5.1,
  rule 4 reads "For each reference argument `Ref(pₖ)` or `M(pₖ)`". So the text composes a callee's shapes at an `M` path. M6-T1e's code
  does the same: in `call`, `b.isRef() || b.isMaybe()` puts the argument into `refs`. An `M(p)` local holds null or the object at `p`
  (C3), and null passes every reference place. So an `M` can reach a junction that is not typed at `p`. Kotlin's `s as? V2` is one way: the
  narrowed arm joins with null.
- **An `M((A(s)))` moved into a nullable field** (5.0's row). It binds the value's group `M(q)` at the slot and stales the other bindings
  rooted at `A(s)` (M6-T1e's `State.maybeMove`). It rewrites no path, so it forms only the slot, which TJ1 formed.
- **A place of an interface type** (O2). The verifier takes any object for an interface type (JVMS §4.10.1.2; `docs/ir-spec.md` A12). An
  argument of a reference type for a parameter of an interface type is reached on executions. Its callee is not path-analysed (the parameter's
  type is open), and its `Σ` holds no shape, so the call composes nothing either way.
- **A root of an open class** (round 2). It holds an object of that class or of any class below it. A field place of a reference type can
  then be reached through it when the open class is `Object`, `Record` or an interface that the place's class implements.

### 2.6 Round 2's F4, and the levels of an open node (round 3)

**F4** (the review, round 2). A call's result of a node has the node's variants as its classes. When one variant is open, so is the node (3.1),
but the call's result still has the reference variant among its classes, and a typed junction there makes a path with a step. Round 2's TJ0
then took the next step's classes from every class of the path, the open variant's included. So the open variant's field brought `r.D`'s
field `r.R`, whose levels no reference class of the path bounds. The reviewer's `openvar` (`build/rv-t4bf1/r2/p16.py`):

```
t() { V1 y = mkS();                        // line 1: S's variants are V1 {W g} and V3 {D g}, which is open; class flow S into V1
      W y1 = y.g;  R y2 = y1.g;            // A(0).g has the classes W and D; line 3: W.g is a W2, class flow into R
      R1 y3 = y2.g;  R2 y4 = y3.g;  return 0; }   // A(0).g.g has W2 and R (D.g); 4 steps, L = 3
```

The repair that the review measured: a step reads only the classes of the path before it that are reference types (`TJ0REF=1` in its
prototype). Then `A(0).g` has `W` only, line 4's junction at `R` is not typed, and the state after it is `⊥`.

**An open node's levels** (round 3). That repair bounds a typed path by the most levels of the reference classes of its root. Where the root is
a node's variants, that is the node's levels if they are the most of its variants'. Round 2's levels gave a class that is not a type of
section 3 none, and an open node is not a type. Its reference variants can still declare fields of one name, and then a typed path follows
the deeper one's chain while its junctions name the other's classes. Round 3's `openvar2` (`build/t4bf1-r3/p17.py`; valid, written):

```
S's variants: V1 {W g}, V4 {R g}, V3 {float f} (open, so S is open); W {W2 g}, W2 {}, R {R1 g}, R1 {R2 g}, R2 {int g}
t() { V1 y = mkS();                        // line 1: class flow S into V1
      W y1 = y.g;                          // A(0).g has the classes W (V1.g) and R (V4.g)
      R1 y2 = y1.g;                        // line 3: W.g is a W2, class flow into R1; A(0).g.g has W2 and R1 (R.g)
      R2 y3 = y2.g;  int z = y3.g;  return 0; }   // A(0).g.g.g has R2: 3 steps; the locals' levels are at most 2
```

`V3` declares no `g`, so F4's repair changes no class of this document's paths. Only S's levels decide L: 0 under round 2's words, and 4 (V4's)
as the most of its variants'. `refvar2` is the same document without `V3`, so its node `S` is a type. `openvar2ok` adds `ok(I)I { return x; }`.
Each document was run with `timeout 25 bin/achates check` through `bin/achates validate-ir` (valid), with the reviewer's `chk.sh`. The roots
were `main`'s install (`build/rv-t4bf1/rootmain`) and round 2's prototype, placed by section 7's rule (`build/rv-t4bf1/r5root`). The 1-minute
load was 9 to 11.

| Document | `main` | Round 2 as written | Round 2 with F4's repair (`TJ0REF=1`) | the same, TB off |
|---|---|---|---|---|
| `openvar2` | REJECTED `UNSUPPORTED_TYPE:Lr/V1;@1`, `UNSUPPORTED_TYPE:Lr/R1;@3` | **no manifest**: "the path `A(0).g.g.g` of `y3` has 3 steps, more than L = 2" | **no manifest**, the same | as `main` |
| `openvar2ok` | `ok` ACCEPTED, `t` as above | **no manifest** | **no manifest** | as `main` |
| `refvar2` | as `openvar2` | as `main` | as `main` | as `main` |

So F4's repair alone still refuses a document with a method that `main` accepts. With L = 4, which the most of S's variants' levels give, no
path of a binding in `openvar2` is longer than L. Its longest is `y3`'s 3 steps, and `t` has no parameter, so it has no shape. The paths are
those of `refvar2`, which ends under TB with its node's levels as 4. Both documents are written only. Lifted code reaches a local of a variant
type from a node's result only through a narrowing from a local of the node's type, and a local of an open node's type makes the method one
of the class-flow pass (the review, F4).

## 3. The design

### 3.1 TJ0: the classes of a path, and typed paths

The *classes* of a path are the types that the node at its end can have:
- **A root:** its type's classes.
  - `P(k)`: the type of parameter k.
  - `A(s)`: the type that statement `s` makes. That is the array type of a `newarray` or a `multianewarray`, the class of a `new`, and the
    result type of a call's callee (its record's `ret`, or the JDK row's).
  - `S(F)`: the constant's type.
  - A node's classes are its variants (3.1). Any other type is its own one class.
- **`p ++ .f`:** the types of the fields named `f` that the classes of `p` that are reference types declare (round 3, F4).
- **`p ++ [e]`:** the element types of the array types among the classes of `p` that are reference types (the primitive array types).

A path is **typed** when each of its steps is a step of a class of the path before it that is a reference type (section 3): a field that the
class declares, or the element of an array type. A path with no step is typed. Along a typed path every class after the root is a reference
type, or a scalar at its end: the fields of a reference type have scalar or reference types, and KS7 keeps a node out of a field. A root's
classes can include an open class, and such a class gives no step's classes:
- a call's result of an open node: its variants, one of them open at least (`openvar`);
- a class flow's source of an open class (`openflow`'s `t.D`), whose root has that one class.

**Why a step reads only the reference types** (round 3, F4). A path gets a step only where a junction typed at the path before it forms it
(3.3 (a)). In the judged pass the place of every junction that forms a step is a reference type:
- TJ1's: by V-FIELD-1 it is the class of the base's type, and every local's type is a type of section 3 (2.2);
- TJ2's: a slot's classes, which are the field types of reference classes;
- TJ3's: a parameter's type. A callee's shapes are typed from its parameter's type, so at a parameter of an open type a call forms no step
  (and in the code such a callee is in the class-flow pass, with no shape at all).

The verifier passes there only an object of the place's class, or of a class below it (3.4). So on every execution that passes the junction,
the object at the path before the step is of a reference class of that path. The step's classes are then the field or element types of
those. An open class of the path names no object that reaches the step. Its fields gave round 2's TJ0 classes that no execution has there,
and through them a typed path outgrew L (2.6). The classes that TJ0 now reads still contain the class of every object at the path that the
junctions let through. A larger set would only make fewer junctions untyped, and a smaller one is never read.

In M6's first form no root and no reference field has a node type (KS7: such a parameter or result is `UNSUPPORTED_TYPE`, and such a field
makes its class open). So a path has exactly one class, unless its root is the result of a call whose callee returns a node. That callee
is outside S*, and the caller is rejected with `UNKNOWN_EXTERNAL`.

*In the code* (not in the text): a root with no type is read as having every class. That is a parameter number past the method's
parameters, or an allocation number that no statement has. Only a planted checker makes one, for example
`own-statics-read-anchored-as-allocation`. Then no junction at it is untyped, nothing at it throws, and TB catches its growth (round 2's
F3 lesson).

### 3.2 TJ1 to TJ3: the junctions

- **TJ1, a field place.** A `field(b, C, f)` place, of a heap read or of a store, at a path `p` of `b`: typed at `p` when `C` is a class of
  `p`.
- **TJ2, a move.** The move of `t`, bound to `Ref((A(s)))`, into the slot `q`: typed when a class of `A(s)` is a class of `q`.
  - That always holds for a row (V-STORE-1).
  - When `A(s)` has one class and the move is typed, every rewritten path `q ++ [s₁ … sₙ]` is typed.
  - *In the code* (round 2's O9): TJ2 reads the classes of the path that the moved value is bound to, as TJ1 and TJ3 read their operand's
    path. On every move that the rules make that path is `(A(s))`, so the rule is the same. A planted checker can move another binding.
    `own-statics-store-into-owned-tree-allowed` moves `S(F)[i]`, whose root has the type `[[I` and whose path has `[I`. Read at its root,
    that move is untyped and ends the state, and three goldens' resolutions differ from the patched `main`'s (round 2's TQ7). Read at its path, it is
    typed, and every digest is equal.
- **TJ3, an argument.** A reference argument `Ref(p)` or `M(p)`, for a parameter of type `P`: typed at `p` when a class of `P` is a class of
  `p`. An array argument always is (V-CALL-1).
- **Not junctions** (O6). A copy into the slot of a value class, a `return`, an `assign` of a local (a class flow or a narrowing), a `test`
  and a `nullcmp` form no path, so none is a junction. Each is judged as before, on every arm that the analysis reaches: `h01`'s `vDead` keeps
  its write. A move of `M((A(s)))` into a nullable field forms only its slot (2.5).

### 3.3 TJ4: what a junction forms, and when the state after it is `⊥` (round 2)

- **(a) What a junction forms, at every junction and for every operand.** A junction forms paths from an operand's path `p` only where it is
  typed at `p`, and of those only the typed ones. The paths a junction forms are:
  - TJ1: the field's `p ++ .f`, with its `read(q)` or `write(q)`, and the target's path;
  - TJ2: each rewritten path `q ++ [s₁ … sₙ]`, in bindings and in held slots;
  - TJ3: each effect `p ++ w` of rule 4, read or write, for an argument `Ref(p)` or `M(p)`.

  A path that is not formed is **left out**:
  - a binding or group that would hold it is stale;
  - a slot that a move would rewrite to it is held no more;
  - its read or write is not made.

  Since a write that is left out is not made, it stales nothing. That loses nothing that an execution does: 3.4 shows, case by case, that no
  execution makes that write through that operand, or that the method is rejected. Rule 3's `Wₖ` and `Rⱼ` and section 4's covering compare
  paths and keep none. So they form nothing, and they are computed as before.
- **(b) When no execution reaches it.** Take a junction that is not typed at the path `p` of an operand bound to `Ref(p)`, where the classes
  of the place and of `p` are reference types (a node's being its variants). No execution reaches its statement (3.4). The statement is
  judged in its state before as its rows say, with (a):
  - every report of its rows (sections 3, 4, 5, 5.0 and 5.1);
  - its resolution facts: its uses, and a move, a copy or an allocation;
  - the reads and writes at the paths that it forms.

  The state after it is `⊥`.
- **Everything else is as the rows say.** In particular:
  - *A store through a typed base.* It forms `q = p ++ .f` and calls `write(q)` whatever its value (section 4's write rule). When it is a move
    whose value is not typed at the slot, (a) leaves the rewrite out (F1). Inside (b)'s scope, where the classes of `A(s)` and of `q` are
    reference types, (b) makes the state after it `⊥`. Outside it the state goes on: a move of an open root's `new` into a slot of a reference
    type (the review's `openmove2`, round 2's O12).
  - *The reports at an untyped junction's statement* are those of its rows, in its state before. They include rule 2 of `field-nonnull` (the
    receiver as the value of a copy, or as an argument), rules 1, 4 and 5, class flow, `NULLABLE_FIELD`'s and `NULL_ELEMENTS`'s null cases,
    `ALIAS_STORE`, 5.1's rules 1 to 3, and a call's `STATIC_ARRAY_WRITE` and `ALIAS_ARGS` for an argument rooted at `S(F)`. A state effect of
    the statement, such as `L` becoming true or `DA` growing, is in the state after it, which is `⊥` (F2).
  - *An `M(p)` operand.* (b) never applies to it. At an untyped junction its effects are left out by (a), and the state after the call is what
    the call's other parts give (F3).
  - *A junction outside (b)'s scope* (O2). The place's type, or a class of `p`, is an interface or another class that is not a reference
    type. There (a) alone applies, and the state goes on.
- **The class-flow pass** (`classFlowsOnly`, the methods with an open type) has no path with a step. Neither (a) nor (b) has anything to do
  there.

`⊥` after (b) is like `check.nonnull` of `Null`: the statement itself is judged, so its uses' facts are in the resolution, and nothing after
it is.

### 3.4 Why `⊥` is sound, and why what (a) leaves out is lost by no execution

| Assumption | Where it is held | Status |
|---|---|---|
| A `Ref(p)` local holds the object at `p` on every execution reaching the statement; an `M(p)` local holds null or that object | C3, kept by every rule of sections 4 and 5 | HELD (the text's invariant; TJ adds no `Ref`) |
| The object at a location whose classes are reference types is of one of them, or, outside `closed_world`, of a class with no record below a leaf class among them | C1: a `P(k)` argument has its parameter's type; a `new C` makes a `C`; a callee returns its result type; a field of class type `D` holds a `D` (a final class or variant has no subclass; a leaf class's object is `D` itself under `closed_world`, and outside it no class with a record lies between, by rule 4 of the class set). For a path with a step, the junction that formed the step passed only an object of a reference class of the path before it, and the location is that object's field or element (3.1, round 3) | HELD (section 2) |
| A place whose classes are reference types takes only an object of one of them or of a class below one: `getfield`/`putfield C.f`, `invoke` with a parameter of class `P`, `putfield` of a value into a field of type `F` | the verifier (JVMS §4.10.1.9), on code that the lifter wrote from verified class files; V-FIELD-1 makes `C` the class of the base's type; 10f for a narrowing | HELD for lifted documents; NOT CLAIMED for a written one (`soundness.md` section 1: a document that the lifter did not write is outside the claim) |
| A place of an interface type takes any object | JVMS §4.10.1.2, A12 | so (b)'s scope leaves it out (O2) |
| A root of an open class holds an object of that class or of any class below it | its type has subclasses, or is `Object`, `Record` or an interface | so (b)'s scope leaves it out; only a written document has one (section 3; L36) |
| A narrowed local's object is of the narrowed variant | 10f's must-analysis (V-NARROW-1) and the JVM's `checkcast` | HELD |
| No root and no reference field has a node type | KS7, M6's first form | HELD until M6-T4e. A node's classes are its variants, so a node-typed parameter is inside (b)'s scope. M6-T4e's design restates TJ0 for a node at the boundary (section 10) |

**(b).** Take an untyped junction at a `Ref(p)` operand, where the classes of `p` and of the place are reference types. The operand's object
is of a class of `p` (C3, C1). For a path with a step, the junctions that formed its steps passed only objects of the reference classes that
TJ0 reads there (3.1). Outside `closed_world`, it can also be of a class with no record below a leaf class of `p`. The place takes only
an object of one of its classes or below one (the verifier, 10f). No class of `p` is one of the place's classes, since the junction is not
typed. A class of `p` is not below one of them either. Its superclass is `Object`, `Record` or a node, and none of these is a reference type.
A class with no record below a leaf class of `p` is not below one either: the classes between it and the leaf class have no record (rule 4 of
the class set), and the place's classes have records. So no execution reaches the statement, inside `A` or outside it. That makes it
unlike section 12's dead `nullcmp` arm, which runs outside `A` and is therefore analysed. A `⊥` that the analysis reaches with no
execution is the state after a certain throw or a certain branch (section 9), and TJ adds a third such source.

**(a): the paths left out.** By where it happens:
- *At an untyped junction inside (b)'s scope.*
  - With a `Ref(p)` operand: no execution reaches the statement, and the state after it is `⊥`.
  - With an `M(p)` operand: an execution reaches it only while the local is null, since the non-null case is the `Ref` case. Null reaches
    nothing through the callee or the slot (5.0), so no path from `p` is needed. The other parts of the statement run on that execution.
    So the state after it is not `⊥`, and (a) removes only what null does not do.
- *At a typed junction, the paths of a multi-class root or parameter* (a node's result, a node-typed parameter). A rewritten path `q ++ w`
  or an effect `p ++ w` that is not typed has a step that is no step of a reference type of the path before it. On an execution, the
  object at the operand is of one class. A callee reaches a place below its parameter only through that object's own fields, and a moved
  object keeps its own class's fields. So the location that the path names exists on no execution that reaches the junction through this
  operand.
- *Outside (b)'s scope, or at an unusable binding.* The method is rejected:
  - an unusable use is reported;
  - a root of an open class comes from a reported class flow;
  - a callee with an open parameter is outside S, so its caller is `UNKNOWN_EXTERNAL`.

  A stale binding only adds reports. A rejected method's `Σ` reaches only callers that are `UNKNOWN_EXTERNAL` themselves.

### 3.5 Why every path is typed, and why TB is never met

By induction over the transfers of the judged analysis:
- **Every path of a binding, every slot that a group holds, and every shape is typed.**
  - A field step is formed only by (a), at a junction typed at its prefix, so the step is a field of a reference type of the prefix. TJ1's
    place is a reference type (2.2), and TJ2's rewrite and TJ3's effects keep only typed paths.
  - An index step meets an array. An array local's paths have their local's type: a parameter's, an allocation's or a constant's by
    V-ASG-1; a row read takes a dimension off; a field read of an array field gives the field's type, by TJ1 and V-ASG-1; a row's move puts a
    value of the row's type, by V-STORE-1. So (a) leaves out no index step on a valid document. TB stops a planted one.
  - A join unites typed paths. A copy, a refinement, a stale event and a write form none.
  - A shape is the shape of a typed path rooted at a parameter (`read(q)`, `write(q)`), or an effect `p ++ w` that (a) kept.
- **A typed path has at most the most levels of its root's reference classes** (round 3, F4). Each step descends one level in a reference
  type of its prefix. A class of `p ++ s` is a field or element type of a reference class `c` of `p`, since TJ0 reads no other (3.1), and its
  levels are at most levels(`c`) − 1. So if `p` has `n` steps, a reference class of its root has at least `n` levels. The levels are finite on
  reference types, whose field graph is acyclic (an open class is on any cycle). A root's open class gives no step's classes. Round 2's TJ0
  read the open class too, so `c` could be open, with levels 0, and `openvar` outgrew L.
- **That is at most the levels of its root's type.** A root's classes are its type's: the type itself, or a node's variants. The levels of a
  node are the most of its variants', whether or not it is a type (3.7). So a root's type has at least the levels of each reference class
  that the root has. Round 2 gave an open node none, since it is not a type, and `openvar2` outgrew L through its second reference variant
  (2.6).
- **Its root's type is among L's.**
  - `P(k)` is a parameter's type.
  - `S(F)` is the type of the local that read it (V-STATIC-1, V-ASG-1).
  - `A(s)` of an array type has the type of the local that its statement assigns (V-ASG-1). Of a class, it has the class of its `new` or the
    result type of its call, in the body or in an outline's body, which L counts (O7).
  - A root whose classes are not reference types takes no step. The class flow's `t.D` in `openflow` is one: (a) leaves its `.g` out.
- **Which of L's types bind** (round 2's O11). The review read the `new`s and the call results as never binding: a step from `A(s)` needs a
  junction whose place is a class of `A(s)`, so a local of that class, which L counts. That holds where `A(s)` has one class, as a `new`'s
  root always does. It fails for a node's result. The junction's place is one variant, and the path can follow another variant's chain
  (`openvar2`: the place is `V1`, of 2 levels, and the path takes `V4`'s 4). There only the call's result type, a node of the most of its
  variants' levels, makes L count that chain. L keeps the `new`s too, so that it is read from the method's types alone, as TB's paragraph
  says, and not from the junction argument.

So no path of the state and no shape has more than L steps. A binding's path that ends at an array or at a class with a field has at
most L − 1, and DF8's census found D − 1 for array paths. One that ends at a class with no field can have L. Section 4's lattice is
finite: paths of at most L steps from a finite set of index expressions and field names. 5.1's `Σ` is finite, and its rounds end because
`Σ` only grows.

### 3.6 Monotone, and nothing that `main` accepts is refused

- **No new non-monotone step.** In the information order (paths ⊆, flags ≤, `⊥` least):
  - (b)'s `⊥` lies below every state, and an operand that grows from `Ref(p)` to anything else leaves it.
  - Under (a), a larger operand leaves out at least the paths that a smaller one left out, so stale only grows.
  - The one exception is today's (a base with no path), and V-NN-1 makes it unreachable.
  - So section 5's iteration keeps the one non-monotone step it names.
- **Below `main` on every method that `main` accepts.** In such a method, three facts hold:
  - every root has the type of a parameter or local, a reference type with one class: any other flow is reported, and a node-returning
    callee is outside S*;
  - every junction's place is a reference type with one class: V-FIELD-1; a callee in S* has parameters of reference types; JDK rows'
    are arrays;
  - every use is usable in every pass, since an unusable one would be reported at the fixpoint.

  So at a typed junction (a) leaves nothing out. At an untyped one the operand is `Ref(p)`, which (b) makes `⊥`, or an `M(p)` argument
  admitted at a nullable parameter. Of that argument (a) drops only shapes, and it stales no binding: an `M` move rewrites nothing.
  This holds of `main`'s code, and of M6-T1e's once merged. By induction over the statements, the passes and 5.1's rounds:
  - TJ's state is below `main`'s at every point, and each callee's `Σ` under TJ is a subset of its `Σ` under `main`;
  - so TJ's judged pass has every use usable, makes no report that `main` does not, and keeps every callee that `main` accepts in S*.

  It can only lose what an unreachable tail contributed: reads, writes and resolution facts after the junction's statement, and the
  reasons of methods that `main` rejects.
- **On a method that `main` rejects**, TJ's reasons can differ from `main`'s in three ways (round 2's O8):
  - they lose a dead tail's. When the tail held every one of the method's own reasons, none is left. Then the method is accepted, as O5's
    `deadalias` and `deadjoin` are (21 of round 2's TQ8 methods), unless a callee is outside S*;
  - in that case the method is in S, and its reasons are section 8's `UNKNOWN_EXTERNAL`, at each call whose callee is outside S*. Round 2
    measured this on `gen8.py`'s `g1024`, 12 times in TQ8 and 3 times in TQ13. `main`'s checker (`OwnChecker.check`) gives a method outside
    S its own reasons only, so `main`'s manifest of such a method has no `UNKNOWN_EXTERNAL`. Section 8's sentence ("rejected, with its own
    reasons and `UNKNOWN_EXTERNAL`…") does not say which of the two a method outside S gets. TJ changes neither the sentence nor the code;
  - where (a) leaves out a path from a root of an open class, a later use of the stale binding adds `AMBIGUOUS_PATH` (`openline`). Only a
    written document has such a root.

  So a verdict can go from REJECTED to ACCEPTED, through a dead tail only, and never from ACCEPTED to REJECTED (above). A method that stays
  rejected gains reasons of the last two kinds only.
- **javac's `instanceof` forms on a reachable arm.** A reachable arm with a usable narrowed local `Ref(p)` has `p`'s class equal to the
  variant, since some execution has its object there. So every junction is typed, and the arm is judged as today. A multi-path subject is
  unusable today and stays unusable. `siblingloop2`'s `AMBIGUOUS_PATH` is that rule: a loop that rebinds a local to a path of the previous
  pass joins two paths at its head, as `int[] r = m[0]; loop { r = m[i]; }` does.

### 3.7 TB: the bound and its check

- **The bound** (one statement, which replaces DF8's; section 4 gives the sentences). Before it judges a statement, the analysis checks:
  - no path of a binding, or of a slot that a copy group holds (KN4 (a), once M6-T1e's code has groups), has more than L steps;
  - no shape of the method's own summary as its round began has more than L steps.

  L is the most *levels* among these types:
  - the method's parameters and locals;
  - the classes of its `new`s and the result types of the calls whose results it assigns, among its statements, an outline's body included
    (O7; `docs/ir-spec.md` 3.5).

  An array allocation's type is its local's (V-ASG-1), and a call whose result no local takes roots no path. So these are the types of
  every root that a path can have. The levels of a type are:
  - 0 for a scalar, and for a class that is neither a type of section 3 nor a node;
  - one more than its element's for an array type;
  - for a class, one more than the most of its fields' (0 for a class with no field; a class met again on its own chain adds nothing);
  - for a node, whether or not it is a type, the most of its variants' (round 3, F4). An open variant has none by the first rule.

  A longer path or shape is the third limit of section 1. Every document has finite levels, and they equal the definition on the types of
  section 3. On a document whose types are scalars and primitive arrays (every document fixture of M6-G4's DF2), the levels are the
  dimensions, and L is DF8's D. The node's rule is the only change of round 3 here. Round 2's code (the reviewer's prototype,
  `MethodAnalysis.levels`) reads openness first and gives an open node 0. Round 3's reads a node first, so an open node's levels are its
  reference variants'. L changes only where a call's result is an open node. A local or a parameter of an open node's type makes the method
  one of the class-flow pass, whose paths have no step.
- **What it reads, and what it does not** (round 2's F3, kept):
  - every binding of the state that `stmt` is handed, in both passes, and every held slot. In the class-flow pass every path is `(P(0))`
    with no step;
  - the method's own `Σ` as the round began. Its shapes are rooted at its parameters, so they are typed from its parameters' types. The
    shapes of a callee's `Σ` are not read: they are bounded by the callee's own L. A round's new shapes are read at the next round's
    first statement, which bounds a round's cost: its shapes have at most 2L steps;
  - no root's type. L comes from the method's record and the class records alone. A root with no type passes and throws nothing.
- **The choke point.** The statement dispatcher, `stmt`, beside `budget.take` and DF8's call, with the same `LimitException`. It is one
  check of one bound, so DF8's call becomes TB's, and nothing is added beside it. `OwnChecker`'s catch makes it an `OwnException`, and the
  unit's `manifest-failed`. The message names the method, the path or shape, its steps and L, and the words "path" and "limit". For a path
  of index steps only, it keeps DF8's words, "array path".
- **R7.** TB is the choke point for the bound: every path and shape that the analysis keeps passes through the state or `Σ`, and TB reads
  both at one site. (a) is a rule at every site that forms a path with a field step. It claims no completeness of its own and lists its sites
  by a rule:
  - every call of `Path.plus` with a field step;
  - every call of `Path.append` (the move's rewrite, of bindings and of held slots);
  - every `CallAccess` that becomes a read, a write, a shape or a stale, for `Ref` and `M` arguments alike.

  (b) is at the three junctions' rows: `loadField`, `storeField` and `call`, and the move. The builder computes the list at its base, after
  `main`'s merge, so M6-T1e's sites are in it if it has merged. A site that the list misses makes a path that is not typed, and TB stops it as
  a decided failure.

## 4. The text (`docs/ownership.md`), for builder-trusted

Word for word. "TB's paragraph" replaces DF8's whole paragraph if M6-G4 has merged when the builder starts. Otherwise it is added at the
same place, the end of section 1's *Limits*, with "Past either limit" read as "Past any of the three limits".

- **Section 1, *Limits*: TB's paragraph.**

  > Before it judges a statement, the analysis also checks a bound on *paths* (section 4): no path of a binding, or of a slot that a copy
  > group holds, and no shape of the method's own summary as its round began (5.1), has more steps than L, the most *levels* among the
  > types of the method's parameters and locals, the classes of its `new`s and the result types of the calls whose results it assigns,
  > in its body and in its outlines' bodies. The levels of a type are the most steps of a typed path from a root of that type: none for a
  > scalar or for a class that is neither a type of section 3 nor a node, one more than its element's for an array type, one more than the
  > most of its fields' for a class (none for a class with no field; a class met again on its own chain adds none), and, for a node, whether
  > or not it is a type, the most of its variants'.
  > A path or shape with more steps is the third limit. The rules of sections 3 to 5 never make one: every path and every shape is typed
  > (section 4, "Typed junctions"), so it has at most the levels of its root's type, and the root of a path with a step has one of those
  > types. On a method whose types are scalars and arrays of them, L is the most dimensions of an array type among its parameters and
  > locals, and every path is an *array path*, whose steps are all index steps. The bound is checked so that the finiteness that
  > section 4's lattice and 5.1's rounds rest on holds of the code as well as of the rules: a path or shape that grew at each pass of a
  > loop, or at each round of a component, would make each pass or round cost more than the last, which the count of statements does
  > not bound.

- **Section 3, *Class flow*: after "If the two descriptors differ, the method is rejected with `UNSUPPORTED_TYPE:<the descriptor of the
  place's type>`."**

  > After the report the state goes on as it was (section 4), and the value's path keeps its classes: a later junction that needs the
  > place's class is not typed there (section 4, "Typed junctions").

- **Section 3.1, *Flow and narrowing*: after "These operations change no object's owner: the binding retains its original root and path,
  fresh/borrowed status, snapshots and read-only restrictions."**

  > The path keeps its classes too (section 4, "Typed junctions"). A narrowing is reached only with an object of its variant, so on an arm
  > where the narrowed local holds a path of another variant, which no execution reaches, the first field place, move or argument that
  > needs the variant is a junction that is not typed there: it forms no path from that path, and when the local is `Ref`, the state after
  > it is `⊥`. There the emitter's projection is its fallback `none`, never used on an execution (`docs/naming.md`, "Projection").

- **Section 4, the lattice sentence.** Replace "(the lattice is finite: a path has at most one step for each level of its root's type, which
  the dimensions of an array and the acyclic graph of the fields bound, and ..." with:

  > (the lattice is finite: every path is typed (below, "Typed junctions"), so it has at most the levels of its root's type, which the
  > dimensions of an array and the acyclic graph of the fields bound, and section 1's third limit checks it; and ...

- **Section 4, a paragraph after *Paths*:**

  > **Typed junctions (M6-T4b-f1).** A path names a place by field names and index expressions. Its *classes* are the types that the node
  > at its end can have, read from its root through its steps: a root's are its type's (the parameter's for `P(k)`; for `A(s)`, the array
  > type of a `newarray` or `multianewarray`, the class of a `new`, or the result type of a call's callee; the constant's for `S(F)`), a
  > node standing for its variants; a step reads only those classes of the path before it that are reference types (section 3): `.f` gives
  > the types of the fields named `f` that they declare, and `[e]` the element types of those that are array types. A path gets a step only
  > where a junction typed there forms it (below), and the place of such a junction takes only an object of a reference type (a callee's
  > shapes are typed from its parameter's type, so at a parameter of another type a call forms no step), so an open class among a root's
  > classes names no object that reaches a step. A
  > path is *typed* when each of its steps is a step of a class of the path before it that is a
  > reference type (section 3): a field that the class declares, or the element of an array type. In the first form of section 3.1 no root
  > and no reference field has a node type, so a path has one class unless its root is the result of a call that returns a node. Three
  > statements put the object at a path into a place whose class the IR names, and each is a *junction*, *typed* at the path when a class of
  > the place is a class of the path:
  > - a `field(b, C, f)` place, read or stored, at a path `p` of `b`: typed at `p` when `C` is a class of `p`;
  > - a move of `t`, bound to `(A(s))`, into the slot `q`: typed when a class of `A(s)` is a class of `q` (always, for a row: V-STORE-1);
  > - a reference argument, `Ref(p)` or `M(p)`, for a parameter of type `P`: typed at `p` when a class of `P` is a class of `p` (an array
  >   argument always is: V-CALL-1).
  >
  > A copy, a `return`, an `assign` of a local (a class flow or a narrowing) and the tests form no path and are not junctions; a move of
  > `M((A(s)))` into a nullable field (5.0) forms only its slot.
  >
  > *What a junction forms.* A junction forms paths from an operand's path `p` only where it is typed at `p`, and of those only the typed
  > ones: the field's `p ++ .f`, with its read or write and the target's path; the move's rewritten paths `q ++ [s₁ … sₙ]`, in bindings and
  > in held slots; a call's effects `p ++ w` (5.1, rule 4), for `M(p)` as for `Ref(p)`. A path that it does not form is *left out*: a binding
  > or group that would hold it is stale, a slot that a move would rewrite to it is held no more, and its read or write is not made, so it
  > stales nothing. That loses nothing that an execution does. At a junction that is not typed, with a `Ref` operand inside the scope below,
  > no execution reaches the statement; with an `M(p)` operand only null does, and null reaches nothing (5.0). A path of a root or a
  > parameter with several classes that is not typed names a field of another class than the object's. Otherwise the method is rejected: an unusable use is reported, a root of
  > an open class comes from a reported class flow (section 3), and a callee with an open parameter is outside S* (section 8). The paths of
  > 5.1's rule 3 and of covering are compared, never formed.
  >
  > *When no execution reaches it.* On every execution that reaches a statement, a `Ref(p)` local holds the object at `p` (C3). When the
  > classes of `p` are reference types, that object's class is one of them, or, outside `closed_world`, a class with no record below a leaf
  > class among them (C1; section 3, the leaf rule; for a path with a step, the junctions that formed its steps passed only objects of the
  > classes that its steps read, as above). A place whose classes are reference types takes only an object of one of its classes
  > or of a class below one (V-FIELD-1, and the verifier for the code that the lifter writes; a narrowing by 10f). A class of `p` that is
  > not one of the place's classes is not below one either, since its superclass is `Object`, `Record` or a node, none of which is a
  > reference type; and no class with a record lies between a leaf class and a class with no record below it (rule 4 of the class set). So
  > at a junction that is not typed at the path `p` of an operand bound to `Ref(p)`, where the classes of the place and of `p` are reference
  > types, no execution reaches the statement, inside `A` or outside it. The statement is judged in its state before as its rows say, with
  > what it forms as above: every report of its rows, its resolution facts, and the reads and writes at the paths that it forms. The state
  > after it is `⊥`. Nothing else ends the state at a junction: an `M(p)` local can be null on an execution that reaches it, and null
  > passes every reference place, so at a junction that is not typed at `p` its effects are left out as above and the state goes on; a place of an interface type takes any
  > object (JVMS §4.10.1.2), and a root of an open class holds an object of any class below it, so there the junction forms what it forms
  > as above and the state goes on. So every path of the state and every shape (5.1) is typed.

- **Section 4, *The write rule (KN4 (a′))*.** Replace "Every `store` whose base is usable calls `write(q)` for its slot `q`" with:

  > Every `store` whose base is usable and typed at its place (above, "Typed junctions") calls `write(q)` for its slot `q`

  In the same paragraph, replace "at `pₖ ++ w` for every argument bound `Ref(pₖ)` or `M(pₖ)`" with:

  > at `pₖ ++ w` for every argument bound `Ref(pₖ)` or `M(pₖ)` at which the typed-junction rule forms that path

  and after "...or `STATIC_ARRAY_WRITE`." add:

  > A move whose value is not typed at its slot is one of these stores: its write is made, and the typed-junction rule leaves out the
  > move's rewrite. A usable base that is not typed at its place forms no slot, and its store writes nothing.

- **Section 5, after the statement table's last paragraph ("Every reference heap-read row ...").**

  > The rows that form a path at a junction (a field read or a store through a field, a move, a call's effects) form only what section 4's
  > typed-junction rule forms. Where a junction is not typed at the path of a `Ref` operand, and the classes of its place and of that path
  > are reference types, the statement is judged as its row says and the state after it is `⊥` (section 4, "Typed junctions").

- **Section 5, *The iteration*: after "... is not monotone, so the *reasons* of a rejected method in a loop are those of this iteration and
  of no other order:"** (in the same paragraph, before "two implementations that follow it write the same set"):

  > a junction that is not typed adds no such step (its `⊥` is below every state, and a larger operand leaves out at least the paths that a
  > smaller one left out, whose bindings are stale);

- **Section 5.1, rule 4, *Effects*: after its first sentence.**

  > An effect is made only where section 4's typed-junction rule forms its path, for `M(pₖ)` as for `Ref(pₖ)`: an argument that is not
  > typed at its parameter has none. When that argument is `Ref(pₖ)` and the classes of the parameter and of `pₖ` are reference types, no
  > execution reaches the call: it is judged as these rules say, and the state after it is `⊥` (section 4).

- **Section 5.1, *Strongly connected components*.** Replace "(the steps are index steps of at most 255 dimensions and field steps of an
  acyclic graph of classes)" with:

  > (every shape is typed from its parameter's type, section 4, "Typed junctions", so it has at most that type's levels; section 1's
  > third limit checks it)

- **Section 9, *The resolution*.** Replace "(the state `⊥` comes from a certain throw or a certain branch, `docs/ir-spec.md` section 4)"
  with:

  > (the state `⊥` comes from a certain throw, a certain branch, `docs/ir-spec.md` section 4, or a junction that is not typed, section 4)

- **Section 12, a bullet after "The arm of a `nullcmp` that is dead for a `Ref` binding is analysed":**

  > - **A junction that is not typed forms no path, and at a `Ref` operand it ends the state** (section 4, "Typed junctions";
  >   M6-T4b-f1). Unlike the dead `nullcmp` arm, which runs on executions outside `A`, such an arm runs on none: a narrowing passes only an
  >   object of its variant, and a field place, a slot and a parameter of a reference type take only an object of their class. Its
  >   statements after the junction are judged by nothing; the emitter's projection there is its fallback `none` (`docs/naming.md`,
  >   "Projection"). An `M` operand, a place of an interface type and a root of an open class do not end it, since null and other objects
  >   pass there. Attack the classes of a path: a root whose object can be of a class that its type does not give (a leaf class, a call's
  >   result, a constructor's receiver, a value copied), an open class among a root's classes, a field named alike in two classes or in two
  >   variants of one node, a move that rewrites through a slot of another class, an `M` operand on an execution where it is not null, and
  >   the node at the boundary (M6-T4e).

Nothing else in the file changes. 5.0's "summary effects (rule 4) treat `M(p)` as `Ref(p)`" stays: the typed-junction rule forms an `M`'s effects
as a `Ref`'s, and `⊥` is no effect. `docs/ir-spec.md`, `docs/naming.md` and the promise do not change.

## 5. Each form read against coverage

| Form | Ends the documents? | Lifted manifests | Refuses what `main` accepts? | javac on a reachable arm | One statement, by construction? |
|---|---|---|---|---|---|
| **TJ (a) + (b) + TB (round 3, chosen)** | yes, `openflow` too; F4's and round 3's documents with `main`'s manifests | none move | no (3.6) | judged as today | yes: (a) at every junction, (b) at a `Ref` operand inside its scope, TB at one site, each step's classes from the reference types before it, a node's levels from its variants |
| TJ as round 2 worded it | yes, but a written document's typed path outgrows L through an open variant's field, and TB refuses the document (F4: `openvar`, `openvarOk`) | none | **yes**, `openvarOk`'s `ok`, with the whole document | as today | yes, but 3.5's induction fails at an open class of the path |
| Round 2 with F4's repair alone (an open node's levels 0) | yes, but a typed path follows a second reference variant's chain past L (`openvar2`, `openvar2ok`) | none | **yes**, `openvar2ok`'s `ok` | as today | yes, but L misses a node result's deeper variant (2.6) |
| TJ as round 1 worded it | yes, but on M6-T1e's checker an `M` route meets TB's limit (F3); its `⊥` premise fails at an interface place and an open root (O2) | none | no | as today | no: two readings of an untyped move (F1) and three of the reports (F2) |
| (N) a narrowing that keeps only the variant's paths (`⊥` for a `Ref` of another) | the three `sibling*` only; `flowloop` and `flowrec` need (C) too | none | no | as today, if an unusable source stays unusable | no: two rules for two routes, and the move and argument routes stay open |
| (C) a class flow's target takes a binding with no path | the flow loops; not `flowrec` (the argument keeps the caller's binding) nor a move's rewrite | none | no (the method is rejected) | n/a | no |
| (U) TJ, with an unusable target in place of `⊥` | yes | none | **yes**: `sibling` becomes REJECTED `AMBIGUOUS_PATH` | as today | yes; but a person's question |
| (Λ) the limit as a refusal, with no rule change (L plus the method's junctions) | yes, with no manifest | none | no | **no**: `siblingloop2` refuses its whole document, and every method of a class set with one such loop goes unjudged | not "a bound that the rules keep" |
| (P) a narrowing that refines a multi-path binding by class | yes, if with TJ | none | no | accepts more (`siblingloop2`) | it refines an unusable binding, which KN4 (b) refuses ("refines nothing") and whose soundness rests on event 3 (M6-T1e); a precision change for the person, not a bound |

The chosen form's outcomes, read from the text. Round 2 measured all but the last six rows (TQ2, TQ11, TQ12, TQ14), and round 3 changes none
of those. Its TQ17 measures the last six, of which round 2 measured `main`'s and its own (2.6).

| Document | `main` | Round 3 |
|---|---|---|
| `siblingloop` | no end | ACCEPTED, `reads []` (the body's first junction, `v.x`, is untyped: `⊥`) |
| `siblingloop2` | no end | REJECTED `AMBIGUOUS_PATH` (the head joins `P(0)` and `P(0).x`; the second pass leaves `P(0).x.x` out) |
| `siblingrec` | no end | ACCEPTED, `reads [p]` (the call's argument `P(0).x` is a `V1` for a `V2` parameter: `⊥`) |
| `sibling` | ACCEPTED, `reads [p]` | ACCEPTED, `reads []` (the dead arm ends at `v.x`) |
| `flowline3` | REJECTED `UNSUPPORTED_TYPE:Lt/C;` at lines 2, 3, 4 | the same, at lines 2 and 3 (line 3's read is untyped: its report stays, line 4 is after `⊥`) |
| `flowloop` | no end | REJECTED `AMBIGUOUS_PATH`, `UNSUPPORTED_TYPE:Lt/C;` |
| `flowrec` | no end | REJECTED `UNSUPPORTED_TYPE:Lt/C;` |
| `openflow` | no end | REJECTED `UNSUPPORTED_TYPE:Lt/C;` at lines 1 and 3, `AMBIGUOUS_PATH` at line 3 and with no line (the check): `t.D` is not a reference type, so (a) leaves `.g` out, and the loop's head joins a stale binding |
| `openline` | REJECTED `UNSUPPORTED_TYPE:Lt/C;` at lines 1 to 4 | the same, and `AMBIGUOUS_PATH` at lines 3 and 4 and with no line: 3.6's second difference |
| `g01`'s `dmv`, `dmvNew`, `dmvM` (F1) | ACCEPTED `writes [h]` | the same: the write at the typed slot `h.b` is made, the rewrite is left out, `⊥` |
| F2's two constructors of the value class `K` | REJECTED `NULLABLE_FIELD` at lines 3, 5, 6 | REJECTED `NULLABLE_FIELD` at line 3 (rule 2 at the junction's statement; `L` is in the state after it, `⊥`) |
| `vwrite` (O1) | no manifest: `IllegalStateException`, a value-class parameter in `W` | ACCEPTED, `reads []`, `writes []` (the dead write is at an untyped junction) |
| `iface` (O2) | REJECTED `UNSUPPORTED_TYPE:Lr/I;` at 1, `ALIAS_STORE` at 2 | the same: the place's type is an interface, outside (b)'s scope |
| `nrec` (F3, M6-T1e's checker) | still running at 20 s | ACCEPTED, `reads [p]`: the untyped `M` argument has no effect |
| `asq` (F3, M6-T1e's checker; section 9) | n/a | ACCEPTED, `writes [p]`: the call goes on, and the write after it counts |
| `openvar` (F4) | REJECTED `UNSUPPORTED_TYPE:Lr/V1;@1`, `UNSUPPORTED_TYPE:Lr/R;@3` | the same: `A(0).g` has `W` only, and line 4's junction at `R` ends the state |
| `openvarOk` (F4) | `ok` ACCEPTED, `t` as above | the same |
| `openvarB` (F4) | as `openvar` | the same |
| `openvar2` (round 3) | REJECTED `UNSUPPORTED_TYPE:Lr/V1;@1`, `UNSUPPORTED_TYPE:Lr/R1;@3` | the same: L = 4, `S`'s levels as `V4`'s, and the longest path is `y3`'s 3 steps |
| `openvar2ok` (round 3) | `ok` ACCEPTED, `t` as above | the same |
| `refvar2` (round 3) | as `openvar2` | the same |

**Needs a human: none.** The chosen form refuses no method that `main` accepts, and it changes no `instanceof` form on an arm that executions
reach. Its other changes are of two kinds. Some are the dead arms' and the written class flows'. The others are reasons added to methods
that `main` rejects, in written documents only. The plan's section gives the person a form that refuses what `main` accepts, or that javac's
forms need on a reachable arm. It gives the architect a form that keeps every manifest of a document that ends today. This form is
neither, as the review's O5 says: it refuses nothing, and it moves manifests only toward precision on unreachable code, or adds reasons to
rejected written documents. The brief of this round names the person's kinds: a promise meaning, a budget or limit, a governance file, or a
coverage trade in which `main` accepts what the form would refuse. This form is none of them. TB is a limit that no valid document meets,
and it takes in DF8's. (U) and (Λ) would have been the person's, and are not taken.

Round 3 changes two sentences of the text, TJ0's step and a node's levels, and neither makes the checker refuse more:
- The step reads fewer classes only at a root's open class. Only a method that is rejected anyway has such a root: by a reported class flow,
  or by a callee that returns a node and is outside S*. So the step can move only such a method's reasons, in 3.6's ways, and never its
  verdict: the flow's or the callee's reason comes before the junction. With F4's repair, round 2's TQ2, TQ4, TQ8 and TQ11 gave the same
  answers as without it.
- The levels decide only TB.

Round 2's form refused F4's documents, a method that `main` accepts included, so it made a trade that only the person could have made.
Round 3 gives those documents `main`'s manifests, and removes the trade.

## 6. What moves

- **Lifted goldens: none.**
  - No IR golden under `tests/fixtures/expected` has `"narrow": true`, a `test` or a `sealed` record. Round 1 found 0 of 5,766 files, and TQ3
    measured 1,922 IR goldens, with 0 narrowings.
  - Verified code has no unequal class flow between types (section 3).
  - TQ3 measured every manifest byte for byte, with equal resolutions, and a census with no untyped junction and no untyped path. Rounds 2
    and 3 change the analysis only at an untyped junction, at a multi-class root or parameter, at a root's open class, outside (b)'s scope,
    and in L. TQ3's census had none of the first four on the goldens, and no golden holds a node, so TQ3 is not run again. Round 2 ran it
    once more all the same, on its placed prototype, with the same result.
  - M6-T4c's activation is the first lifted document that narrows, and its dry run reads it (section 7).
- **Written documents.** These are the ones with a dead arm or a class flow followed by a junction on the flowed path.
  - *`review/M6-T4b`*. Round 1's prototype moved 20 lines: `b05` `t`, `c01` `dead`, `f01`'s four, `f02`'s `deadSame`, `g01`'s three and `h01`'s
    nine. With the write made (`TJ_WRITE=1`), the review counted 9. Round 2 keeps more of `main`'s at the junction's statement: the write,
    its resolution facts, and its typed reads and writes. Round 2's TQ4 measured 9, each a dead arm's: `b05` `t` and `c01` `dead` (`writes
    [a]` to `[]`); `f01`'s `deadK`, `deadR`, `deadEl` and `deadWb`, and `f02`'s `deadSame` (`reads` or `writes [a]` to `[]`); `h01`'s
    `pAfter` and `pOwn` (`reads [h]` to `[]`, `writes [h]` kept). `g01`'s three are as on `main` (F1). With F4's repair the same 9 lines
    move. Each is read against section 4.
  - *Check 5's model runs* (O3). They differ in `post` wherever `writes` moves, since `post` follows the written parameters. Every returned
    value stays as recorded. Round 2 measured 4 (`deadK`, `deadEl`, `deadWb`, `deadSame`). The reviewer step re-pins `models.txt` with
    `judge.txt`.
  - *Other sets.* Round 2's TQ6 ran the 104 sets with a `run.sh`. Besides `review/M6-T4b`, one moves by a reason that section 4 gives:
    `M4-T2b` `b19_class_flow_of_an_argument` goes from `W=[P0.x]` to `W=[]`, since the flowed argument's effect is left out. `M4-T1d`'s
    `t08d_flow_store_of_fresh` keeps its move fact now. The other reds were the scratch root's (`M2-T6a`, `M3-T13a`, `M5-t0warm`) or the 7
    patches that fail on context only (`M3-T18`, `M4-F4`, `M5-F3a`), which step 2b refreshes. A set whose line moves is re-pinned at
    section 7's reviewer step, and each moved line is read against section 4.
  - *Module tests.* Round 2's TQ5: `frontend/own` 428 of 428, and `frontend/emit` 128 of 130. The two are `ClosedTreesTest`'s dead-arm runs
    (`tagsConversions…`, and `deadSiblingFieldPaths…`'s `deadparamOnly`), `post` only. The builder changes each expectation that moves, in its
    note, read against section 4.
  - *Fixtures.* No written fixture today reads a dead arm or a class flow's later reasons (no group S file is waiting; fixture-format 6.2
    lists none). A header that M6-T4c's dry run finds decided by a dead arm's report goes to the test writer, to derive again from the
    amended text, never edited to match.
- **Catalog patches** (O4). TJ edits `loadField`, `storeField`, `move` and `call`, the functions that `own` patches plant in. The rule that
  keeps each patch's `+` and `-` lines is in section 7, step 2. Round 1's TQ7 measured every patch's outcome on the goldens as equal with TJ
  and without, for all 43. Round 2's TQ7 ran on its prototype placed by that rule: 36 apply as they are, 7 fail on context only, and none
  fails on a `-` line that TJ changed. 42 of the 43 give per-document manifest and resolution digests equal to the patched `main`'s. The
  43rd, `own-statics-store-into-owned-tree-allowed`, gives equal manifests and different resolutions on 3 goldens, and TJ2 read at the moved
  value's path makes them equal (3.2, O9). Triage's `--check-patches` line counts each patch's changed parts per fixture, so it does not see
  a resolution that moves. Section 7's review reads the digests.
- **No change** to any step, memo key, budget, share, cap, limit, count, seed or profile, the manifest's schema string, the promise,
  `docs/ir-spec.md` or `docs/naming.md`.

## 7. The steps, in order (branch `M6-T4b-f1`)

1. **Step 0** (reviewer, lane L; rule 1): the design, not an implementation. Round 1 rejected it (`baf38ef5`), and round 2 rejected the
   redesign (`dbc99557`). Round 3 runs the probes of section 8, and its record is appended to `docs/reviews/M6-T4b-f1.md`. The first line
   becomes "status: step 0 approved (round 3)" or "rejected (round 3)", never a bare approved. Round 3 is the last before the person (rule 1;
   R10 (c)). If it rejects, the operator asks the person whether to allow a fourth round, and the construct stays as `main` has it until then:
   M6-T4c's activation waits.
2. **Builder-trusted** (lane S; `frontend/own`, `docs/ownership.md`, `frontend/own`'s and, if TQ5 names any, `frontend/emit`'s module tests).
   - First `main` is merged (R10 (a)).
     - If it holds DF8, TB replaces DF8's paragraph and DF8's code at its site. If not, TB is written there (section 10).
     - If it holds M6-T1e, (a) acts at its sites too: the `M` arguments in `call`'s `refs`, the heap read's slot that `State.read` holds,
       and `move`'s rewrite of held slots. (b) acts at `Ref` operands only (section 10).
   - Then TJ0 to TJ4 and TB, as section 3 says, with section 4's sentences word for word. The sites of (a) are computed by 3.7's rule (R7).
     Two readings of the code are fixed here:
     - TJ0's step reads only the classes before it that are reference types, and a node's levels are the most of its variants', whether
       or not it is a type: read a node before openness (3.7);
     - TJ2 reads the classes of the moved value's path, not of its root alone (3.2, O9).
   - Module tests:
     - each junction typed and untyped, at a `Ref`, at an unusable binding, and inside and outside (b)'s scope. That is TJ1 read and store,
       TJ2 with one class and below a node's call result, and TJ3 at a reference-typed parameter and at an interface-typed one;
     - a move through a typed base whose value is untyped: its write is made, and the state after it is `⊥` (F1);
     - the reports at an untyped junction's statement: rule 2 at a copy of the receiver and at the receiver as an argument, and a call's
       `STATIC_ARRAY_WRITE` and `ALIAS_ARGS` for an `S(F)` argument beside an untyped one (F2);
     - an `M` argument for a nullable parameter, untyped at it: no effect, and the state goes on, the `as?` join included (F3). These tests
       need M6-T1e's code. If `main` does not hold it, they go with whichever of the two merges second (section 10);
     - O1's dead write through a value variant (`vwrite`): a manifest, and no internal error;
     - a root of an open class: the stale rule, and `openflow` ends;
     - a call's result of an open node: an open variant's field gives no step's classes (`openvar`, `openvarOk`), and two reference variants
       that declare fields of one name give L their deeper chain through the node's levels (`openvar2`, `openvar2ok`, against `refvar2`)
       (F4);
     - L counts an outline's `new` (O7);
     - TB at L and L + 1, for a path, a held slot once groups exist, and a shape of `Σ`;
     - a root with no type, which throws nothing;
     - the class-flow pass;
     - levels with a cycle of open classes, which are finite;
     - section 1's nine documents, ending with section 5's manifests.
   - What it keeps:
     - **the patches' changed lines** (O4). At its base, after `main`'s merge, the builder lists the lines of `frontend/own` that some hunk of
       `mutation/patches/` removes (its `-` lines), and the runs of lines between the first and the last changed line of each hunk. It
       locates each hunk as `git apply` does: by its preimage, its context and `-` lines matched exactly in the file, at the match nearest
       to its header's line. The header's line numbers alone are not used, since they are stale by up to 120 lines (round 2's O10:
       `own-off-alias-args-write-read`'s `@@ -519` lands at 639). TJ changes none of those lines and adds no line inside such a run. It puts
       its guards and checks around them, for example in `move` and in the callers. Then every patch applies as it is (`git apply --check`,
       nothing printed), or fails on context only, and step 2b refreshes it. The list is the builder's, computed at its base. At `fbc3c8e6`
       the reviewer computed it by that rule (`build/rv-t4bf1/r2/tq7/protect2.py`, not committed): 41 removed lines and 48 runs. Among the
       removed lines are `move`'s `write(q, line)`, its `Binding killed` line, the move's last `return new Binding(…)` and `call`'s effect
       lines. Its placement changed none of them and added no line inside a run (round 2's TQ7);
     - every `frontend/own` member that a file under `tests/fixtures/review` names or reflects on keeps its signature (the M6-G4 note's
       DF8 rule, computed again at its base, with round 3's O1 additions);
     - every exact plant text that a review set searches in `frontend/own` occurs as often as before. That is `review/M4-T1d`, `M4-T2b`,
       `M4-T16d` and `M5-T1b` by M6-G4's round 3, computed again by rule. Round 1's placement broke three: `M4-T1d` `nullFieldOff`, and
       `M4-T2b` `callRule2Off` and `resultIsParam`. Their texts are `storeField`'s null-value `return st`, rule 2's condition line in
       `call`, and `allocate(…)`'s call lines. Round 2's O10 notes that these are plant texts, not lines that a hunk removes, so this rule
       keeps them and the patch rule does not. Round 2's placement kept all 75 plant texts that the sets search (TQ7).
   - Acceptance:
     - `./gradlew -q :frontend:own:test :frontend:emit:test`;
     - the patch check above;
     - `bin/achates fixtures build --out build/fixtures && bin/achates fixtures golden`: every golden as before.

   No gate. Its line: `M6-T4b-f1 · trusted step done; the reviewer step on the review sets next` (or the builder's 2b first).

   2b. *Builder*, only if step 2 listed patches that fail on context: it refreshes them (the same `+` and `-` lines, only context and line
   numbers changed; the precedent is `plan/M5-tasks.md`, M5-F3b-f3, step 1b), then the patch check again. A patch whose `-` lines TJ
   changed is no 2b's: it is a stop of step 2, back to its builder.
3. **Reviewer step on the review sets** (lane L): every set that TQ6 named, and any that the builder's run finds red, re-pinned by its
   owner's role, each moved line read against section 4 and listed in the set's README.
   - That includes `review/M6-T4b`'s `judge.txt` and `models.txt` (section 6, O3).
   - It adds O1's `vwrite` to `review/M6-T4b`, whose expectation the reviewer derives from the amended text.
   - No set is loosened. A line that moves for a reason that section 4 does not give is a finding.
4. **Triage** (lane T): `bin/achates mutate --targets own --check-patches`, once, alone, with the load sampled. Each `own` patch applies,
   compiles and changes the parts it changed on `main`; a difference is a finding. Then one gate, then the Done line, then
   `docs/reviews/M6-T4b-f1.md` with `status: requested` and the range `main...M6-T4b-f1`.
5. **The review** at `ops/finish`. It reads the trusted diff against section 4 and TJ0 to TB, the patches, and step 3's re-pins. Step 4's
   `--check-patches` does not see a resolution that moves (O9). So the review also compares, for each `own` and `ir` patch, the per-document
   manifest and resolution digests on the IR goldens, with TJ and without. That is round 2's TQ7, with its drivers in `build/rv-t4bf1/` if
   they are kept, or written again from the review's "How". The affected deep runs on lane T after the approval, alone or in an `M6-W<n>`
   stack (decision "M6-runs", item 1 (a)).
6. **`ops/finish M6-T4b-f1`**, before M6-T4c's activation and its dry run.

## 8. Probes for step 0, round 3 (seconds to minutes, in `build/`; no store, gate, review set as a record or `mutate`)

Round 2's list is in `git show c3b05faa:docs/notes/m6-t4b-f1.md`, section 8, and its results are in the review. The prototype is round 2's,
placed by section 7's rule (`build/rv-t4bf1/proto2/graft4.py`, the root `build/rv-t4bf1/r5root`). Round 3 amends it in three places, each
with a switch that plants round 2's reading back:
- TJ0's step reads only the reference types (`TJ0REF=1` becomes the default; `TJ_PLANT=tj0all` is round 2's step);
- `levels` reads a node before openness, so an open node's levels are its variants' (`TJ_PLANT=openzero` is round 2's 0);
- TJ2 reads the moved value's path (`TJ_PLANT=tj2root` is round 2's root).

It is placed by section 7's rule again. Round 2's switches stay, and so does `r2/t1e/graft1e2.py` for M6-T1e's checker, amended in the same
three places.

**Not run again.** Round 3 changes the analysis only at a root whose classes include an open class, in L, and at a planted move of a
binding with a step (section 5). So these results stand:
- TQ1, the finding on `main`;
- TQ3, the goldens. Its census found no untyped junction, no multi-class root and no open root, and no golden holds a node;
- round 2's TQ4, TQ5, TQ7 (but for TQ20), TQ9, TQ10, TQ12, TQ14, TQ15 and TQ16. With F4's repair, round 2's TQ2, TQ4, TQ8 and TQ11 gave the
  same answers, and `review/M6-T4b` is among them;
- TQ6, but for a set that holds a document with a call's result of an open node, or a class flow from an open class, before a junction. Run
  only those, if the census (`TJ_LOG`) finds any.

**Run on round 3's prototype:**
- **TQ17, F4's documents and round 3's.** `openvar`, `openvarOk` and `openvarB` (`build/rv-t4bf1/r2/p16.py`), and `openvar2`, `openvar2ok`
  and `refvar2` (`build/t4bf1-r3/p17.py`). Each ends with section 5's manifest, `main`'s, with TB on and off.
- **TQ2 and TQ11 again.** Section 1's nine documents and round 1's: section 5's manifests.
- **TQ8 again, and a new batch (TQ18).** Round 1's 800 (`gen8.py`), round 2's 300 (`gen8b.py`), and a batch of multi-class roots:
  - call results of nodes, open and not, whose reference variants declare fields of one name with chains of different depths;
  - open variants with fields of reference types;
  - class flows that follow either chain, in lines, in loops and in a recursion through an argument.

  Every document ends, TB is never met, and no path is longer than the most levels of its root's reference classes. On the documents
  that `main` ends, no method that `main` accepts is refused, and the reasons move only in 3.6's three ways.
- **TQ13 again.** The 300 documents on M6-T1e's checker with round 3 (`gen13.py`): every one ends, TB is never met, and no method that
  M6-T1e's checker accepts is refused.
- **TQ19, plants.**
  - `tj0all`: `openvar` and `openvarOk` meet TB's limit (F4);
  - `openzero`: `openvar2` and `openvar2ok` meet it, and `refvar2` does not;
  - L without the call results' types: `openvar2` meets it (O11);
  - L without the `new`s: nothing moves on TQ17 and TQ8 (O11's first-form claim).
- **TQ20, O9.** `own-statics-store-into-owned-tree-allowed` applied to the amended prototype: per-document manifest and resolution digests
  on the 1,922 IR goldens, equal to the patched `main`'s. With `tj2root`, the 3 goldens that round 2 found differ.
- **O8, O10, O12.** Read: 3.6, section 7 (step 2) and 3.3 against the review's observations.

## 9. Forms not taken

- **(N) and (C), at the entry points.** Each closes one route, and the class flow alone has six entry points (2.3). Together they are two or
  more rules where TJ is one. A route that neither names (a move's rewrite under a slot of another class, an argument's composed shapes)
  stays open: `flowrec` does not end under (C).
- **(U), an unusable target in place of `⊥`.** It is sound, but it refuses `sibling`, which `main` accepts. The arm runs on no execution, and
  `⊥` is that fact, which the emitter already uses.
- **(Λ), the limit as the whole answer.** A generous limit keeps every manifest of a document that ends today. But it gives no manifest to
  any document with a javac loop like `siblingloop2`, which is every method of its class set. It is also not a bound that the rules keep.
- **(P), a precise narrowing.** It would accept `siblingloop2`. It refines a multi-path binding, which the text refuses at its tests (KN4
  (b)), and whose soundness needs event 3 (M6-T1e's code). It is a coverage gain for the person to ask for, not a bound.
- **A class in every field step** (`PathStep.Field` with its class). Paths would then compare differently: two equally named fields of two
  variants are one path today (`ClosedTreesTest`). Review tools also construct `PathStep` and `Path`. TJ0's classes read the same
  information from the root without a new record.
- **F1's other reading: no write at an untyped move** (the review's example sentence). It is sound and more precise, since no execution
  writes there. But the value would then decide whether a write happens, and KN4 (a′) says that it never does ("The value decides the
  subsequent move/copy/null effect and reports, never whether a write happened"). That reading also moves 11 more lines of `review/M6-T4b`
  and one more emit test (the review's table). Under round 2 the slot is typed, so its write is formed. Only the rewrite, the move's own
  path, is left out.
- **F2's list of reports** (round 1's 3.3). A list of reports is a second statement of the rows, and it had already drifted: it left out
  rule 2 and the `S(F)` call reports. Round 2 states the rule once: every report of the statement's rows, in its state before.
- **F3's first form: `⊥` at an admitted `M` argument** (the review's first suggestion). It is unsound. In `asq` (on M6-T1e's checker; the
  tree of section 1 with `V1 {int n}` owned):

  ```
  f(V1 p) { S s = p; V2 v = null; if (test(V2, s) != 0) { v = narrow s; } int r = rec(v); check.nonnull p; p.n = 5; return r; }
  rec(V2? q) { return 0; }
  ```

  `v` is `M((P(0)))`, a `V1` path, at the call. The call is not typed at it, and it is reached on every execution, with `v` null. `⊥` there
  would drop `p.n = 5`, and the manifest would say `writes []` while the JVM writes `p`. This is javac's
  `V2 v = s instanceof V2 w ? w : null;` and kotlinc's `val v = s as? V2`, once M6-T4c lifts the narrowing. The review's argument, "a
  narrowing is reached only when it is non-null", holds of the narrowing. It does not hold of the join after it. Round 2 takes the review's
  second form: no effect from that path, and the call goes on.
- **O2's other repair: `⊥` outside the scope, "by choice", since the method is rejected anyway.** Then `⊥` would mean two things, and
  section 9's "the statement runs in no execution" would be false for it. It would also drop `iface`'s `ALIAS_STORE` on a call that every
  execution reaches. Under (a) alone, `iface` keeps `main`'s manifest. `AMBIGUOUS_PATH` is added only on a written document's open root.
- **F4's measured repair alone, with an open node's levels 0** (round 3). It is the review's repair (`TJ0REF=1`), and `openvar2` shows that it
  is not enough (2.6): L misses the chain of a node result's second reference variant, and TB refuses a document with a method that `main`
  accepts.
- **A step's classes from the junction's place only** (round 3). `p ++ .f` would get only the type of the place's field `C.f`, the most
  precise reading, and `openvar2`'s path would stop at `V1`'s chain. But a path does not record the junction that formed it. Paths name
  fields by name (2.1), and two junctions with different places can form one path, on two arms that join. It would need the class in the
  step, which the next form weighs. TJ0's classes are read from the root alone, and they contain the place's field type.
- **L from each root's classes, in place of the types of the method's statements** (round 3). TB reads no root's type (round 2's F3 lesson,
  3.7). L is read from the method's record and the class records. The node's rule gives L a root's classes all the same: a node result's
  type is among L's.
- **An open node's levels as 0, with L counting each variant of a node that a call returns** (round 3). That is two rules where the node's
  rule is one, and the variants' levels are what TJ0's classes of the root need.

## 10. Shared with other branches

- **M6-G4 (DF8).** TB is DF8 with field steps and shapes. On a document fixture (DF2) L = D, and every path is an array path, so DF8's
  outcomes on document fixtures stand, and round 1's F1 stays closed. The M6-G4 note, section 11: "whichever merges second" makes one
  statement.
  - *If M6-G4 merges first* (its trusted step is being built), M6-T4b-f1's builder merges `main` and replaces DF8's paragraph and check
    with TB. DF8's module tests change where TB differs: a path with a field step is now read, at L. Its message keeps "array path" for
    index-only paths.
  - *If M6-T4b-f1 merges first*, M6-G4's builder, at its next merge of `main`, keeps TB in place of DF8. TB is DF8 on DF2's documents. Its
    reviewer reads the two as one. The operator's next continue line for M6-G4 carries this sentence (it is on this branch only until
    then).
- **M6-T1e (copy groups, `M` bindings, KN4).** Held slots are paths, and TB reads them as DF8 does. M6-T1e's code has these sites:
  - `call` puts `M` arguments into `refs`;
  - `State.read` holds a heap read's slot;
  - `move` rewrites held slots;
  - `maybeMove` forms only the slot.

  Whichever of the two merges second applies (a) at every one of them, and (b) at `Ref` operands only, never at `M` (F3).
  - *If M6-T1e merges first* (it is approved and waits for its gate), M6-T4b-f1's builder does this after its merge of `main` (section 7,
    step 2). Its F3 module tests come with it.
  - *If M6-T4b-f1 merges first*, M6-T1e's builder does it at its next merge of `main`. That is a trusted change after M6-T1e's approval,
    so its reviewer reads it in a limited round before M6-T1e's gate. The operator's next continue line for M6-T1e carries this sentence.
- **M6-T4c.** Its activation and dry run wait for this merge (its section). Its dry run reads group S's headers against the amended text.
- **M6-T4e (a node at the boundary).** TJ0 already reads a node as its variants, and (b)'s scope already takes a node-typed place by its
  variants. A node's levels are already its variants', whether or not it is a type (round 3). M6-T4e's design restates TJ0 to TJ4 for a
  node-typed parameter, field and result, and 3.4's last row. It also restates the step's classes for a field of a node type, which the
  first form has no use for, since KS7 keeps a node out of a field. The `Own` view of `Heap.access` rests on the same first form (M6-T4b's
  review, round 3, O17).
- **M6-T4a-f1 (recursive trees, KS2.6).** A node-typed field of its own tree makes the field graph cyclic. Its design must give the levels
  a bound that TB can check, or state the limit it meets.

## 11. Changed, and not changed

- **Changed (trusted, at step 2):**
  - `docs/ownership.md`, by section 4's sentences: sections 1, 3 and 3.1; section 4 (the lattice sentence, a paragraph after *Paths*, the
    write rule); 5, 5.1, 9 and 12;
  - `frontend/own`: TJ0 to TJ4, and TB, which takes in DF8;
  - module tests.
- **Changed here (round 3):**
  - this note, in place;
  - decision "M6-T4b-f1-r2", and a marker on decision "M6-T4b-f1-r1";
  - `plan/M6-tasks.md`: the section "M6-T4b-f1 · designed", and the step 0 lines under "Commands";
  - `STATUS.md`.

  Round 2 changed the same files, with decision "M6-T4b-f1-r1" and a marker on "M6-T4b-f1, the design".
- **Not changed:**
  - the promise, `docs/ir-spec.md`, `docs/naming.md`, `frontend/{ir,lift,structure,emit,kotlin}` main sources and `lean/`;
  - every budget, share, cap, limit, count, seed and profile;
  - the gate's steps and keys;
  - every fixture and golden;
  - `PLAN.md` and `RUNBOOK.md`;
  - the section "M6-T4b-f1 · [trusted]" and M6-T4c's line, ported from branch M6-G4.

## 12. The findings and observations of rounds 1 and 2, and their answers

Round 1's, answered in round 2. Round 3 keeps each answer. Where a round-2 observation corrects one, the second table says so (O4's list, by O10).

| Round 1 | What it found | Round 2's answer | Where | Checked by |
|---|---|---|---|---|
| **F1** | The amended write rule ("usable and typed … whatever its value") and the paragraph ("forms no … write") disagreed on a move whose value is untyped: `dmv` `writes [h]` or `[]` | One rule: (a) leaves out only paths that are not typed, so the typed slot's write is made and the rewrite is left out; (b) makes the state after it `⊥`. The write rule says so in one sentence. The other reading is weighed and not taken | 3.3, section 4 (the write rule), section 9 | TQ11 (`g01`), TQ4, TQ5 |
| **F2** | The reports at an untyped junction's statement were given three ways; on F2's constructors rule 2 decided the verdict | One rule: the statement is judged in its state before as its rows say, so it makes every report. There is no list. `L` and `DA` are state, in the `⊥` after it | 3.3, section 4 ("When no execution reaches it"), section 9 | TQ11 (`rule2`), TQ15 |
| **F3** | TJ4 did not cover an `M(p)` argument. On M6-T1e's checker `nrec` met TB's limit | (a) covers every operand, `M` included: an untyped `M` argument has no effect. (b) is for `Ref` only, since `⊥` at an `M` is unsound (`asq`). Section 10 names M6-T1e's sites for whichever merges second | 2.5, 3.3, 3.4, sections 4, 9 and 10 | TQ12, TQ13, TQ9, TQ10 (`mbot`) |
| **O1** | `main` gives no manifest on a dead write through a value variant (`vwrite`: `IllegalStateException`) | Closed by construction. A path rooted at a value-class parameter is typed, so it ends at a value class, and rule 4 refuses every store into one outside its constructor's receiver. A callee's write shape at such an argument is typed from a value-class parameter (by induction over S*). So the entry's check holds. A module test, and the reviewer step pins `vwrite` in `review/M6-T4b` | 3.5, section 7 (steps 2 and 3) | TQ11 |
| **O2** | "Reached by no execution" is false at a place of an interface type (and of a class with no record) | (b)'s scope: the classes of the place and of the path are reference types. Outside it, (a) alone applies and the state goes on. Round 2 also found the root side: a root of an open class (`openflow`, which does not end on `main`) | 2.5, 3.3, 3.4, section 4 | TQ11 (`iface`), TQ14, TQ10 (`noscope`) |
| **O3** | Check 5's model runs move in `post` wherever `writes` moves | The note says so now (section 6). The reviewer step re-pins `models.txt` with `judge.txt`. F1's answer keeps more writes, so fewer move | sections 6 and 7 (step 3) | TQ4 |
| **O4** | 21 of 43 patches did not apply to the review's placement: 8 because TJ changed their changed lines. Three plant texts changed | A rule, computed at the builder's base: TJ changes no line that a hunk removes and adds none inside a hunk's changed run. The review's four placements are what it names at `fbc3c8e6`. A context-only failure goes to 2b, and a changed `-` line stops step 2 | section 7 (steps 2 and 2b) | TQ7 |
| **O5** | Manifests of documents that end today move, toward precision. The form is neither of the plan's two kinds | Recorded. The form refuses nothing that `main` accepts, and is none of the person's kinds in this round's brief. Round 2 moves fewer manifests than round 1. It adds `AMBIGUOUS_PATH` only to rejected written documents with an open root | 3.6, section 5 | TQ8, TQ11 |
| **O6** | A dead copy into a value-class field is no junction, and its arm goes on | Stated in the text: a copy, a `return`, a local's assignment and the tests form no path and are not junctions | 3.2, section 4 | TQ4 (`h01`'s `vDead`) |
| **O7** | L must count the outlines' `new`s and calls | TB's paragraph says "in its body and in its outlines' bodies" | 3.7, section 4 | TQ16 |

Round 2's, answered in round 3.

| Round 2 | What it found | Round 3's answer | Where | Checked by |
|---|---|---|---|---|
| **F4** | TJ0 took a step's classes from every class of the path, an open one included; a call's result of an open node then gave a typed path of 4 steps against L = 3 (`openvar`), and TB refused the document, `openvarOk`'s accepted `ok` included | Two sentences. A step reads only the classes before it that are reference types: a step is formed only at a junction whose place passes only such objects. A node's levels are the most of its variants', whether or not it is a type. Round 3's `openvar2` shows that the first alone still refuses a document: two reference variants declare `g`, and L missed the deeper chain. A typed path is then bounded by its root's reference classes, and the root's type, which L counts, has their levels | 0, 2.6, 3.1, 3.5, 3.7, section 4 (TB's paragraph, the typed-junction paragraph), section 9 | TQ17, TQ18, TQ19 (`tj0all`, `openzero`) |
| **O8** | A third way a rejected method's reasons move: when a dead tail held all its own reasons, the method is in S, and section 8's `UNKNOWN_EXTERNAL` appears; "the verdict does not change" was false of O5's REJECTED to ACCEPTED methods | 3.6 names three ways and states the verdict's rule: REJECTED to ACCEPTED through a dead tail only, never ACCEPTED to REJECTED. It also records that section 8's sentence does not say whether a method outside S gets `UNKNOWN_EXTERNAL` beside its own reasons. `main`'s checker does not, and TJ changes neither | 0, 3.6 | TQ8, TQ13 (read) |
| **O9** | `own-statics-store-into-owned-tree-allowed` moves `S(F)[i]`; TJ2 read at the root (`[[I` against the slot's `[I`) ends the state, and 3 goldens' resolutions differ from the patched `main`'s, which `--check-patches` does not see | TJ2 reads the moved value's path, which is `(A(s))` on every move of the rules; the builder codes it so. Section 7's review compares the patches' digests, since `--check-patches` counts parts per fixture | 3.2, 6, section 7 (steps 2 and 5) | TQ20 (`tj2root`) |
| **O10** | The patch rule must locate each hunk as `git apply` does (headers stale by up to 120 lines); the note's list at `fbc3c8e6` named wrong lines, left out removed lines that TJ is likely to touch, and held two plant texts | The rule says how a hunk is located, and the list is the builder's, computed at its base. The reviewer's computation at `fbc3c8e6` (41 removed lines, 48 runs) is cited as a measurement. The three plant texts are under the plant-text rule | section 7 (step 2) | round 2's TQ7 (read) |
| **O11** | L's `new`s and call results never bind | True of a root with one class, as a `new`'s always is. False of a node's result: the path can follow another variant's chain, and only the result's type, of its variants' levels, makes L count it (`openvar2`). L keeps both | 3.5 | TQ19 (L without the call results; without the `new`s) |
| **O12** | The note's 3.3 said that an untyped move makes the state `⊥` without (b)'s scope | 3.3 gives the scope as section 4 does: inside it `⊥`, outside it the state goes on (`openmove2`) | 3.3 | read |
