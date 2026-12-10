#!/usr/bin/env python3
# The thirtieth note's probe (architect, 2026-10-16): makes one variant of copied mutation/ sources in place.
# A measurement of the answer's form, not the repair: "proto" is a strict Б2 (a) of a few lines in KSteps.compareRows
# (the first standard-error line must have the domain helper's form on both sides, else a STOP; `read` and `withheld`
# dropped from the compared form; every later line compared as sameLines does, numbered by the file's own lines).
#   python3 variants.py <dir> <knob>...     knobs: proto setup setup17 nolater ch17extra ch22unmoved stderrequal
import sys

d, knobs = sys.argv[1], set(sys.argv[2:])


def sub(name, old, new):
    p = f"{d}/{name}"
    t = open(p).read()
    assert t.count(old) == 1, (name, old)
    open(p, "w").write(t.replace(old, new))


# Every variant: CodeCacheReading.failure prints the cause it wraps, so a pass for the wrong reason shows.
sub("CodeCacheReading.java",
    "        if(!filled.isEmpty()) throw new Failure(",
    "        if(!filled.isEmpty()) System.out.println(\"probe-wrapped\\t\"+label+\"\\t\"+cause.getMessage());\n"
    "        if(!filled.isEmpty()) throw new Failure(")

if "proto" in knobs:
    later = "" if "nolater" in knobs else "            sameLinesAfterFirst(label,masked(a.stderr()),masked(b.stderr()));\n"
    sub("KSteps.java",
        "            sameLines(label,masked(a.stdout()),masked(b.stdout()));\n"
        "            sameLines(label,masked(a.stderr()),masked(b.stderr()));\n",
        "            String da=domainForm(label,masked(a.stderr())),db=domainForm(label,masked(b.stderr()));\n"
        "            if(!da.equals(db)) throw new Red(label+\" domain forms differ: \"+da+\" / \"+db);\n"
        "            sameLines(label,masked(a.stdout()),masked(b.stdout()));\n" + later)
    sub("KSteps.java",
        "    static Path masked(Path file) {",
        "    static final java.util.regex.Pattern DOMAIN=java.util.regex.Pattern.compile(\"domain: abi ([0-9]+), \\\\{([^}]*)\\\\}; no TCP; abstract UNIX/signal scopes\");\n"
        "    static String domainForm(String label,Path file) throws IOException {\n"
        "        String first; try(var input=Files.newBufferedReader(file)) { first=input.readLine(); }\n"
        "        var m=first==null ? null : DOMAIN.matcher(first);\n"
        "        if(m==null || !m.matches()) throw new IOException(\"STOP: \"+label+\" standard error's first line is not the domain helper's: \"+file+\" = \"+first);\n"
        "        var kept=new ArrayList<String>();\n"
        "        for(String pair:m.group(2).split(\", \")) { String key=pair.substring(0,pair.indexOf('=')); if(!key.equals(\"read\") && !key.equals(\"withheld\")) kept.add(pair); }\n"
        "        return \"abi \"+m.group(1)+\" \"+kept;\n"
        "    }\n"
        "    static void sameLinesAfterFirst(String label,Path a,Path b) throws IOException {\n"
        "        try(var left=Files.newBufferedReader(a); var right=Files.newBufferedReader(b)) {\n"
        "            left.readLine(); right.readLine();\n"
        "            for(long number=2;;number++) {\n"
        "                String x=left.readLine(),y=right.readLine();\n"
        "                if(!Objects.equals(x,y)) throw new Red(label+\" output differs at line \"+number+\": \"+a+\" = \"+x+\" / \"+b+\" = \"+y);\n"
        "                if(x==null) return;\n"
        "            }\n"
        "        }\n"
        "    }\n"
        "    static Path masked(Path file) {")

if "setup" in knobs or "setup17" in knobs:
    # The answer's setup: the verbatim record's first stderr line (K (d)'s K4 line, mutation/codecache-cases/b.stderr).
    sub("CodeCacheCases.java", "    final String original,err,baseline,block,report;\n",
        "    final String original,err,baseline,block,report;\n    final String domain;\n")
    sub("CodeCacheCases.java", "        int at=original.indexOf(\"diff, profile smoke\\n\");\n",
        "        domain=err.substring(0,err.indexOf('\\n'));\n        int at=original.indexOf(\"diff, profile smoke\\n\");\n")
    sub("CodeCacheCases.java", "var ca=read(coverage,\"first\\n765 of 765 met\\n\",\"\",",
        "var ca=read(coverage,\"first\\n765 of 765 met\\n\",domain+\"\\n\",")
    sub("CodeCacheCases.java", "var cb=read(coverage,block+\"first\\n765 of 765 met\\n\",pair+",
        "var cb=read(coverage,block+\"first\\n765 of 765 met\\n\",domain+\"\\n\"+pair+")
if "setup" in knobs:
    sub("CodeCacheCases.java", "var moved=read(coverage,block+\"765 of 765 met\\nfirst\\n\",\"\",",
        "var moved=read(coverage,block+\"765 of 765 met\\nfirst\\n\",domain+\"\\n\",")
    sub("KRuleCases.java", "    final KPlants.Plant plant;\n", "    final KPlants.Plant plant;\n    final String domain;\n")
    sub("KRuleCases.java", "        this.scratch=scratch;\n",
        "        this.scratch=scratch;\n        domain=Files.readAllLines(repo.resolve(\"mutation/codecache-cases/b.stderr\")).getFirst();\n")
    sub("KRuleCases.java", "Files.writeString(owner.resolve(\"stderr\"),err.replace(",
        "Files.writeString(owner.resolve(\"stderr\"),domain+\"\\n\"+err.replace(")

# Plants on the answer's form; each must make its case fail.
if "ch17extra" in knobs:
    sub("CodeCacheCases.java", "+pair+CodeCacheReading.TRY+\"\\n\",0,false,null);\n        same(coverage,ca,cb,false);",
        "+pair+CodeCacheReading.TRY+\"\\n\"+\"extra\\n\",0,false,null);\n        same(coverage,ca,cb,false);")
if "ch22unmoved" in knobs:
    sub("CodeCacheCases.java", "var moved=read(coverage,block+\"765 of 765 met\\nfirst\\n\",",
        "var moved=read(coverage,block+\"first\\n765 of 765 met\\n\",")
if "stderrequal" in knobs:
    sub("KRuleCases.java", "name.equals(\"stderr\") ? \"changed\\n\" : \"\");",
        "name.equals(\"stderr\") ? \"\" : \"\");")
