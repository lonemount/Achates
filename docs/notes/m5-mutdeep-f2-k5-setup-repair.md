# M5-mutdeep-f2: operator-authorized K5 setup repair

Builder, 2026-10-15, resumed f25a797f. The operator answered: a defect of
the builder's own setup; repaired; no plan change.

Restored KPlants alone from the archived item 16 attempt and applied the
exact proposed-setup-repair.diff. KPlants now loads RunCatalog.caseOps
from the catalog tree's case directory before catalogSuitesOf, following
RunCatalog's normal entry. A finally block restores its previous contents.
The guard, catalog, W and all other archived KPlants bytes are unchanged.
KSteps and K5Cases remain archived until this repair's separate commit.

Java 21 compilation used explicit absolute class/source/output paths in
new /var/tmp scratch. The setup-only probe used a scratch store and named
working directory; it selected rt-ishl-mask6 / Java.ishl / ishl, checked
caseOps restored, and exited 0. It started no achates or planted suite.
The previously retained P37 installs are absent in this session's /var/tmp;
item 16 will rebuild both installs by C13 before its resumed cases.

The ordinary foreground make t0 and hook use the container's existing
ACHATES_CACHE unchanged. No host-load wait, bypass, push or plan change.
Next: item 16's archived driver/cases in fresh scratch, then items 17–19
and the acceptance in order. Earlier records stand.

Foreground T0 PASS: W128.0/C199.4/f1.00/Q4/S240.0, every step ok.
This is the T0 checkpoint, not a reported CLI module measurement. Its
complete output and printed table are retained in
m5-mutdeep-f2-domain-data/k5-setup-repair/t0.log and docs/runs/M5.md.
