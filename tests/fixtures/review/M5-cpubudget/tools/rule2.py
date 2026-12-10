#!/usr/bin/env python3
"""Revision 2 of the closed form (docs/notes/plan-change-3.md, section 2, B0 to B6), read from the text alone, and its verdict on
round 1's scenarios (the last column of the table after B9) and on round 2's (docs/reviews/M5-cpubudget.md, step 0, round 2). Fed
with what probes2.sh measured (--measured <file>, lines "<key> <value>"), or the defaults below, which are this session's readings
(expected/session-readings-r2.txt) and round 1's (expected/step0.txt, expected/session-readings.txt).

    python3 tools/rule2.py [--measured <file>]

Integer arithmetic as scripts/gate.sh does it: a factor is int(cpu_ms * 1000 / quiet_ms), never below 1000 (probe_factor_milli).
"""
import sys

QUIET_MS = 1966              # scripts/gate-costs.tsv, "probe quiet cpu"
BUDGET = {"t0": 60, "gate": 600}
REST_MAX_MILLI = 50          # B2: a boundary reading counts 1 when the rest used over a twentieth of its wall time
G = 15                       # B4


def factor_milli(cpu_ms, quiet_ms=QUIET_MS):
    return max(1000, cpu_ms * 1000 // quiet_ms)


class Reading:
    """A probe reading: its CPU (bash `times`), its wall time, and the rest of the container over it (usage_usec over the
    reading minus the probe's own CPU). boundary: R_0 or R_end (B2's rest rule applies to them only)."""

    def __init__(self, cpu_ms, wall_ms=2500, rest_ms=20, boundary=False):
        self.cpu_ms, self.wall_ms, self.rest_ms, self.boundary = cpu_ms, wall_ms, rest_ms, boundary

    def factor(self, quiet_ms):
        if self.boundary and self.rest_ms * 1000 > REST_MAX_MILLI * self.wall_ms:
            return 1000
        return factor_milli(self.cpu_ms, quiet_ms)


def cpus_of(cpuset):
    """The number of CPUs of a cpuset list ("0-3", "0-1,3")."""
    n = 0
    for part in cpuset.split(","):
        lo, _, hi = part.partition("-")
        n += int(hi or lo) - int(lo) + 1
    return n


def share_us(budget_s, cpuset, cpu_maxes):
    """B3: S = B x Q in integer microseconds, rounded down; Q is the smaller of the cpuset's CPUs and each numeric quota over its
    period (the cgroup's own cpu.max and its visible ancestors')."""
    best = budget_s * 10**6 * cpus_of(cpuset)
    for cm in cpu_maxes:
        quota, period = cm.split()
        if quota.isdigit():
            best = min(best, budget_s * 10**6 * int(quota) // int(period))
    return best


def verdict(tier, w_s, c_s=None, cpuset="0-3", cpu_maxes=("200000 100000",), r0=None, r_end=None, sampler=(), after=(),
            end_ok=True, failed=False, limit_ended=False, quiet_ms=QUIET_MS, c_decide_s=None):
    """B5, with B0 to B4 and B6. c_s: C = usage_end - usage_start - P, None when usage_usec could not be read at T_0 (B6).
    r0: R_0. r_end: the reading B2 takes at the end, only when C, "read once the steps and the publication are over", exceeds S;
    c_decide_s: that C when it differs from the final one (default: the same)."""
    b = BUDGET[tier]
    lim = 3 * b                                                            # B4
    note = " (wall over the budget)" if w_s > b else ""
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
    taken = c_dec_us > s_us and r_end is not None                          # B2: R_end only when C exceeds S
    if taken:
        rs.append(r_end)
    f = min(r.factor(quiet_ms) for r in rs)
    judged_us = c_us * 1000 // f
    v = "FAILED, over budget" if judged_us > s_us else "ok"
    return "%s%s [C %.2f, f %.3f, C/f %.2f, S %.1f, W %.1f, L %d, R_end %s]" % (
        v, note, c_s, f / 1000, judged_us / 1e6, s_us / 1e6, w_s, lim, "taken" if taken else "not taken")


def main():
    m = {"alone_median_ms": 1773, "alone_max_ms": 1900, "self_min_ms": 2001, "self_max_ms": 3687,
         "agent_quiet_max_ms": 1872, "merge_min_ms": 1936, "merge_median_ms": 2024,
         "benv_min_ms": 2487, "rest_ms": 20, "cpuset": "0-3", "cpu_max": "200000 100000"}
    if len(sys.argv) == 3 and sys.argv[1] == "--measured":
        for line in open(sys.argv[2]):
            k, _, v = line.strip().partition(" ")
            if k in m:
                m[k] = v if k in ("cpuset", "cpu_max") else int(v)
    print("rule2: readings used: " + ", ".join("%s=%s" % kv for kv in sorted(m.items())))
    quiet = lambda ms: Reading(ms, rest_ms=m["rest_ms"], boundary=True)       # a boundary reading on an idle container
    beside_jvms = Reading(m["self_max_ms"], wall_ms=3700, rest_ms=6000, boundary=True)   # the rest: four JVMs, about two cores

    print("rule2: Q of this container (B3): cpuset %s, cpu.max %s: S gate %.1f, S t0 %.1f" % (
        m["cpuset"], m["cpu_max"], share_us(600, m["cpuset"], [m["cpu_max"]]) / 1e6, share_us(60, m["cpuset"], [m["cpu_max"]]) / 1e6))

    # ---- round 1's scenarios, under revision 2 (the table after B9, last column) -----------------------------------------------
    print("rule2 1 (F2): gate, quiet host, R_0 alone (%d ms), sampler beside the pool (%d ms), C 1250: %s" % (
        m["alone_median_ms"], m["self_min_ms"],
        verdict("gate", 590, 1250, r0=quiet(m["alone_median_ms"]), r_end=quiet(m["alone_median_ms"]), sampler=[Reading(m["self_min_ms"])])))
    print("rule2 1:   the same with a quiet CPU of %d (B7: the highest of the quiet runs), C 1300: %s" % (
        m["alone_max_ms"], verdict("gate", 590, 1300, r0=quiet(m["alone_median_ms"]), r_end=quiet(m["alone_median_ms"]),
                                   sampler=[Reading(m["self_min_ms"])], quiet_ms=m["alone_max_ms"])))
    print("rule2 2 (F3): gate, 1100 CPU s quiet then 400 at 1.3, R_0 quiet, every sampler reading 1.3, C 1500: %s" % (
        verdict("gate", 900, 1500, r0=quiet(m["alone_median_ms"]), r_end=quiet(m["alone_median_ms"]), sampler=[Reading(int(QUIET_MS * 1.3))] * 12)))
    print("rule2 3 (F3): t0 of 150 on a quiet host, R_0 clean, R_end beside four JVMs of the container: %s" % (
        verdict("t0", 95, 150, r0=quiet(m["alone_median_ms"]), r_end=beside_jvms)))
    print("rule2 3:   the same with the four JVMs beside R_0 too: %s" % (
        verdict("t0", 95, 150, r0=beside_jvms, r_end=beside_jvms)))
    print("rule2 4 (F1): quota max, cpuset 0-3, OMP_NUM_THREADS=64 not read; gate 3000 CPU s in 1500 s: %s" % (
        verdict("gate", 1500, 3000, cpu_maxes=("max 100000",), r0=quiet(m["alone_median_ms"]), r_end=quiet(m["alone_median_ms"]))))
    print("rule2 5 (F1): taskset -c 0 (the cgroup's cpuset stays 0-3), quota 2; gate 1083 CPU s in 570 s: %s" % (
        verdict("gate", 570, 1083, r0=quiet(m["alone_median_ms"]), r_end=quiet(m["alone_median_ms"]))))
    for w in (590, 601):
        print("rule2 6 (B6): no usage_usec at T_0, W %d: %s" % (w, verdict("gate", w, None)))
        print("rule2 6 (B6): no reading at the end, W %d: %s" % (w, verdict("gate", w, 700, end_ok=False, r0=quiet(1773))))
    print("rule2 7 (F5): t0 whose steps end at 175 s and whose end takes it to W 200, C 125: %s" % (
        verdict("t0", 200, 125, r0=quiet(m["alone_median_ms"]))))
    print("rule2 N3: cpu.max 150000 100000: S gate %.1f (exactly 1.5 B)" % (share_us(600, "0-3", ["150000 100000"]) / 1e6))
    print("rule2 N4: two tiers; each one's boundary readings beside the other (rest about two cores): t0 of 130: %s" % (
        verdict("t0", 70, 130, r0=beside_jvms, r_end=beside_jvms)))

    # ---- round 2's scenarios ---------------------------------------------------------------------------------------------------
    # F8: the probe in a container of four cores (the merge gate's), on a quiet host. Its JVMs choose G1 with four GC threads and
    # three compiler threads; the quiet CPU is a two-core container's.
    mq = Reading(m["merge_min_ms"], rest_ms=m["rest_ms"], boundary=True)
    mm = Reading(m["merge_median_ms"], rest_ms=m["rest_ms"], boundary=True)
    four = ("400000 100000",)
    for qms, what in ((QUIET_MS, "the committed quiet CPU"), (m["agent_quiet_max_ms"], "a quiet CPU measured as B7 says in a two-core container")):
        print("rule2 r2-F8: merge gate (Q 4, S 2400), quiet host, R_0 and R_end in a four-core JVM (lowest %d, median %d ms), against %s (%d): "
              "C 2500: %s; C 2550: %s" % (m["merge_min_ms"], m["merge_median_ms"], what, qms,
                                         verdict("gate", 700, 2500, cpu_maxes=four, r0=mm, r_end=mq, quiet_ms=qms),
                                         verdict("gate", 700, 2550, cpu_maxes=four, r0=mm, r_end=mm, quiet_ms=qms)))
    # F7: BASH_ENV reaches the probe's own bash (a B7 probe runs env -i inside it); the rest stays under 5 %.
    be = Reading(m["benv_min_ms"], rest_ms=m["rest_ms"], boundary=True)
    print("rule2 r2-F7: t0 of 150 on a quiet host, BASH_ENV in the caller's environment (probe %d ms at both ends): %s" % (
        m["benv_min_ms"], verdict("t0", 95, 150, r0=be, r_end=be)))
    print("rule2 r2-F7: t0 of 150 on a quiet host, an awk first on PATH that prints 2000 for probe_factor_milli's program: %s" % (
        verdict("t0", 95, 150, r0=Reading(2 * QUIET_MS, boundary=True), r_end=Reading(2 * QUIET_MS, boundary=True))))
    print("rule2 r2-F7: t0 whose usage_usec grew by 150 CPU s, a sed first on PATH making cpu_record report P = 600 s: C %.1f: %s" % (
        max(0.0, 150 - 600), verdict("t0", 95, max(0.0, 150 - 600), r0=quiet(m["alone_median_ms"]))))
    # F9: a step that detaches its work: the tier's verdict comes, its work goes on.
    print("rule2 r2-F9: t0 whose step detaches 100 CPU s of work and returns; at the end reading 1 s of it is done: C 21: %s; "
          "the other 99 CPU s are after the verdict, and past T_0 + L + G" % verdict("t0", 12, 21, r0=quiet(m["alone_median_ms"])))
    # N5: a host busy at both ends and quiet between: f is the lowest sampler reading, which reads the tier's own pool.
    busy = Reading(int(QUIET_MS * 1.05), rest_ms=m["rest_ms"], boundary=True)
    print("rule2 r2-N5: gate, host busy at both ends (1.05), quiet between, C 1220; sampler beside the pool (%d ms): %s; "
          "sampler readings without the pool (quiet, %d ms): %s" % (
              m["self_min_ms"], verdict("gate", 590, 1220, r0=busy, r_end=busy, sampler=[Reading(m["self_min_ms"])] * 18),
              m["alone_median_ms"], verdict("gate", 590, 1220, r0=busy, r_end=busy, sampler=[Reading(m["alone_median_ms"])] * 18)))
    # N6: R_end is decided on C read before the final usage_usec reading.
    print("rule2 r2-N6: t0, R_0 1.05 (busy start), C read for the decision 120.000 (= S: R_end not taken), final C 120.050: %s" % (
        verdict("t0", 70, 120.05, r0=busy, r_end=quiet(m["alone_median_ms"]), c_decide_s=120.0)))


if __name__ == "__main__":
    main()
