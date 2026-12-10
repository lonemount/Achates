# PermittedSubclasses and the pinned JVM (M6-T4a)

Read on 2026-10-13: [JVMS 21 §4.7.31](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.31), [§5.3.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3.5) and Table 4.7-B. The attribute records authorized direct subclasses/subinterfaces and cannot coexist with `ACC_FINAL`. Its introduction is 61.0. It is not an `ACC_SEALED` flag. Creating a subclass checks the superclass's list by binary name, the run-time module and, for a non-public subclass, its run-time package. A public subclass can be in another package of the same run-time module. Entries naming unrelated classes are ignored by that creation check; listing a name does not prove that it extends the lister.

The text's class-file form and the document's one validator rule are [ir-spec 2.6.1](../ir-spec.md#261-closed-class-trees-m6-ks1); this note supplies no second record rule. CF4 already stops a parsed attribute below its introductory version.

The approved loading evidence is `tests/fixtures/review/M6-T4a/tools/Seal4a.java` and `expected/probes.txt`'s L1–L18, read alongside `docs/notes/m6-t4a-r1.md` section 3. Pinned Temurin 21.0.12.1:

| Probe | Observed result | Text implication |
|---|---|---|
| L1, ordinary class tree | Only listed direct subclasses load | Ask Link on every listed class |
| L2, attribute below 61 | HotSpot ignores it | CF4 stops the reader first |
| L3, empty list | An unlisted subclass loads | Require a non-empty candidate list; this is the pinned JVM's leniency compared with §5.3.5's wording |
| L4/L4b/L4c | Final plus attribute fails format; a concrete permitted-list class can instantiate; a self-listed class can load | Abstract/class-file/superclass conditions cannot be inferred from a source keyword |
| L5 | A final class's subclass is refused | The final endpoint is closed at every version |
| L6 | Public other-package subclass loads; package-private one fails | The package condition is qualified by public access |
| L7a/L7b/L8/L9 | Other defining loader, hidden subclass and alternate bytes distinguish the loading cases | Keep the one-loader and analysed-byte standing conditions; no new assumption |
| L10 | Listed UU extending Object loads | Check the listed class's `super_class` separately |
| L11/L13 | A verified interface place can hold an unrelated Object | Sealed interfaces stay refused |
| L15–L18 | The form's open/missing/unwritable listed classes and dynamic-constant constructor cases are distinguished | Read the complete tree and every delegation instruction, not a remembered compiler list |

This text step did not rerun the loading set, increase an input count or write a fixture. It read the committed step-0 evidence, which round 5 accepted. All three compilers' ordinary sealed classes meet the class-file form; enums with constant bodies extend Enum and fail its root condition.

Round-5 N35 and text-round-1 N1 are applied together: the analysed-object-class fact rests on the lifter for **every class of a tree**, the root by the candidate clause and every other class by (c). Each is analysed, can be written and is not throwable. A modeled exception class can have an ordinary record; `review/M4-T1c/ExnShapes` and `java/spec/ThrowAppExn` IR goldens demonstrate this. No assertion that all records are non-throwable remains in the new text. The plan's drop-list wording is preserved as the historical design's intent, with this correction recorded here and in the text; no architect/governance/promise file was edited.
