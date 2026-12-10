# Licenses of public programs (M4-T8a)

What the license rules of `docs/promise/licenses.md` come to in code: the pinned SPDX License List, the matcher (`frontend/license`, `achates licenses match`), the `SOURCE.md` lines, and the gate's check (`achates licenses check`). The promise file decides which licenses are taken and when a license is clear; this file says how a machine reads a license file. Where the two differ, the promise file wins and this file is the bug. M4-T8b's adapter calls the same matcher before it copies anything.

## 1. The pin

`versions.toml`, table `[spdx]`: the version of the SPDX License List (`3.29.0`), the tag (`v3.29.0`) and the commits of the two repositories the files come from (`spdx/license-list-data` for the templates and the plain texts, `spdx/license-list-XML` for the list of equivalent words). Decision "M4-T8a" records it. A change of the pin is a new decision entry, the fetched files replaced all together, and `SHA256SUMS` rewritten.

The files are resources of `frontend/license` (`src/main/resources/spdx/`, with a `README.md` that says where each came from):
- `template/<id>.template.txt` for the seven identifiers of the allowlist (`docs/promise/licenses.md` section 1). The matcher reads these.
- `text/<id>.txt`, their plain texts. The tests read them: each must match its own entry and no other.
- `equivalentwords.txt`, `titles.txt` (ours), `SHA256SUMS`.

`PinTest` checks that `versions.toml` says what the resources are, that every file is the one checksummed, and that the allowlist of the matcher is the table of section 1 of `licenses.md`, in its order.

## 2. The matcher

`LicenseMatcher.pinned().decide(text)` answers `Listed(id)` or `Unclear(reason)`. It is `Listed` when exactly one template of the allowlist matches the whole text; every other case (no template, two, an empty file, a file that is not UTF-8) is `Unclear`, and the program that file covers is skipped (`licenses.md` section 2, rule 2). There is no third answer, and no score.

### 2.1 How each guideline is read

The guidelines are `docs/annexes/license-matching-guidelines-and-templates.md` of `spdx/spdx-spec`. The text is cut into tokens (a run of letters and digits, or one punctuation mark), and the template into the same tokens, with its rules as nodes.

| Guideline | Here |
|---|---|
| Verbatim, in order; no additional text | the template's literal tokens match in order, and the whole file must be consumed; an extra sentence anywhere is a mismatch |
| Whitespace | whitespace only separates tokens; it is not one |
| Capitalization | tokens are lowercase |
| Punctuation | each mark is a token and is matched, except the next two |
| Hyphens, dashes; quotes | every dash is `-`, every quote is `"` |
| Code comment indicators | a prefix (`//`, `#`, `*`, `;`, `--`, `>`) that every non-blank line has is removed |
| Repeated characters | three or more of one punctuation mark are removed (`---`, `===`) |
| Bullets and numbering | a list item at the start of a line (`-`, `*`, `•`, `1.`, `a)`, `(ii)`, but not `(c)`) is removed, in the file and in the template; the template's `bullet` rule is a list item or nothing |
| Varietal word spelling | `equivalentwords.txt`, as classes of phrases of up to three tokens, and `http`/`https` |
| Copyright symbol | `©`, `(c)` and `(C)` are the token `copyright` |
| Copyright notice | the template's replaceable text (`<<var;name="copyright";...>>`); see 2.2 |
| License name or title | a line of the file that is, as a whole, a title of the license under test (`titles.txt`, with an optional "The" and one pair of enclosing brackets) is ignored; tried both ways, because a title is sometimes the template's own omittable text |
| Extraneous text at the end | the template's `beginOptional` blocks (Apache-2.0's appendix, for one) |
| Replaceable text; omittable text | the template's `var` and `beginOptional` rules; nested optional blocks are read as a tree |
| HTTP protocol | `http` and `https` are one token |

Not read (a text that needs them does not match): inline `/* ... */` comment wrappers, a prefix that only some lines have, a hand-wrapped list item that does not start its line.

A file that holds the text of one license more than once matches (once for each holder: `licenses.md` rule 2); a file with two different licenses does not.

### 2.2 Where this is narrower than the guidelines

The guidelines say "a conservative approach is taken" and leave replaceable text open. The matcher closes it, because `Unclear` costs a program and a wrong `Listed` costs the claim:
- A replaceable text that is any text (`.*`, `.+`, `.{0,N}`: the name of a holder, the copyright notice) is at most 60 tokens, or N characters for the notice, and holds none of a short list of words of a grant, an obligation or a condition (`permission`, `may`, `must`, `shall`, `not`, `no`, `without`, `provided`, `conditions`, `terms`, `commercial`, `only`, `liability`, and the like). A copyright notice (the `.{0,N}` before the permission) that is not empty must hold the mark `copyright`. So "Copyright (c) 2020 A. You may use this only for research." before the MIT text is `Unclear`, and an unrelated paragraph is too.
- The template's other replaceable texts (`Software|Materials`, the BSD clause 3 alternatives) are matched by their own regular expressions, over the text with its whitespace collapsed, in at most 100 tokens.

What this costs, seen in real files: a license with a holder named with a word of the list (`Free Software`: allowed; `Permission Systems Inc.`: not) is skipped. That is the direction the promise asks for.

### 2.3 What the matcher does not do

It does not look for a license inside a larger file (a README), does not read an SPDX header, and does not tell the license of a file with two texts. It is a function of one file's text, at the pinned version, with no input but the text.

## 3. SOURCE.md

`licenses.md` section 3 says what `SOURCE.md` holds. The gate parses its fields and requires the adapter's shared `SourceDocument` writer to reproduce the whole file byte for byte (`docs/fixture-format.md` 13.3). Paths and variable fields must fit the writer's alphabets; record strings encode Markdown metacharacters. Only the header supplies these licensing lines:

```
- SPDX: MIT
```
- one header line `- SPDX: <expression>`: identifiers joined by `AND`, or by `OR`, never both, no parentheses and no `WITH`. It states what upstream says. The standalone `SourceMd` reader supports other label forms; the whole-file check requires the adapter's form.
- for an `OR` expression, one line `Taken: <identifier>`, the one this copy is under (`licenses.md` rule 4: "`SOURCE.md` names the one taken"); for any other expression, none.

The gate's check (`achates licenses check`, step "licenses of the public fixtures (achates licenses check)") looks at every directory `tests/fixtures/public/<set>/<OrigClass>/` and fails it when:
1. it holds no license file (name rule of `licenses.md` section 2: `LICENSE`, `LICENCE`, `COPYING` or `UNLICENSE`, any case, any extension, any suffix after a hyphen or a dot);
2. a license file is not UTF-8, or the matcher does not decide it. A file named like a license that holds a notice is such a file: the directory fails, as the promise says;
3. it holds no `SOURCE.md`, or its lines are missing, repeated or unreadable;
4. an identifier the copy is under (the `Taken` one for a choice, every one otherwise) is not on the allowlist;
5. the licenses the files are and the licenses `SOURCE.md` names differ: for `A` or `A AND B`, the set of the files' licenses must be that set (two files that apply together are both named); for a choice, `Taken` must be one of the files' licenses and each file must be one of the alternatives;
6. the whole document is outside the adapter's closed form, has a lone CR, or its final record of what rule 3 read is missing, malformed, or contains a statement not backed by a reviewed reading at the right kind of path (section 4 and `docs/fixture-format.md` 13.3). The record consumes every line through EOF.

Two license files that cover a program and name different licenses apply together (rule 4), so the set must hold both. A choice of `MIT OR GPL-2.0-only` with a GPL file in the directory is skipped (rule 2: every license file must match a listed license); the promise's rule 4 would let it through, and the stricter reading is the one that cannot take a program it should not. Say so to the owner of `licenses.md` if the first such program matters.

A tree with no `tests/fixtures/public` passes with a note. `achates licenses match FILE...` prints the answer for each file (exit 1 when one is `Unclear`); M4-T8b's adapter uses `LicenseMatcher` itself.

## 4. The adapter: rules 1 to 4 on an upstream tree (M4-T8e)

`achates adapt` applies `docs/promise/licenses.md` before copying a program. Rules 1 and 2
are unchanged: a covering license file is found by name in the nearest directory,
and every covering file must match a pinned listed license. A link may stay only inside
the checkout. The output is deterministic; `--all-reasons` collects every skip.

| Rule | What the adapter does | Skip code |
|---|---|---|
| 1. A license file covers | Own directory, otherwise nearest ancestor with a license file | `LICENSE_MISSING` |
| 2. A listed license | Every covering file through `LicenseMatcher` | `LICENSE_UNCLEAR` |
| 3. Nothing contradicts | Exact-byte reviewed prose readings and whole-file closed by-path grammars, below | `LICENSE_UNCLEAR`, `LICENSE_CONTRADICTION` |
| 4. Several licenses | Covering licenses in allowlist order; several apply together. Choices in prose or by-path entries are unclear under decision M4-T8e, item 7 | `LICENSE_UNCLEAR`, `LICENSE_EXPRESSION` |
| 5. Public domain | Only covering CC0-1.0 or Unlicense text qualifies | `LICENSE_UNCLEAR` |
| 6. Dependencies | Public programs may import only the platform and the rewritten Verifier API | `EXTERNAL_IMPORT` |

**Rule 3 by reviewed readings.** `frontend/license`'s `ReviewedReadings` table is keyed
by SHA-256 of exact bytes, without normalization. Each entry has one text kind,
its upstream, commit, path and source line, and its statements: verbatim words
and context, license identifiers (including identifiers outside the allowlist),
target, restriction/unknown-license flag and choice flag. Unlisted statements name
nothing, as attested by the reading. A LicenseRef entry attests whether its entire
text adds nothing. Copies and their licensing notice are under
`frontend/license/src/main/resources/readings/`; tests recompute the fixed hashes
and check the statements' lines and context against those copies.

Readings are required for every README, COPYRIGHT, NOTICE and metadata file on
the path from the root, every comment before the first type declaration, the text
of each matching LicenseRef, and each free-text value of a matching by-path entry.
Header comments include their delimiters. By-path values preserve continuation
lines; field syntax and its separating whitespace are excluded. A Unicode escape
anywhere before the type declaration is unclear. Absent committed texts in a sparse
checkout cannot pass.

Application is mechanical against the program's covering identifiers and the text's
place. A statement naming only covering licenses, with neither a restriction nor a
choice, adds nothing. An unrestricted quantity-only share in a root README,
COPYRIGHT or NOTICE is case 1 and is recorded. A reviewed LicenseRef that adds
nothing is recorded. Every other statement skips; a choice or unknown bounds is
unclear, and a license given to the text's own place or a share of it contradicts.
A prose text with no reading skips with its path and SHA-256. Case 2 is unsupported.

**Closed by-path grammars.** `ByPath` validates the entire file before any matching entry
can apply. Debian dep5/copyright uses UTF-8 and LF, a Format header with only
Format, Upstream-Name, Upstream-Contact and Source, then paragraphs with exactly
Files, Copyright and a one-line License. A whitespace-only line, standalone License,
duplicate/unknown field or CR is unclear. REUSE.toml uses exactly version = 1 and
annotations with only path, precedence, SPDX-FileCopyrightText and
SPDX-License-Identifier, each a string or string array. A TOML comment outside
a string is outside this grammar. Unsupported TOML strings,
escapes and forms are unclear. A sidecar accepts only the two SPDX copyright/license
fields and empty lines, and needs at least one license field.

License expressions here are conjunctions of pinned identifiers and LicenseRef
identifiers; choices and exceptions are unclear. Each identifier in each matching
entry must be covering or a reviewed LicenseRef that adds nothing, and each
other value must have its own reading. Every matching entry counts, whatever its
precedence. Absolute patterns, leading ./ or ../, parent components, backslashes
and [ are unclear. Every * spans slash, ? matches a character, and matching
checks the file and every ancestor directory. This may match more than upstream's
grammar, never less.

**Record and independent check.** The unchanged M4-T8d wire format is in
`docs/fixture-format.md` 13.3. `Rule3Record.check` reads no upstream and uses no
prose grammar to approve a line: a case-1 line needs the exact reviewed line and
words at a root prose path, with each recorded context among its reviewed context.
A LicenseRef line needs a by-path file of a copied source or kept license file,
and the exact text of an adds-nothing reading. Its recorded entry must name that
LicenseRef identifier; every other identifier must be covering or have its own
recorded reviewed LicenseRef text. Patterns must fit the closed grammar and match
a copied path or an ancestor, relative to the TOML file's directory where applicable.
Other values need exact by-path readings with no statements; LicenseRef context
must be empty and TOML comments fail. The whole document must fit the adapter's
closed envelope, whose unique source-path and kept-license lines supply the
copied paths. Unrecognized lines inside the record section fail, including
alternate bullets, indented items and every further heading. The record ends
only at EOF, and a lone CR anywhere in the document fails.
Case 2 and every other crafted line fail. Historical diagnostic labels retained for
the review set only reject; they never authorize a line.

**Adding a reading.** A new pin needs a decision entry. Commit the complete text
with its notices, its exact hash, provenance and reading, and tests for its bytes,
lines and application. Request a reviewer step that checks the complete reading
against the complete text and promise rule 3; until that review, do not merge.
Any branch changing a reading follows the same review procedure.

**The remaining name table.** Main's unchanged `Mentions` scans only code after
the header. Its results can only veto; they cannot create a choice or approve a
prose text. No word list, statement parser or heading parser decides acceptance.

The M4-T8b finding about the root README is closed by approved promise v3 and
decision M4-T8e. At the pin, the eight readings admit exactly 104 jpf-regression
programs; jbmc-regression and algorithms still fail rule 2.

### 4.1 The same rules on a library's jar (M7-T1b)

`achates licenses jar JAR...` applies rules 1 to 4 of `docs/promise/licenses.md` section 2 to each released jar of an M7 library, with
`frontend/license`'s `JarLicenses`. Nothing is extracted: the central directory is read, and an entry's bytes only when it is a license file
or a text of rule 3 (at most 16 MiB; a class file is read for its first four bytes). The answer for a jar is `clear` with the licenses it
is under (all of them apply together, rule 4; the allowlist's order) and what rule 3 read, or `refused` with one line per reason:
`<jar>: refused: <code> (rule <n>): <entry>: <what it said>`, at most 20 per jar and then the count of the rest. Exit 0 when every jar is
clear, 1 when one is refused, 2 when one cannot be read (the others are still answered). The output is the same every time: entries are
taken in the order of their names.

| Rule | What the command does | Code |
|---|---|---|
| (the entries) | an entry name that is not a plain relative path (`./x`, `a/../x`, `/x`, `a//x`, a backslash), whose first directory equals `META-INF` ignoring case but is not `META-INF` (`meta-inf/`, `META-ıNF/`: the words name `META-INF/`, a zip's names are exact and the JVM folds ASCII case, so which directory it is is not decided), or two entries of one name are not placed: the jar is refused | `LICENSE_UNCLEAR`, rule 1 |
| 1. A license file covers | A *class file* is an entry at a `.class` path whose bytes start `CAFEBABE` (a module descriptor too: narrower than the evaluation's, never wider). Its license files are those at the jar's root, those anywhere below `META-INF/` (the name compared exactly, see the first row), and the license files of its own directory or, if that has none, of the nearest directory above that has one. A jar with no class file is refused: nothing to evaluate | `LICENSE_MISSING` (rule 1), or `LICENSE_UNCLEAR` for no class file |
| 2. A listed license | Every license file that covers a class file through `LicenseMatcher`. A file is a license file by its name (`LicenseFiles`), so `org/bouncycastle/LICENSE.class` is one, and its bytes are no license text. A license file in a directory that covers no class file is not read | `LICENSE_UNCLEAR` |
| 3. Nothing contradicts | The texts, by place, each through its reviewed reading (below) | `LICENSE_UNCLEAR`, `LICENSE_CONTRADICTION` |
| 4. Several licenses | All the covering licenses apply together. A choice (a reading's `choice` flag) is unclear, as in the adapter | `LICENSE_UNCLEAR` |

Rules 1 and 2 are answered first; rule 3's texts are read only when both are clear (a jar refused by them has the deciding file in the first
line already).

**Rule 3's texts, by place.** The package metadata is read in a jar where rule 3 puts it: `META-INF/MANIFEST.MF` and each `pom.xml` below `META-INF/maven/`, and, as the adapter reads a tree, every file named `pom.xml`, `manifest.mf`, `*.gradle` or `*.gradle.kts` (ASCII case) at the root, anywhere below `META-INF/` or in a directory between the root and the class files. They are metadata. A README, `COPYRIGHT` or `NOTICE`
file (`ReviewedReadings.proseName`, and not a license file by name) at the root, anywhere below `META-INF/`, or in a directory between the
root and the class files (a directory that holds a class file or is above one) is prose. Each is looked up by its kind and the SHA-256 of
its exact bytes, as the adapter does; a text with no reading is `LICENSE_UNCLEAR` with its entry name and hash. A statement of a reading
passes when it is not restricted, states no choice, and names only licenses that cover every class file (the identifiers common to all class
files' covering license files); otherwise it is a choice or an unknown target (`LICENSE_UNCLEAR`) or a contradiction (`LICENSE_CONTRADICTION`).
In a jar a text is about the jar, wherever it is: the case 1 of rule 3 (a share of the tree at its root) and case 2 (parts named by paths) are
not in a jar, so a statement with the target `SHARE` is a contradiction here.

**Not done, on purpose.** A file that states licenses by path in a place of rule 3 (`.reuse/dep5`, `debian/copyright`, `REUSE.toml`, the
`<name>.license` of a class file) is `LICENSE_UNCLEAR` whatever it says: the closed grammars of section 4 read a tree, and nothing applies them to a jar
(the seven pinned jars hold none). A jar that needs it is a later task. The parent pom of a pom (`<parent>`) is not in the jar and is not read.

**The fifteen readings of the seven pinned jars** (`docs/notes/m7-t1b-readings.md`, from `docs/notes/m7-t1-libraries.md` section 4): each is a
`ReviewedReadings` entry whose `upstream` is the jar's Maven Central URL and whose `commit` is the jar's SHA-256; the copies are under
`frontend/license/src/main/resources/readings/` with their license files and a notice. Every statement that names a license names Apache-2.0
(a manifest's `Bundle-License`, the Apache header comment of a Commons pom, a pom's `<licenses>`, Joda's NOTICE heading); the lets-plot manifest
names nothing. Over the seven jars the command's answer is `clear` (`docs/runs/M7.md`).
