# extract.awk -v what=<worker|tier|assertions> scripts/gate-budget-test.sh: print one part of orphan_budget_self_test, the case
# whose daemon assertion this set reviews. worker and tier are the bodies of its two heredocs (worker.sh, tier.sh); assertions are
# the lines of its reading mode, from `if [[ "$mode" == reading ]]; then` up to the `else` of the exit mode. Nothing printed when
# the part is not there (run.sh compares with the pins, so a moved or renamed part fails there).
/^orphan_budget_self_test\(\) \{$/ { inside = 1; next }
!inside { next }
what == "worker" && !on && $0 == "  cat > \"$scratch/worker.sh\" <<'EOF'" { on = 1; next }
what == "tier" && !on && $0 == "  cat > \"$scratch/tier.sh\" <<'EOF'" { on = 1; next }
(what == "worker" || what == "tier") && on && $0 == "EOF" { exit }
what == "assertions" && !on && $0 == "    if [[ \"$mode\" == reading ]]; then" { on = 1 }
what == "assertions" && on && $0 == "    else" { exit }
on { print }
