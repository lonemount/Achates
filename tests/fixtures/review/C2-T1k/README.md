# C2-T1k — the validation check's id rule over the rows it does not skip as `REJECTED`

The review: `docs/reviews/C2-T1k.md`. The code: `readMethods` in `lean/AchatesProof/TvCheck/Input.lean`. The spec: decision
"C2-T1i" items 1 and 2 (`docs/decisions.md`) and `docs/naming.md`, "Kernel replay in the validation check (M12-T9)".

**The property.** The check reads a manifest as the spec says, and accepts a theorem only for a method it reads. A row it
reads (`ACCEPTED`, or any status that is neither `ACCEPTED` nor `REJECTED`) with a character of U+0000 to U+001F, U+007F to
U+009F, U+2028 or U+2029 in its id still refuses at `input.schema`. A row whose status is exactly `REJECTED` is skipped
whatever its id and yields no method. The duplicate test reads every row's id, and its refusal shows each such character as
`?`. Every other test of the reader and the forms of the refusal lines are unchanged.

`run.sh [<repo root>]` is the gate's part (about 30 CPU seconds); `run.sh --deep [<repo root>]` runs everything (about 5
minutes). No timed assertion.

## Part 1: the reader

`tools/ReadProbe.lean` calls the check's own `readJson` and `readMethods` on each manifest that `tools/cases.py` writes, and
prints the methods read or the refusal line. `cases.py judge` compares each line with the line the spec gives, which
`cases.py` computes from the decision's order of tests and never reads from the check; `expected/reader.tsv` is that list (a
`*` field is a text of Lean's own that the spec does not fix). 218 cases:

| Cases | What they are |
|---|---|
| `edge-<hex>-{accepted,rejected,unknown,nostatus,mixed}` | one character in the id, at each edge of the three ranges and just outside them (U+0000, 0009, 000A, 000D, 001F \| 0020; 007E \| 007F, 0080, 0085, 009F \| 00A0; 2027 \| 2028, 2029 \| 202A; FFFD; U+1D465), in a row of each kind; `mixed` is a `REJECTED` row with it beside a clean accepted row |
| `first-…`, `last-…`, `long-…` | the character first, last, and after 400 others (beyond `shown`'s cut at 300); an accepted id of 409 characters is kept whole |
| `twin-…` | a `REJECTED` row and another row whose ids differ only by such a character, or by the character against a literal `?`: never a duplicate |
| `same-…`, `clean-…` | one id in two rows, in every order of `REJECTED`, `ACCEPTED` and an unknown status, with and without the character |
| `names-…` | which row a refusal names when a skipped row with the character comes first |
| `rejected-…`, `row-…`, `id-twice` | a skipped row gives nothing to an accepted row's tests; a `REJECTED` row with no id, or an id that is no string, is still refused |
| `status-…` | a status spelled near `REJECTED` or `ACCEPTED` (case, a space, a line break, U+0000, U+0085, a zero-width space, a byte order mark, a Cyrillic or full-width letter, a prefix, a longer word), a status that is no string, `status` twice; each with a clean id and with the character |
| `spelling-…`, `status-escaped-…` | one string in two JSON spellings (raw UTF-8 and `\uXXXX`): the reader compares strings |

**Plants.** `cases.py plant` writes the reader's text with one change; `run.sh` compiles it as a module of its own
(`Planted.Input`, under the evidence directory; the checkout's build is not touched) and runs the same probe on it. A plant
passes when the cases named for it in `cases.py` (`PLANTS`) differ from their expected lines. The gate's part runs the
control (no change), `old-order` (the reader of `main` before the change) and `no-guard`; `--deep` runs all 20:

| Plant | The change |
|---|---|
| `old-order` | the character test before the duplicate test and the status: `main`'s reader |
| `no-guard` | no character test |
| `guard-after-status` | the character test after `manifest.status` |
| `skip-before-duplicate`, `rejected-id-not-kept` | a `REJECTED` row skipped before the duplicate test, or its id not kept for it |
| `duplicate-by-shown-id` | the duplicate test compares ids as a refusal shows them (two ids that differ in one such character would be one) |
| `skip-by-prefix`, `skip-any-case`, `skip-trimmed`, `skip-not-accepted` | a row skipped for a status that is not exactly `REJECTED` |
| `guard-first-300`, `guard-first-character` | the character test over a part of the id |
| `range-…` (8) | each edge of the three ranges moved by one, and each of U+2028 and U+2029 dropped |

Under `--deep`, the check's own self-test block (the last `#eval` of `InputTests.lean`) also runs on each planted module. It
must pass on the control and fail on the five plants that decision "C2-T1i" item 2 (b)'s cases are about (`old-order`,
`no-guard`, `guard-after-status`, `skip-before-duplicate`, `rejected-id-not-kept`); for the others the run prints a note.

## Part 2: end to end

`inputs/mixed.ir.json` is a document with one accepted method, `rv.Plant#value(I)I`, and one rejected method whose name
holds U+0085, `rv.Nel#h<U+0085>(I)I`: the shape of decision "C2-T1i"'s four fixtures with an accepted method beside it.
`bin/achates check` and `bin/achates lean` write its manifest and package, `scripts/lake.sh` builds it, and the check runs on
it by its command line under each manifest that `tools/packages.py` makes. On `main` the check refused this honest package at
`input.schema`. The two edge packages are made by hand from it (`packages.py edge`): the accepted id spelled with U+009F, the
last character of the range, and with U+00A0, the first after it; `achates check` writes no manifest for either name, and the
theorem in each is one `achates_tv` proves.

| Case | The manifest | Wanted |
|---|---|---|
| `honest` (gate) | as the tool wrote it | validated: `ok⇥rv.Plant#value(I)I`, 1 accepted, 1 validated |
| `accepted-as-rejected` (gate) | the accepted row marked `REJECTED`; the package still holds its theorem | refused, `theorem.extra` |
| `rejected-forms` | ten more `REJECTED` rows: ids with a line break, a tab, U+0000, U+007F, U+009F, U+2028, U+2029, U+0085 alone, the accepted id plus a line break, and an id that spells an `ok` line and a summary | validated, the same two lines |
| `twin-of-accepted` | a `REJECTED` row whose id is the accepted id plus U+0085 | validated |
| `shared-rejected-first`, `shared-accepted-first` | a `REJECTED` row with the accepted row's id | refused, `manifest.duplicate`, the one line |
| `rejected-twice`, `injection-twice` | the `REJECTED` row twice; the line-spelling id twice | refused, `manifest.duplicate`, one line, `?` for each such character |
| `near-rejected`, `control-unknown`, `control-accepted`, `control-no-status` | the U+0085 row with the status `REJECTED ` (a space after), `UNKNOWN`, `ACCEPTED`, none | refused, `input.schema` |
| `accepted-title-case` | the accepted row with the status `Rejected` | refused, `manifest.status` |
| `honest-0080`, `honest-009f`, `honest-2028`, `honest-2029` | the tool's manifest and package for the same document with that character in the rejected method's name instead of U+0085 (`packages.py document`) | validated |
| `edge-a0`, `edge-a0-rejected-forms` | the U+00A0 package, as it is and with the ten rows | validated under the id's exact bytes |
| `edge-9f` | the U+009F package | refused, `input.schema`, nothing on standard output |
| `edge-9f-as-rejected` | the U+009F package, its row marked `REJECTED` | refused, `theorem.extra` |
| `edge-9f-under-the-clean-id`, `edge-9f-clean-id-and-rejected-twin` | the U+009F package under the honest manifest and document (the clean id), without and with a `REJECTED` row of the U+009F id | refused, `statement.term` |

## Files

| File | What it is |
|---|---|
| `run.sh` | the set |
| `tools/cases.py` | the reader's cases, the spec's line for each, the judge, the plants |
| `tools/ReadProbe.lean` | the driver that calls the check's reader |
| `tools/packages.py` | the end-to-end manifests, the edge packages, the judge |
| `expected/reader.tsv` | the expected lines of part 1 (`cases.py expected`) |
| `inputs/mixed.ir.json` | the honest document of part 2 |

No file here carries the fixture marker: the tools are drivers, and the judged inputs are generated manifests.
