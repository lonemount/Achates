#!/usr/bin/env bash
# The twenty-ninth note's F42 prototype (architect, 2026-10-16; a measurement of the repair's form, not the repair): a copy of the
# checkout's NativeTrace.java in which the walk's own state decides X3 against X4. `canonical` holds whether the component it reads lies
# beneath a literal it has taken (Y1), and `ownProc` answers "not the tracee's own" for every read the walk makes there; the name test
# (cwd/root/fd as the third name) is left in place. Then probe.sh on the copy.
#   bash docs/notes/m5-mutdeep-f2-n29/f42/proto.sh > docs/notes/m5-mutdeep-f2-n29/f42/proto.out     (from the checkout; seconds)
set -u
co=$PWD; W=$(mktemp -d /var/tmp/n29-f42p.XXXXXXXX)
cp "$co"/mutation/{NativeDomain,NativeTrace,TraceRecord}.java "$W/"
python3 - "$W/NativeTrace.java" <<'PY'
import sys
p = sys.argv[1]; t = open(p).read()
def sub(old, new):
    global t
    assert t.count(old) == 1, old
    t = t.replace(old, new)
sub("    boolean ownProc(long pid,Path path) throws Throwable {\n",
    "    boolean beneath;\n    boolean ownProc(long pid,Path path) throws Throwable {\n        if(beneath) return false;\n")
sub("        Path current=path.getRoot(), literal=null; String literalType=null;\n",
    "        Path current=path.getRoot(), literal=null; String literalType=null;\n        try {\n")
sub("            Path part=parts.removeFirst(); String name=part.toString();\n",
    "            Path part=parts.removeFirst(); String name=part.toString(); beneath=literal!=null;\n")
sub("        ObjectStat value=object(pid,current,!nofollow,false);\n",
    "        beneath=literal!=null;\n        ObjectStat value=object(pid,current,!nofollow,false);\n")
sub("                value.error==0 ? value : null);\n    }\n",
    "                value.error==0 ? value : null);\n        } finally { beneath=false; }\n    }\n")
open(p, "w").write(t)
PY
echo "prototype: $(diff "$co/mutation/NativeTrace.java" "$W/NativeTrace.java" | grep -c '^>') lines added"
SRC=$W bash "$co/docs/notes/m5-mutdeep-f2-n29/f42/probe.sh"
python3 -c 'import shutil,sys; shutil.rmtree(sys.argv[1])' "$W"
