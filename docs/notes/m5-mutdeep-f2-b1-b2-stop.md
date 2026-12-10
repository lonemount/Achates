# M5-mutdeep-f2: Б1 built; stop before Б2(a)

Builder, 2026-10-16, starting from `9f852311`. This is a source-inspection
stop before Б2, not a failed acceptance run. No Б2 or Б3 change was made.

Б4 is present: `d8026c3b`, followed by its record at `9f852311`. The combined
diff from `a60391d9` changes only STATUS and files beneath review/M3-T18,
M4-F4 and M5-F3a. No changed file ends in .java, .kt or .asm. Each run.sh
keeps --deep and names no gradlew. Each reads file's presence and contents
are unchanged (no reads diff). The STATUS addition records all three
--deep runs all ok, and their gate forms all ok.

Б1 implements exactly the two counting-reader substitutions measured in
the twenty-ninth note's `f40-proto.sh`: unchanged patterns, captured
`grep -cE` counts, status 0 taken, 1 left, every other status a named STOP.
The timeout test, function sources, expected sets and set STOPs remain.
The new MutationGateListingTest case is a stand-in (third note, item 6):
a megabyte self_test body whose first command matches the store rule.
It executes the listing's own rule prefix, including both expected-set
checks, against its own gate. No product command or fixture is planted.

A standalone execution of that same rule prefix on a 1,200,372-byte
stand-in gate printed `rule ok`, exit 0. Its scratch is
`/var/tmp/m5-f2-b1.hR9d2ca6`. The normal foreground `make t0` passed:
W139.6, C225.1, factor 1.00, Q4, share240, limit180.0. Its Gradle step
finished in 133.8 s and the whole tier stayed within its CPU share and
wall limit. This is a tier result, not a reported forced I6 measurement.
No forced I6, self-test, T series, K, gate or acceptance line ran here;
the ordered acceptance prescribed for the last of Б1–Б3 has not started.

## The incompatible requirements

The twenty-ninth note, Б2(a), requires the compared standard-error first
line to have the domain helper's form. A first line of another form on
either side must STOP, naming it. An absent first line cannot have that
form. The task also explicitly freezes Ш1–Ш4 and their cases, and Ч1–Ч6
with cases (ч1)–(ч29): "change neither" and "change none of them".

Two existing stand-in setups supply no such line to the exact comparison
Б2(a) changes:

- `mutation/KRuleCases.java:68` (`reading`) writes its err argument
  verbatim after place replacement, masks it and returns the outcome.
  `sha`, at lines 80–84, makes both err arguments empty and requires
  sameRows to pass for all five non-result suites. Its changed-stderr
  case at lines 99–104 supplies `changed` as the first line and requires
  a Red output difference, whereas Б2(a) requires a STOP for that form.
- `mutation/CodeCacheCases.java:84–88` (ч17) makes coverage outcome ca
  with empty stderr, and cb with only Ч's removable warning pair. Ч's
  unchanged reader removes that pair, so both compared stderr files are
  empty. The case requires both first-run and rerun comparisons to pass.
  The read helper at lines 25–30 calls KSteps.readOutcome directly; no
  NativeDomain runs to supply a first line. The compared call is coverage,
  so KSteps.noJudgment is true and compareRows reaches the stderr check.

This is established by reading the source, not by claiming an execution
of a prospective Б2 implementation. A strict first-line guard would
contradict the existing required outcomes; accepting an empty/malformed
line or distinguishing test outcomes would weaken the approved guard.
Prepending a synthetic helper line to those stand-ins could preserve
their purpose, but it changes explicitly protected cases and is not
authorized by the operator's clarification about the builder's own
script arguments or wiring. The twenty-ninth note names new Б2 cases,
but does not amend the protected setups.

The architect needs to authorize a setup-only helper-line initialization
for the protected Ш/Ч stand-ins (including keeping later-stderr changes
red), or specify another compatible form retaining Б2(a)'s strict first
line. No guard, assertion, comparison, expected row, test, rule, hashed
byte or fixture was changed to work around this conflict. Б2 and Б3,
their cases and the ordered acceptance remain unbuilt/unrun. Historical
acceptance records stand; no stopped run was resumed, no main merge,
review request or push was made.
