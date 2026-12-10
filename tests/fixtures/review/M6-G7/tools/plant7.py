#!/usr/bin/env python3
"""M6-G7 round 1: private copies of NativeTraceProbe.java with one named plant each (never the checkout's file).

  plant7.py <NativeTraceProbe.java> <out.java> <plant>

Plants (each edit must match exactly once in its scope, else the script fails):
  x86-all       raceTable's read through the x86-64 getdents64 (217): the request's first form, which F1 named (every spin a traced call)
  x86-window    only the per-spin read in descriptorRace's loop through x86-64 (the warm-up stays i386): a traced call in every window
  open-window   the observer opens and closes /dev/null after each arming: a descriptor opened, and a traced call, in the window
  table-first   the observer acts on the first returned entry outside the initial table, without reading its link: the table predicts
  getdents-141  the thunk's call is i386 getdents (141, struct linux_dirent) instead of getdents64 (220)
  thunk-rwx     the thunk's page becomes RWX instead of RX
  one-read      raceTable's one-read guard dropped (size>byteSize instead of size>byteSize-32): a partial table is taken as whole
"""
import pathlib,sys
def once(text,old,new,what):
    if text.count(old)!=1: sys.exit(f"plant7: {what}: edit matches {text.count(old)} times, not once: {old[:70]!r}")
    return text.replace(old,new)
def scoped(text,head,old,new,what):
    s=text.index(head); e=text.index("\n    }\n",s)+len("\n    }\n")
    return text[:s]+once(text[s:e],old,new,what)+text[e:]
src=pathlib.Path(sys.argv[1]).read_text(); out=pathlib.Path(sys.argv[2]); plant=sys.argv[3]
X86='NativeDomain.require(NativeDomain.call(217,directory,entries.address(),entries.byteSize()),"race getdents64")'
if plant=="x86-all":
    src=scoped(src,"    static long raceTable(","long size=RaceGetdents.read(directory,entries);",f"long size={X86};",plant)
elif plant=="x86-window":
    src=scoped(src,"    static void descriptorRace(","size=raceTable(directory,entries); // Exactly one getdents64 per spin",
               f'NativeDomain.require(NativeDomain.call(8,directory,0,0),"race table rewind"); size={X86}; //',plant)
elif plant=="open-window":
    src=scoped(src,"    static void descriptorRace(","                    armed.acquire();\n",
               "                    armed.acquire();\n                    NativeDomain.close(NativeDomain.require(NativeDomain.call(2,arena.allocateUtf8String(\"/dev/null\").address(),0,0),\"plant open\"));\n",plant)
elif plant=="table-first":
    src=scoped(src,"    static void descriptorRace(",
               "                            long n=NativeDomain.call(267,directory,entries.address()+offset+19,buffer.address(),buffer.byteSize());\n"
               "                            if(n==expected.length && Arrays.equals(expected,buffer.asSlice(0,n).toArray(ValueLayout.JAVA_BYTE))) {",
               "                            if(entries.get(ValueLayout.JAVA_BYTE,offset+19)!='.') {",plant)
elif plant=="getdents-141":
    src=once(src,"long result=(long)INVOKE.invokeExact(220L,ARGUMENTS); // i386 getdents64","long result=(long)INVOKE.invokeExact(141L,ARGUMENTS);",plant)
elif plant=="thunk-rwx":
    src=once(src,'NativeDomain.require(NativeDomain.call(10,CODE,4096,5),"race getdents64 thunk RX");','NativeDomain.require(NativeDomain.call(10,CODE,4096,7),"race getdents64 thunk RX");',plant)
elif plant=="one-read":
    src=scoped(src,"    static long raceTable(","size>entries.byteSize()-32","size>entries.byteSize()",plant)
else: sys.exit(f"plant7: unknown plant {plant}")
out.write_text(src)
