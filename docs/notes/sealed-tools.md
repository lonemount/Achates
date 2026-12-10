# The tools that read the runtime's text, on `sealed def`

Architect, 2026-10-03, branch `M3-D2` (decision "D2 sealed", item 6). Since M3-D2spike (merged at `4423aed`) every operation of
`lean/AchatesExec/Java/{Prim,Conv,Bool,Cmp}.lean` is written `sealed def f …` (36 of them). Two untrusted tools read those files
as text and look for a line that starts with `def`. Neither knows the new keyword. Both probes below ran on `main` at `afefb50`,
in a scratch directory (`/tmp/m3d2probe`). They compile the tool's own source with `javac` and call it, with no Gradle build and
no change to the tree.

## `achates affected` (`frontend/affected`, `LeanSource`, `RuntimeChange`)

`LeanSource.parse` cuts a module into commands at the lines that start with a keyword it knows (`COMMAND`: `def`, `abbrev`,
`theorem`, `namespace`, `open`, the modifiers `private`, `partial`, … and others). `sealed` is not in that list. So each line
`sealed def f …` continues the command before it, and that command is `namespace Java`. The 25 operations of `Prim.lean` are
read as part of the name of a namespace. They are neither named definitions nor context.

```
LeanSource.parse("AchatesExec.Java.Prim", <Prim.lean>):
decls: 5   (JInt, JLong, JByte, JShort, JChar)
context: 0
```

`RuntimeChange.compare(before, after)`, with `after` the same file and `ishl`'s mask changed from `31#32` to `63#32`:

```
text changed: true
dirty: []
```

So a change to the body of an operation marks no definition dirty. These consumers then select nothing for it:
- `achates diff --affected` (t0's smoke differential, `AFFECTED=1 make deep`);
- `achates conformance --affected` (`AFFECTED=1 make deep`);
- `achates affected --list …`;
- M3-T13a's keys, which plan/M3-tasks.md bases on "the rules of `achates affected`, from the same code".

An added module or an added `import` is still context, so it taints its importers. That is why M3-D2spike's own change selected
every method (4,685, `docs/notes/d2-spike.md`). After that change, an edit inside a `sealed def` is invisible.

Today's gate is not misled. Its whole-tree memo and the differential's key hold the hash of every `AchatesExec` source
(`execHash`; decision "M3-plan", item 4), so every runtime change reruns every method there.

The fix belongs in the reader. A line `sealed def f …` is the named definition `<namespace>.f`, with the text of that command. A
generated module mentions `_root_.Java.f`, and the suffix rule maps that mention to the definition `Java.f`. The companions
(`Java.f.real`, `.holder`, `.csimp`) are made by the macro and have no text of their own. The macro's module
(`AchatesExec/Java/Sealed.lean`) is context for its importers, as it is now.

## The mutant runner (`mutation/RunCatalog.java`, `apply`)

A `replace-def` entry names `target = "Java.f"`. `apply` looks inside `namespace Java` for a line that matches
`^def f(\s|$|\{|\()`. A line `sealed def f …` does not match, so `apply` finds no definition and throws:

```
RunCatalog.apply(lean, Mutant("ishl-mask-63", "runtime", "Java.ishl", "replace-def",
                              "def Java.ishl (a s : JInt) : JInt := a <<< (s &&& 63#32).toNat", …))
error: no definition of Java.ishl in lean/AchatesExec
```

(The probe made its own `Mutant` record with the replacement of the catalog's entry `rt-ishl-mask6`.)

81 of the 83 `replace-def` entries of `mutation/catalog.toml` target an operation of `Java`, and every one of them now fails this
way. The other two target `JExn.arithmeticException`, a plain `def`. `--self-test` passes because it never applies a mutant to the
real tree.

Making the match accept `sealed def` is not enough. The runner would then write the catalog's replacement (`def Java.f …`) as a
plain `def`, and two other things would fail in its place:
- `AchatesProof.Sealed` would fail the library build ("a plain `def` directly in `Java`");
- a `partial_fixpoint` package could fail in the kernel again.

Either way the mutant would count as killed for a reason that is not the changed behaviour. So the runner keeps the operation
sealed. It replaces the body of the `sealed def` and leaves the keyword in place. The catalog's text stays `def Java.f …`: the test
writer writes a replacement from `docs/naming.md` and never sees the keyword.

## Where it goes

M3-T17 (builder, untrusted; `plan/M3-tasks.md`) fixes both tools. It merges before M3-T13a and M3-T2 (their keys and their
`AFFECTED=1 make deep` read the runtime this way) and before M3-T15a, which runs the mutants.
