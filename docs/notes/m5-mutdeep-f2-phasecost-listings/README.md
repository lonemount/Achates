# PhaseCosts home measurement

The twentieth note's Ж1 and Ж2 replace the top-level listing retained at
d7103325. This helper lists the passwd home's whole tree without following
links: relative path, kind, size, mode, modification and change times.
It omits the top-level entries named `.`V or beginning `.`V`.` and their
descendants, where V is the container's ACHATES_VENDOR, passed by run.sh
before env -i. An empty V omits nothing; an invalid word exits 2.
Each listing prints V and its omitted names. The helper compares both
listings itself and prints its passing closing line only after S6 equal.

Copy PhaseCosts.java and run.sh to a new directory beneath /var/tmp, then
run that copy's run.sh from the clean checkout. The script builds with an
explicit empty class and source path. Its work, store and output belong
to that new directory. Product calls and their options are unchanged.

HomePlants calls a private copy of the helper's own home and sameHome
methods, with the note's Plant.java JVM in place of MC2. It implements
(ж0) to (ж8); each case records both lists and checks its required outcome.
Its subprocess has an explicit directory and absolute class path, and
an environment built from nothing. These are external measurement
stand-ins, not module tests or undeclared checkout inputs. The earlier
helpers and their runs remain untouched as records.
