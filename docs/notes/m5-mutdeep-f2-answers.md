# M5-mutdeep-f2: which of RunCatalog's lines `main`'s CLI runs as listed (2026-10-14)

Evidence for decision "M5-mutdeep-f2, step 1, the person's answers on R2 and on which lines A runs" (read 1). The person answered (1): for K1 and K5a together, A runs Λ_W and every one of Λ_R's control and stand-in lines that `main`'s CLI runs as listed. The question had said that this was "today the smoke conformance line". This note measures the rule on the head.

## What the probe does

`m5-mutdeep-f2-answers/probe.py`, run from the worktree, takes 4.7 s. Its output is `probe.out`.

- It lists `mutate --list-commands --targets all` at `--tier quick` (702 rows) and `--tier deep` (466 rows) from the worktree's install, with `ACHATES_NO_REBUILD=1` and a private store beneath `build/`. The listing starts no child.
- It keeps every row that is not a mutant's: the `control`, `shared`, `mc2-control`, `mc2` and `mc2-dump` roles. That leaves 14 distinct word lists.
- For each word list, it reads the merge base's sources (`e9e38f2b`). The subcommand must exist there. Every option word must be among the `@Option` names of that subcommand and of its `@Mixin Common`, hidden ones included.

## Result

Base runs **9** of the 14 as listed:
- `fixtures build --root <root> --out <built>`;
- `fixtures dump --root <root> --built <built> --out <out>` (the shared dump and MC2's);
- `conformance --root <root> --cases <cases> --ops all --profile {smoke,quick,deep} --mutation-rows`;
- `diff --root <root> --built <built> --method all --profile {smoke,quick,deep} --mutation-rows`;
- `diff --method all --profile smoke --mutation-rows --root <root> --built <built>` (MC2's word order).

**5** are B's alone:
- `evidence ... --mutation-rows` at smoke, quick and deep, because base's `EvidenceCommand` declares no `--mutation-rows`;
- `mutation-tool --root <root> AchatesProof.{Array,Runtime}`, because base has no `mutation-tool` subcommand.

## What this reading is not

- It reads source text, so it is a first check. The builder's rule reads the same thing from A's install, through picocli's model of its commands, and never types the list.
- It judges no key. A's added lines mostly read what Λ_W's lines keep, and K2's and K4's walks measure that.
- Its one cross-check: f2's `GeneratedDump` compiles with `DiffUnits.seedSetCompilers()`, the differential's own compilers.
