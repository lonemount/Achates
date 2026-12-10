#!/usr/bin/env python3
"""C1-S5-f1 item 11: private copies of NativeTraceProbe.java with one named plant each (never the checkout's file).

  plant5.py <NativeTraceProbe.java> <out.java> <plant> [<plant>...]

Plants (each edit must match exactly once, else the script fails):
  old-free, old-held     main's descriptorRace / heldDescriptor (tools/old/*.txt, pinned 2026-10-18) in place of the branch's
  taker-free             a /dev/null descriptor opened and kept before the 200 opens (on main's method: the forced taker, the flake's form;
                         on the fix: one more mover)
  taker-held             the same before the held form's go line (main's method: the held flake); within heldDescriptor only, before
                         its inline go read or its heldGo call, whichever it has (exactly one)
  movers-free            the fix: descriptors opened and kept at iterations 25, 75 and 150 as well (the number moves four times)
  racer-free             a thread that opens and closes /dev/null without pause for the whole run
  plus-free              the fix's observer acts on the located number plus one, and publishes the located one
  after-free             the fix's observer scans only once the open has returned to user space (acts after the return: no race)
  lower-free             a descriptor below the marker's number, opened before and closed inside the window (the builder's plant)
  count-free             both loops of the free form run 199 times (a changed count)
  order-free             a measurement, not a fix: the fix's observer reads the previously located number's link first, then the scan

Since M6-G7 (the free observer reads its own table, /proc/self/fd, with one getdents64 per spin, through a descriptor it keeps open from
just after the warmed /dev/null to the end): after-free, lower-free, racer-free and order-free edit that observer and its cleanup, each
within descriptorRace (exactly once there); the faults they plant are the ones above. plus-free's edit is unchanged; the number above the
marker is now that table's descriptor (run.sh says what each mode's red is).
"""
import pathlib,sys
here=pathlib.Path(__file__).resolve().parent
def once(text,old,new):
    if text.count(old)!=1: sys.exit(f"plant5: edit matches {text.count(old)} times, not once: {old[:60]!r}")
    return text.replace(old,new)
def method(text,head):
    s=text.index(head); e=text.index("\n    /**",s); return s,e+1
def race(text,old,new):
    s,e=method(text,"    static void descriptorRace("); return text[:s]+once(text[s:e],old,new)+text[e:]
src=pathlib.Path(sys.argv[1]).read_text(); out=pathlib.Path(sys.argv[2])
for plant in sys.argv[3:]:
    if plant in ("old-free","old-held"):
        name="descriptorRace" if plant=="old-free" else "heldDescriptor"
        s,e=method(src,f"    static void {name}("); src=src[:s]+(here/"old"/f"{name}.txt").read_text()+src[e:]
    elif plant=="taker-free":
        src=once(src,"\n        for(int i=0;i<200;i++) {","\n        long taker0=open(\"/dev/null\",0);\n        for(int i=0;i<200;i++) {")
    elif plant=="taker-held":
        # Scoped to heldDescriptor (M6-flake3-f1: the go read moved into heldGo, called once from it): main's methods keep the read
        # inline, the fix calls heldGo; exactly one of the two in the method, and the taker goes before it.
        s,e=method(src,"    static void heldDescriptor("); body=src[s:e]
        go=["        if(NativeDomain.call(0,0,input.address(),1)!=1) throw new IOException(\"held descriptor missing go line\");\n",
            "        heldGo(deadline,input);\n"]
        hits=[g for g in go if body.count(g)]
        if sum(body.count(g) for g in go)!=1: sys.exit(f"plant5: taker-held: the go wait matches {sum(body.count(g) for g in go)} times in heldDescriptor, not once")
        src=src[:s]+body.replace(hits[0],"        long taker0=open(\"/dev/null\",0);\n"+hits[0])+src[e:]
    elif plant=="movers-free":
        src=once(src,"            if(i==100) taker=open(\"/dev/null\",0);","            if(i==100) taker=open(\"/dev/null\",0);\n            if(i==25||i==75||i==150) open(\"/dev/null\",0);")
    elif plant=="racer-free":
        src=once(src,"\n        for(int i=0;i<200;i++) {",
                 "\n        var racing=new java.util.concurrent.atomic.AtomicBoolean(true);\n        Thread racer=Thread.ofPlatform().daemon(true).start(() -> { try { while(racing.get()) { long r=open(\"/dev/null\",0); NativeDomain.close(r); } } catch(Throwable e) { racing.set(false); } });\n        for(int i=0;i<200;i++) {")
        src=race(src,"\n        observer.join();","\n        racing.set(false); racer.join();\n        observer.join();")
    elif plant=="plus-free":
        src=once(src,"NativeDomain.call(3,found) : NativeDomain.call(33,source,found),\"race action\");","NativeDomain.call(3,found+1) : NativeDomain.call(33,source,found+1),\"race action\");")
    elif plant=="after-free":
        src=race(src,"                    int found=-1;\n                    for(;;) {\n                        size=raceTable(directory,entries);",
                 "                    int found=-1;\n                    while(returned.get()<0) Thread.onSpinWait();\n                    for(;;) {\n                        size=raceTable(directory,entries);")
    elif plant=="lower-free":
        src=race(src,"        long fd=open(\"/dev/null\",0), source=replacement","        long lower=open(\"/dev/null\",0);\n        long fd=open(\"/dev/null\",0), source=replacement")
        src=once(src,"\n        for(int i=0;i<200;i++) {","\n        NativeDomain.close(lower);\n        for(int i=0;i<200;i++) {")
    elif plant=="order-free":
        # the prior number's name is allocated once per open, so the spin itself allocates nothing; a hit acts as the scan's hit does
        src=race(src,"                    int found=-1;\n                    for(;;) {\n                        size=raceTable(directory,entries);",
                 "                    int found=-1;\n                    int prior=(int)located.get(); var priorName=prior>=0 ? arena.allocateUtf8String(Integer.toString(prior)) : null;\n"
                 "                    for(;;) {\n"
                 "                        if(priorName!=null) { long n=NativeDomain.call(267,directory,priorName.address(),buffer.address(),buffer.byteSize());\n"
                 "                            if(n==expected.length && Arrays.equals(expected,buffer.asSlice(0,n).toArray(ValueLayout.JAVA_BYTE))) { found=prior; NativeDomain.require(source<0 ? NativeDomain.call(3,found) : NativeDomain.call(33,source,found),\"race action\"); break; } }\n"
                 "                        size=raceTable(directory,entries);")
    elif plant=="count-free":
        s,e=method(src,"    static void descriptorRace("); body=src[s:e]
        if body.count("i<200")!=2: sys.exit("plant5: count-free expects two loops of 200")
        src=src[:s]+body.replace("i<200","i<199")+src[e:]
    else: sys.exit(f"plant5: unknown plant {plant}")
out.write_text(src)
