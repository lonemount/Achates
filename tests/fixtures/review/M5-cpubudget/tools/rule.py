#!/usr/bin/env python3
"""The closed form of docs/notes/plan-change-3.md, section 2 (B1 to B6), read from the text alone, and the verdict it gives on the
scenarios of reviewer step 0 (docs/reviews/M5-cpubudget.md). The readings in the scenarios are the ones probes.sh measured in this
container (passed with --measured <file>, lines "<key> <value>"), or the defaults below, which pool the whole session's: the lowest and
highest of the 11 readings beside four JVMs of the container, and the median of the 11 readings alone at host load 3 or less
(expected/session-readings.txt, expected/step0.txt).

    python3 tools/rule.py [--measured <file>]

Integer arithmetic as scripts/gate.sh does it: a factor is int(cpu_ms * 1000 / quiet_ms), never below 1000 (probe_factor_milli).
"""
import sys

QUIET_MS = 1966          # scripts/gate-costs.tsv, "probe quiet cpu" (B2: a committed file)
BUDGET = {"t0": 60, "gate": 600}


def factor_milli(cpu_ms, quiet_ms=QUIET_MS):
    return max(1000, cpu_ms * 1000 // quiet_ms)


def q_of(cpu_max, nproc_line):
    """B3: the smaller of cpu.max's quota over its period, when the quota is a number, and the number nproc prints."""
    quota, period = cpu_max.split()
    if quota.isdigit():
        return min(int(quota) / int(period), nproc_line)
    return nproc_line


def verdict(tier, wall_s, c_s=None, q=2, readings_ms=(), after_ms=None, end_ok=True, failed=False, limit_ended=False,
            quiet_ms=QUIET_MS):
    """B1 to B6. c_s: C = end - start - P in CPU seconds, None when usage_usec could not be read at the start (B6).
    readings_ms: the CPU of each reading in the tier's probe log (B2). after_ms: the reading B2 takes right after the tier, used
    only when C exceeds S at f = 1 and there is no reading."""
    b = BUDGET[tier]
    lim = 3 * b                                            # B4
    note = " (wall over the budget)" if wall_s > b else ""
    if failed:
        return "FAILED" + note
    if limit_ended:                                        # B5: only when L ended a step; a wall past L alone is not named
        return "FAILED, wall-clock limit" + note
    if c_s is None or not end_ok:                          # B6: the wall clock against B
        return ("FAILED, over budget" if wall_s > b else "ok") + note + " [fallback: wall %.1f against B %d]" % (wall_s, b)
    s = b * q                                              # B3
    fs = [factor_milli(r, quiet_ms) for r in readings_ms]
    f = min(fs) if fs else 1000                            # B2
    if not fs and c_s > s and after_ms is not None:
        f = factor_milli(after_ms, quiet_ms)
    judged = c_s * 1000 / f
    v = "FAILED, over budget" if judged > s else "ok"
    return "%s%s [C %.1f, f %.3f, C/f %.1f, S %.0f, wall %.1f, L %d]" % (v, note, c_s, f / 1000, judged, s, wall_s, lim)


def main():
    m = {"self_min_ms": 2001, "self_max_ms": 3687, "alone_median_ms": 1773, "nproc_omp": 64, "nproc_taskset": 1,
         "cpu_max": "200000 100000"}
    if len(sys.argv) == 3 and sys.argv[1] == "--measured":
        for line in open(sys.argv[2]):
            k, _, v = line.strip().partition(" ")
            if k in m:
                m[k] = v if k == "cpu_max" else int(v)
    print("rule: readings used: " + ", ".join("%s=%s" % kv for kv in sorted(m.items())))

    # 1. Q1 / F2: on a quiet host every reading of a gate is beside its own pool; the lowest is the self-contention reading.
    f = factor_milli(m["self_min_ms"])
    print("rule 1 (Q1, F2): a gate on a quiet host whose lowest reading is the probe beside four JVMs of the container "
          "(%d ms): f %.3f, so C up to %.0f CPU s passes against S 1200" % (m["self_min_ms"], f / 1000, 1200 * f / 1000))
    print("rule 1:   C 1250 (over S by 4 %%, no host load): %s" % verdict("gate", 590, 1250, readings_ms=[m["self_min_ms"]]))
    fq = factor_milli(m["self_min_ms"], m["alone_median_ms"])
    print("rule 1:   the same reading against a quiet CPU measured at load <= 3 as probe.md asks (%d ms): f %.3f, "
          "C up to %.0f passes; C 1300: %s" % (m["alone_median_ms"], fq / 1000, 1200 * fq / 1000,
                                               verdict("gate", 590, 1300, readings_ms=[m["self_min_ms"]],
                                                       quiet_ms=m["alone_median_ms"])))

    # 2. Q3 / F2: the factor of the sampler's window divides the CPU of phases it never read.
    pre, win, infl = 1100, 400, 1.3
    work = pre + win / infl
    print("rule 2 (Q3, F2): %d CPU s before the first reading (quiet), %d in the sampler's window at an inflation of %.1f "
          "(every reading %.1f): quiet-host work %.0f > S 1200; verdict: %s"
          % (pre, win, infl, infl, work, verdict("gate", 900, pre + win, readings_ms=[int(QUIET_MS * infl)] * 12)))

    # 3. Q3 / F2: t0's one reading after its end, taken while something else runs in the container.
    print("rule 3 (Q3, F2): t0 of 150 CPU s on a quiet host (over S 120 by 25 %%), its one reading after the end beside four "
          "JVMs of the container (%d ms): %s" % (m["self_max_ms"], verdict("t0", 95, 150, after_ms=m["self_max_ms"])))
    print("rule 3:   the same t0 with the after-reading on an idle container (%d ms): %s"
          % (m["alone_median_ms"], verdict("t0", 95, 150, after_ms=m["alone_median_ms"])))

    # 4. Q1, Q4, Q6 / F1: Q from nproc, which follows OMP_NUM_THREADS; a container whose quota is max.
    q = q_of("max 100000", m["nproc_omp"])
    print("rule 4 (Q1, Q4, Q6, F1): quota max, OMP_NUM_THREADS=%d: Q %s, S %s; a gate of 3000 CPU s in 1500 s (over 4 cores' "
          "600 s by 25 %%): %s" % (m["nproc_omp"], q, 600 * q, verdict("gate", 1500, 3000, q=q)))
    q2 = q_of(m["cpu_max"], m["nproc_omp"])
    print("rule 4:   this container's cpu.max (%s), OMP_NUM_THREADS=%d: Q %s" % (m["cpu_max"], m["nproc_omp"], q2))

    # 5. F1, the strict side: gate.sh started with a narrowed affinity; the container's other processes are not narrowed.
    q = q_of(m["cpu_max"], m["nproc_taskset"])
    print("rule 5 (F1, section 3's lemma): taskset -c 0, Q %s, S %s; the container (a daemon started before the tier) keeps 1.9 "
          "cores busy for 570 s, C 1083: %s; today's rule: ok (570 <= 600)" % (q, 600 * q, verdict("gate", 570, 1083, q=q)))

    # 6. Q5: B6 passes no run without a CPU reading beyond B.
    for wall in (590, 601):
        print("rule 6 (Q5): no reading at the start, wall %d: %s" % (wall, verdict("gate", wall, None)))
        print("rule 6 (Q5): no reading at the end, wall %d: %s" % (wall, verdict("gate", wall, 700, end_ok=False)))

    # 7. F4: L ends steps, not the tier; B5 has no verdict for a tier past L that L did not end a step of.
    print("rule 7 (F4): t0 whose steps end at 175 s, then its after-reading and the seed's publication take 25 s, C 125: %s"
          % verdict("t0", 200, 125, after_ms=int(QUIET_MS * 1.10)))


if __name__ == "__main__":
    main()
