# M5-F4: the comment text (2026-10-09, builder-trusted)

Decision "M5-F4, review round 1: F1 and F2", item 3.1, on base `b0c4e8b6`.

Read `frontend/emit/src/main/java/achates/emit/LeanNames.java`, `comment`,
`writable`, `foldsToAscii` and `hideForbidden`. `comment` walks code points,
keeps ASCII 0x20–0x7E and Unicode letters/digits other than U+0130, U+0131,
U+017F and U+212A, and writes every other character as `\u{<hex>}`.
`Integer.toHexString` gives lowercase hexadecimal with no leading zeros.
It then applies `hideForbidden` to the resulting text.

`docs/naming.md`, "Names" rule 3, now describes that spelling for the refused
method comments and the binary-name comments of the structures and the
bridge's formats. For names, the existing character restriction and
`EmitException` stay. U+FFFD in a refusal detail is `\u{fffd}` in the comment.
An ASCII backslash stays literal, so the spelling is not injective; no tool
parses the comment. The final scan for the four letters stays.

No product code, golden or fixture is changed. The independent re-emitter
and the review sets are the reviewer's next step (decision item 3.2).
