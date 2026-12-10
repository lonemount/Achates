#!/usr/bin/env python3
"""Revision 3 of the closed form (docs/notes/plan-change-3.md, section 2, B0 to B9), read from the text alone, and the verdict it
gives on the scenarios of the table after B9 (its last column, revision 3's, worked by hand) and on round 1's scenarios, which stand.
This is reviewer step 0, round 3's encoding: it answers section 6's question f for revision 3 (does round 2's set give revision 3's
verdicts?).  Run:

    python3 tools/rule3.py

Revision 3 changes three things in revision 2's rule (tools/rule2.py), each a rule of the form that closes a finding's class:
  * F7 (B7, B1): every program of the judgement is an absolute-path constant under `env -i`, and gate.sh's own bash uses builtins;
    the clock is EPOCHREALTIME; so no PATH entry or BASH_ENV reaches f, P or the probe.  A hostile caller therefore gets the HONEST
    probe reading, not an inflated one.  And P is bounded: P = min(times CPU, container CPU over the reading), so a `sed` that makes
    `times` read 600 s removes at most the container's CPU over the reading, not 600 s.
  * F8 (B7): the probe's JVMs run -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC and Lean -j1, constants under the hash, so
    the probe does the same work whatever Q.  A reading in the merge gate's four-core container reads like one in an agent's two-core
    container, which the committed quiet CPU bounds; so f = 1 on a quiet host in EVERY container.
  * F9 (B0, B4): the tier's processes are a child subreaper's descendants; all of them end before the end reading E.  A process a step
    detaches does its work before E (that CPU is in C) and never runs after the verdict; its work after E is in no C, as today.

Integer arithmetic as scripts/gate.sh does it: a factor is int(cpu_ms * 1000 / quiet_ms), never below 1000 (probe_factor_milli).
Everything else (B2's boundary readings and rest test, B3's Q and S, B5's verdict, B6's fallback) is revision 2's, unchanged.
"""
import sys

QUIET_MS = 1966              # scripts/gate-costs.tsv, "probe quiet cpu" (B7: a committed file, the highest of 15 runs)
BUDGET = {"t0": 60, "gate": 600}
REST_MAX_MILLI = 50          # B2: a boundary reading counts 1 when the rest used over a twentieth of its wall time
G = 15                       # B4


def factor_milli(cpu_ms, quiet_ms=QUIET_MS):
    return max(1000, cpu_ms * 1000 // quiet_ms)


class Reading:
    """A probe reading: its CPU (bash `times`, read with builtins -- B7), its wall time, the rest of the container over it.
    boundary: R_0 or R_end (B2's rest rule is theirs).  Under revision 3 the probe does the same work whatever Q (F8), so a merge
    gate reading is modelled with the same CPU as an agent one; a hostile caller's reading is the honest one (F7)."""

    def __init__(self, cpu_ms, wall_ms=2500, rest_ms=20, boundary=False):
        self.cpu_ms, self.wall_ms, self.rest_ms, self.boundary = cpu_ms, wall_ms, rest_ms, boundary

    def factor(self, quiet_ms):
        if self.boundary and self.rest_ms * 1000 > REST_MAX_MILLI * self.wall_ms:
            return 1000
        return factor_milli(self.cpu_ms, quiet_ms)


def cpus_of(cpuset):
    n = 0
    for part in cpuset.split(","):
        lo, _, hi = part.partition("-")
        n += int(hi or lo) - int(lo) + 1
    return n


def share_us(budget_s, cpuset, cpu_maxes):
    best = budget_s * 10**6 * cpus_of(cpuset)
    for cm in cpu_maxes:
        quota, period = cm.split()
        if quota.isdigit():
            best = min(best, budget_s * 10**6 * int(quota) // int(period))
    return best


def p_bounded_s(times_cpu_s, container_cpu_over_reading_s):
    """B1, revision 3: a reading subtracts the SMALLER of its `times` CPU and the container's CPU over the reading.  So no reading,
    read rightly or not, removes from C more than the container used while it ran."""
    return min(times_cpu_s, container_cpu_over_reading_s)


def verdict(tier, w_s, c_s=None, cpuset="0-3", cpu_maxes=("200000 100000",), r0=None, r_end=None, sampler=(), after=(),
            end_ok=True, failed=False, limit_ended=False, no_verdict=False, quiet_ms=QUIET_MS, c_decide_s=None):
    """B5, with B0 to B4 and B6.  no_verdict: the tier's bash ended without handing a verdict (B4, N11): the supervisor prints
    `FAILED, no verdict` and exits non-zero.  r_end is taken only when C read at E (the final C, N6) exceeds S."""
    b = BUDGET[tier]
    lim = 3 * b                                                            # B4
    note = " (wall over the budget)" if w_s > b else ""
    if no_verdict:
        return "FAILED, no verdict" + note
    if failed:
        return "FAILED" + note
    if w_s > lim or limit_ended:                                           # B5: W > L, or L ended anything
        return "FAILED, wall-clock limit" + note
    if c_s is None or not end_ok:                                          # B6: W against B
        return ("FAILED, over budget" if w_s > b else "ok") + note + " [fallback: W %.1f against B %d]" % (w_s, b)
    s_us = share_us(b, cpuset, cpu_maxes)
    c_us = int(round(c_s * 10**6))
    rs = [r0] + list(sampler) + list(after)
    c_dec_us = c_us if c_decide_s is None else int(round(c_decide_s * 10**6))
    taken = c_dec_us > s_us and r_end is not None                         # B2, N6: R_end only when C at E exceeds S
    if taken:
        rs.append(r_end)
    f = min(r.factor(quiet_ms) for r in rs)
    judged_us = c_us * 1000 // f
    v = "FAILED, over budget" if judged_us > s_us else "ok"
    return "%s%s [C %.2f, f %.3f, C/f %.2f, S %.1f, W %.1f, L %d, R_end %s]" % (
        v, note, c_s, f / 1000, judged_us / 1e6, s_us / 1e6, w_s, lim, "taken" if taken else "not taken")


def check(label, got, want):
    """Compare the verdict alone: strip B5's "(wall over the budget)" note and the bracketed reading dump."""
    bare = got.split(" [")[0].replace(" (wall over the budget)", "")
    note = " (wall over the budget)" if "(wall over the budget)" in got else ""
    ok = bare == want
    print("%-7s %-26s %s%s" % ("PASS" if ok else "FAIL:", want if ok else want + " <- got " + bare, label, note))
    return ok


def main():
    # Revision 3's probe reads the same whatever Q (F8) and whatever the caller (F7): on a quiet host, about the committed quiet CPU.
    HONEST = 1650          # docs/notes/plan-change-3-r3.md s.4-5: new probe 1580-1738 ms, hostile caller 1578-1659 ms
    quiet = lambda ms=HONEST: Reading(ms, rest_ms=20, boundary=True)       # a boundary reading, honest, on a quiet host
    beside = Reading(HONEST, wall_ms=3700, rest_ms=6000, boundary=True)    # a boundary reading with the rest > 5%: counts 1
    oks = []

    print("rule3: Q of this container (B3): cpuset 0-3, cpu.max 200000 100000: S gate %.1f, S t0 %.1f" % (
        share_us(600, "0-3", ["200000 100000"]) / 1e6, share_us(60, "0-3", ["200000 100000"]) / 1e6))
    print("rule3: HONEST probe %d ms -> factor %.3f against the committed quiet CPU %d (F7, F8: no inflation, no Q-dependence)\n" % (
        HONEST, factor_milli(HONEST) / 1000, QUIET_MS))

    print("# Round 1's scenarios stand under revision 3 (the note: 'the verdicts of revision 2's table stand'):")
    oks.append(check("1 (F2): gate quiet, R_0 alone, C 1250 (S 1200)",
                     verdict("gate", 590, 1250, r0=quiet(), r_end=quiet(), sampler=[Reading(2001)]), "FAILED, over budget"))
    oks.append(check("3 (F3): t0 150 quiet, R_end beside four JVMs (S 120)",
                     verdict("t0", 95, 150, r0=quiet(), r_end=beside), "FAILED, over budget"))
    oks.append(check("4 (F1): quota max, cpuset 0-3, gate 3000 in 1500 s",
                     verdict("gate", 1500, 3000, cpu_maxes=("max 100000",), r0=quiet(), r_end=quiet()), "FAILED, over budget"))
    oks.append(check("6 (B6): no usage_usec at T_0, W 590 (<=B)", verdict("gate", 590, None), "ok"))
    oks.append(check("6 (B6): no usage_usec at T_0, W 601 (>B)", verdict("gate", 601, None), "FAILED, over budget"))
    oks.append(check("7 (F5): t0 steps end 175, W 200 (>L 180)", verdict("t0", 200, 125, r0=quiet()), "FAILED, wall-clock limit"))

    print("\n# The table after B9, revision 3's column (section 6's question f for round 3):")
    # F7: BASH_ENV, and an awk/sed first on PATH, no longer reach the judgement.
    oks.append(check("r3-F7 BASH_ENV: t0 150, probe reads as plain -> f=1 (S 120)",
                     verdict("t0", 95, 150, r0=quiet(), r_end=quiet()), "FAILED, over budget"))
    oks.append(check("r3-F7 awk on PATH: none found via PATH, f=1, t0 150",
                     verdict("t0", 95, 150, r0=quiet(), r_end=quiet()), "FAILED, over budget"))
    # sed-first-on-PATH would make `times` read 600 s; B1 bounds P to the container's CPU over the readings (about 2 s).
    p = p_bounded_s(600.0, 2.0)
    oks.append(check("r3-F7 sed P=600s: P bounded to ~2s, C = 150 - %.0f = %.0f" % (p, 150 - p),
                     verdict("t0", 95, 150 - p, r0=quiet()), "FAILED, over budget"))
    # F8: the merge gate's probe reads like an agent's (pinned JVM/Lean), bounded by the committed quiet CPU -> f=1 on a quiet host.
    oks.append(check("r3-F8 merge gate (Q 4, S 2400), quiet, C 2550",
                     verdict("gate", 700, 2550, cpu_maxes=("400000 100000",), r0=quiet(), r_end=quiet()), "FAILED, over budget"))
    oks.append(check("r3-F8 merge gate (Q 4, S 2400), quiet, C 2300 (fits)",
                     verdict("gate", 700, 2300, cpu_maxes=("400000 100000",), r0=quiet(), r_end=quiet()), "ok"))
    # F9: a detached process is ended before E; only the 1 CPU s it did before E is in C; the other 99 never run.
    oks.append(check("r3-F9 t0, detached step: 1 CPU s before E in C, C 21 (S 120)",
                     verdict("t0", 12, 21, r0=quiet()), "ok"))
    # had the tier's end come after T_0 + L, the detached process would be killed at T_0 + L and the tier fail at its limit.
    oks.append(check("r3-F9 t0, end past T_0+L (limit ends the detached process)",
                     verdict("t0", 95, 21, r0=quiet(), limit_ended=True), "FAILED, wall-clock limit"))
    # N5: a host busy at both ends (1.05) and quiet between: f is the lowest sampler reading, which reads the tier's own pool.
    busy = Reading(int(QUIET_MS * 1.05), rest_ms=20, boundary=True)
    oks.append(check("r3-N5 gate busy ends (1.05), quiet middle, C 1220",
                     verdict("gate", 590, 1220, r0=busy, r_end=busy, sampler=[Reading(2001)] * 18), "ok"))
    # N6: R_end is decided on C at E (the final C).
    oks.append(check("r3-N6 t0, C at E 120.050 > S, quiet end -> f=1",
                     verdict("t0", 70, 120.050, r0=busy, r_end=quiet(), c_decide_s=120.050), "FAILED, over budget"))
    oks.append(check("r3-N6 t0, C at E 120.050 > S, end as busy as start (1.05)",
                     verdict("t0", 70, 120.050, r0=busy, r_end=busy, c_decide_s=120.050), "ok"))
    # N11: the tier's bash ends without a verdict -> the supervisor's line.
    oks.append(check("r3-N11 exit/unbound: supervisor prints FAILED, no verdict",
                     verdict("t0", 70, 50, r0=quiet(), no_verdict=True), "FAILED, no verdict"))

    print("\nrule3: %d of %d checks pass" % (sum(oks), len(oks)))
    sys.exit(0 if all(oks) else 1)


if __name__ == "__main__":
    main()
