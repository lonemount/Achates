# M5-mutdeep-f2: K5 fixture-build setup repair

Builder, 2026-10-15, resumed 6988ecc9 on the operator's answer.

The missing --out was my own setup defect. KPlants now builds this vector
through RunCatalog.fixtureBuildCommand, supplying <root> and <built>,
then selects P3. KSteps fills <built> with its private tree's
build/K-data/built path. No listed producer or approved rule changes.
K5 will use this helper when its archived driver is restored after this
small repair commit. The remaining archived scaffolding is still absent.

The setup-only Java 21 probe compares the exact vector with the existing
RunCatalog builder plus P3, and passes. It compiles with absolute explicit
class/source/output paths, names its working directory, and uses a private
scratch store; it starts no achates command. Probe and output:
m5-mutdeep-f2-domain-data/k5-out-repair/.

Foreground T0 and the ordinary hook use the container's ACHATES_CACHE
unchanged. No host-load wait, push, plant, fixture or assertion edit.

Foreground T0 PASS W128.5/C200.3/f1/Q4/S240, every step ok. Complete
printed output/table retained in k5-out-repair/t0.log and docs/runs/M5.md.
This is a T0 checkpoint, not a forced CLI module measurement.
