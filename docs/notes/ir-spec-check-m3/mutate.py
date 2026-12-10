"""Replace the first occurrence of argv[1] by argv[2] in <dir>/src/BlockLifter.java (mutants.sh); exit 1 if the text is not there."""
import sys
p = sys.argv[3] + '/src/BlockLifter.java'
s = open(p).read()
if sys.argv[1] not in s:
    print("the text to mutate is not in BlockLifter.java:", sys.argv[1][:80])
    sys.exit(1)
open(p, 'w').write(s.replace(sys.argv[1], sys.argv[2], 1))
