# Makes TestReadsG.java: mutation/TestReads.java with the thirteenth note's Γ1 (the checkout's repository read
# after bound and bound-copy, before every other rule of place) and without the head's .git-component rule.
import sys
src = open(sys.argv[1]).read()
src = src.replace("public final class TestReads {", "public final class TestReadsG {\n    static List<Path> REPOSITORY=new ArrayList<>();", 1)
anchor = 'if (row.type().equals("regular-file") && copied(path,model)) return "bound-copy";\n'
assert anchor in src
src = src.replace(anchor, anchor + '        if (REPOSITORY.stream().anyMatch(path::startsWith)) return "red-git";\n', 1)
old = '        if (TraceKinds.git(path)) return "red-git";\n'
assert old in src
src = src.replace(old, '', 1).replace("TestReads.", "TestReadsG.")
open(sys.argv[2], "w").write(src)
