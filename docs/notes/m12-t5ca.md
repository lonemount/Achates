# M12-T5ca — generated-model compiler cost at real sizes

**Decision — answered and closed:** the operator (2026-11-02 about
07:40 -0800), applying the person's size rule (2026-10-31 about 11:24 -0700:
“Does more divisions materially change if the emitter works? If not, these
kind of stress test doesn't make much sense to me. Think through and make
a wise decision”), records this compiler limit as a measurement that blocks
nothing. The operator judges that no real method in the four-library size
sample has the failing shape. No compiler repair or change to the model's
elaborated term is opened; no emitter, golden or limit change is made.

**C2 release-note limit:** a method with about 180 or more stores through
one borrowed array element fails to build its model, with no theorem and
no false claim. The measured first failure remains 180 stores; 179 pass.

### Four-library bytecode scan (closure, 2026-11-02)

The supplied script is saved unchanged as
`docs/notes/m12-t5ca/scan-borrowed-stores.py`. It ran **once**, in the
foreground with `python3 -I`, on the same four libraries as the size rule's
241,111 methods. The command, from this worktree's root:

```sh
python3 -I docs/notes/m12-t5ca/scan-borrowed-stores.py \
  .gradle-user/caches/modules-2/files-2.1/org.jetbrains.kotlinx/kotlinx-coroutines-core-jvm/1.8.0/*/kotlinx-coroutines-core-jvm-1.8.0.jar \
  .gradle-user/caches/modules-2/files-2.1/org.eclipse.jdt/ecj/3.46.100/*/ecj-3.46.100.jar \
  .gradle-user/caches/modules-2/files-2.1/org.jetbrains.kotlin/kotlin-stdlib/2.4.20/*/kotlin-stdlib-2.4.20.jar \
  .gradle-user/caches/modules-2/files-2.1/org.jetbrains.kotlin/kotlin-compiler-embeddable/2.4.20/*/kotlin-compiler-embeddable-2.4.20.jar \
  > build/m12-t5ca-close-scan.txt 2>&1
```

Its complete output (exit 0):

```text
methods 241111
[('stores>=100', 69), ('stores>=100,aaload>=1', 2), ('stores>=180', 27), ('stores>=180,aaload>=1', 1), ('stores>=264', 14), ('stores>=264,aaload>=1', 1), ('stores>=400', 9)]
[]
(338, 10, 'org/jetbrains/kotlin/com/intellij/openapi/util/text/Pluralizer.<clinit>()V')
(145, 1, 'org/eclipse/jdt/internal/compiler/parser/TerminalToken.<clinit>()V')
(83, 83, 'org/jetbrains/kotlin/ir/declarations/IrDeclarationOrigin$Companion.<clinit>()V')
(72, 71, 'org/jetbrains/kotlin/ir/expressions/IrStatementOrigin$Companion.<clinit>()V')
(60, 60, 'org/jetbrains/kotlin/config/nativeBinaryOptions/BinaryOptions.<clinit>()V')
```

The maximum of `min(array stores, aaload instructions)` is **83**, against
the measured first failure at 180. Only one method has at least 180 array
stores and any `aaload`: Pluralizer's class initializer, **338 stores and
10 aaloads**, identified by the operator as an initializer of fresh arrays.
All requested counts match.

This is an **upper-bound reading** of candidate stores from bytecode
counts: all array stores are counted, including unrelated and fresh-array
stores. The `min` figure measures instruction co-occurrence; it does not
follow dataflow or see which local a store goes through, whether a target
is borrowed, or whether stores share one element. In particular, one saved
`aaload` result can feed multiple stores, so `min` is not a per-local bound
on those stores. The scan does not establish an ownership fact or prove
the absence of the failing model shape; the closure is the operator's
size-rule decision above.

## Scope and current result

2026-11-02, branch `M12-T5ca`, baseline emitter `325b04657` (the
opening `main`), lane S2, cores 16–19, 16 GB. The claim is `d876428af`.
No emitter, runtime, compiler pin, limit, promise or golden has changed.
The task-specific instruction defers `make gate` to a lane-T continuation.

The first default-limit failure of the borrowed-child shape is **180 stores,
545 IR statements, 903 generated monadic binds**, before any Tv module.
179 stores (542 statements, 898 binds) build. This lies below the generic
800-statement boundary; the shape-specific size decision is above. All five
comparison shapes build to their last size at or below 800 statements. The division
comparison also records 64 divisions, the actual division-count boundary.

`binds` counts source `do` binds: `let … ← …` plus standalone Java checks;
`let ←` is reported separately. Plain `let` assignments are not monadic binds.
Seconds are the foreground `scripts/lake.sh -C <pkg> build Funs` wall time,
including Lake/preflight and the package's Types/Consts. No Tv is requested.
These are observations, not a raised resource allowance. Each package uses
the generated `maxRecDepth 16384` unchanged and default 200000 heartbeats.

## Doubling, then bisection (default limits)

| Shape | Count | IR statements | Binds | `let ←` | Wall s | Result |
|---|---:|---:|---:|---:|---:|---|
| child | 1 | 8 | 8 | 4 | 0.673151 | ok |
| child | 2 | 11 | 13 | 7 | 0.671619 | ok |
| child | 4 | 17 | 23 | 13 | 0.670516 | ok |
| child | 8 | 29 | 43 | 25 | 0.672692 | ok |
| child | 16 | 53 | 83 | 49 | 0.769832 | ok |
| child | 32 | 101 | 163 | 97 | 1.063741 | ok |
| child | 64 | 197 | 323 | 193 | 2.071428 | ok |
| child | 128 | 389 | 643 | 385 | 6.577271 | ok |
| child | 256 | 773 | 1283 | 769 | 14.885459 | LCNF simp |
| child | 192 | 581 | 963 | 577 | 14.182996 | LCNF compiler |
| child | 160 | 485 | 803 | 481 | 10.481936 | ok |
| child | 176 | 533 | 883 | 529 | 12.882175 | ok |
| child | 184 | 557 | 923 | 553 | 13.876165 | LCNF compiler |
| child | 180 | 545 | 903 | 541 | 14.787373 | LCNF compiler |
| child | 178 | 539 | 893 | 535 | 13.477561 | ok |
| child | 179 | 542 | 898 | 538 | 14.784915 | ok |
| parameter | 1 | 4 | 3 | 1 | 0.664386 | ok |
| parameter | 2 | 7 | 6 | 2 | 0.670409 | ok |
| parameter | 4 | 13 | 12 | 4 | 0.673413 | ok |
| parameter | 8 | 25 | 24 | 8 | 0.673675 | ok |
| parameter | 16 | 49 | 48 | 16 | 0.670962 | ok |
| parameter | 32 | 97 | 96 | 32 | 0.771417 | ok |
| parameter | 64 | 193 | 192 | 64 | 1.063322 | ok |
| parameter | 128 | 385 | 384 | 128 | 2.471691 | ok |
| parameter | 256 | 769 | 768 | 256 | 9.372090 | ok |
| parameter | 266 | 799 | 798 | 266 | 10.875974 | ok |
| field | 1 | 3 | 2 | 1 | 0.664674 | ok |
| field | 2 | 5 | 4 | 2 | 0.665330 | ok |
| field | 4 | 9 | 8 | 4 | 0.665539 | ok |
| field | 8 | 17 | 16 | 8 | 0.665035 | ok |
| field | 16 | 33 | 32 | 16 | 0.663051 | ok |
| field | 32 | 65 | 64 | 32 | 0.773526 | ok |
| field | 64 | 129 | 128 | 64 | 0.971230 | ok |
| field | 128 | 257 | 256 | 128 | 1.569636 | ok |
| field | 256 | 513 | 512 | 256 | 4.473923 | ok |
| field | 399 | 799 | 798 | 399 | 10.473125 | ok |
| scalar | 1 | 2 | 0 | 0 | 0.663384 | ok |
| scalar | 2 | 3 | 0 | 0 | 0.663088 | ok |
| scalar | 4 | 5 | 0 | 0 | 0.670114 | ok |
| scalar | 8 | 9 | 0 | 0 | 0.670768 | ok |
| scalar | 16 | 17 | 0 | 0 | 0.674811 | ok |
| scalar | 32 | 33 | 0 | 0 | 0.673297 | ok |
| scalar | 64 | 65 | 0 | 0 | 0.663463 | ok |
| scalar | 128 | 129 | 0 | 0 | 0.664197 | ok |
| scalar | 256 | 257 | 0 | 0 | 0.770493 | ok |
| scalar | 512 | 513 | 0 | 0 | 0.871576 | ok |
| scalar | 799 | 800 | 0 | 0 | 1.171290 | ok |
| division | 1 | 3 | 2 | 1 | 0.669922 | ok |
| division | 2 | 5 | 4 | 2 | 0.670659 | ok |
| division | 4 | 9 | 8 | 4 | 0.672031 | ok |
| division | 8 | 17 | 16 | 8 | 0.672792 | ok |
| division | 16 | 33 | 32 | 16 | 0.672053 | ok |
| division | 32 | 65 | 64 | 32 | 0.668277 | ok |
| division | 64 | 129 | 128 | 64 | 0.764163 | ok |
| division | 128 | 257 | 256 | 128 | 1.271095 | ok |
| division | 256 | 513 | 512 | 256 | 2.972326 | ok |
| division | 399 | 799 | 798 | 399 | 6.475271 | ok |
| call | 1 | 3 | 1 | 1 | 0.372092 | ok |
| call | 2 | 5 | 2 | 2 | 0.674348 | ok |
| call | 4 | 9 | 4 | 4 | 0.670785 | ok |
| call | 8 | 17 | 8 | 8 | 0.663375 | ok |
| call | 16 | 33 | 16 | 16 | 0.664555 | ok |
| call | 32 | 65 | 32 | 32 | 0.663638 | ok |
| call | 64 | 129 | 64 | 64 | 0.765208 | ok |
| call | 128 | 257 | 128 | 128 | 0.865751 | ok |
| call | 256 | 513 | 256 | 256 | 1.172192 | ok |
| call | 399 | 799 | 399 | 399 | 1.764983 | ok |

The search order is the row order within each shape. A failure bisects the
interval from the last pass; a shape with no failure stops at its largest
count within 800 statements. The checked-division comparison above 64 is
only a statement-count comparison, not evidence of a real division count.

Two initial call probes (512/799 calls) used an incorrect cap: the lifter
emits both a temporary assignment for the call and an assignment to `x`.
Those inputs had 1025/1599 statements. They are excluded from every threshold
and conclusion above; the corrected cap is 399 calls / 799 statements.
The raw log retains that mistake. An initial single-entry call extraction
was refused with `UNKNOWN_EXTERNAL:size.Probe#step(I)I`; the corrected driver
explicitly extracts both entry methods. No rejected method is counted.

## Pinned Lean source and compiler traces

Inspected the installed v4.34.1 sources under
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`:

- [ConfigOptions.lean](https://github.com/leanprover/lean4/blob/v4.34.1/src/Lean/Compiler/LCNF/ConfigOptions.lean):
  `compiler.small` defaults to 1 and controls a size-based inlining decision;
  it is not a heartbeat or recursion budget.
- `Lean/Compiler/LCNF/Simp/SimpM.lean:187–206`: `shouldInlineLocal` returns
  true unconditionally for `.once` / `.mustInline`; only other locals use
  `isSmall`. Setting `compiler.small 0` cannot disable that path.
- `Lean/Compiler/LCNF/Simp/FunDeclInfo.lean:16–37`: `.once` means a local
  function is applied once and must be inlined.
- `Lean/Compiler/LCNF/Simp/Main.lean:265–302`: the simplifier normalizes
  such local bodies, simplifies the continuation and inlines local calls.
- `Lean/Compiler/LCNF/Simp.lean:23–58`: the compiler's own
  `trace.Compiler.simp.stat` reports output size, visited nodes, and global /
  local inline counts; simplification repeats when a pass changes code.
- `Lean/Compiler/LCNF/Passes.lean:94–120`: the first `simp` is in the base
  phase, before specialization or closed-term extraction.
- `Lean/Compiler/LCNF/PhaseExt.lean:202–219` and `ToDecl.lean:135`: imported
  compiler declarations already carry their inlining metadata. Updating an
  imported declaration's surface attribute does not rewrite that stored IR.

The smallest failing input, with only compiler trace options added, reports:

```text
[Compiler.simp.stat] size.Probe.write, size: 6323, # visited: 2456161, # inline: 540, # inline local: 3612
[Compiler.simp.stat] size.Probe.write, size: 6323, # visited: 5421, # inline: 0, # inline local: 0
```

Its global inline trace contains 180 each of `Java.aaload.real`,
`Java.iastore.real` and `Java.aastore.real`. With `compiler.small 0`, the
first pass still has **2455081 visits and 3612 local inlines** (zero global
inlines), with the same 6323-node output. Subsequent passes also inline
360 array-access wrappers. The first pass's repeated local-continuation
processing dominates; the size threshold removes only 1080 of 2.46 million
visits. This is an inference from the compiler counters and the cited
mandatory-local-inline branch, not a claim about a successful repair.

The traced failure can be labelled `LCNF simp` where the uninstrumented
neighbor reports `LCNF compiler`: trace formatting also consumes allocations.
Only uninstrumented builds determine the threshold table.

## Compiler-only options and their costs

The original reported size was also reproduced by this driver: **264 stores,
797 statements, 1323 binds (793 `let ←`)**, accepted with `writes=[rows]`.
The foreground `build Funs` failed at `LCNF simp` in 14.885388 s.
Thus the issue is not only a threshold artifact at 180 stores.

These uninstrumented option experiments use the same generated definition,
with `set_option compiler.small N in` immediately before it. They run through
`scripts/lake.sh -C <pkg> env lean <file>` (rather than Lake's build target),
so their seconds are a separate comparison. No heartbeat, recursion or other
resource allowance changes. Both the smallest failure and the reported size
still fail:

| Store count | Inlining option | Wall s | Default-limit failure stage |
|---|---|---:|---|
| 180 | default (`compiler.small 1`) | 12.985958 | LCNF compiler |
| 180 | `compiler.small 0` | 13.280265 | LCNF compiler |
| 180 | `compiler.small 2` | 13.021281 | LCNF compiler |
| 180 | `compiler.small 10` | 14.740257 | LCNF simp |
| 264 | default (`compiler.small 1`) | 14.632345 | LCNF simp |
| 264 | `compiler.small 0` | 14.592961 | LCNF simp |
| 264 | `compiler.small 2` | 14.718488 | LCNF simp |
| 264 | `compiler.small 10` | 14.663725 | LCNF simp |

`compiler.small 0` is the intended narrow candidate, but its removal of
size-based global inlining leaves the mandatory local-inlining work.
Thresholds 2 and 10 also fail; neither is a usable cure. The source's other
compiler options govern checks, debug traces, recursion/specialization caps,
closed-term extraction, reuse, or experimental separate compilation; they
do not expose a switch for the `.once` / `.mustInline` path above.
Specialization and closed-term extraction are later than the expensive base
simp. A new optimization option or a compiler algorithm change would be a
separate compiler repair, not an existing option supported by these results.

The compiler's own first-pass counters show quadratic visit growth beside
linear output growth (the 179/180 traces exhaust heartbeats later; their
uninstrumented outcomes remain the threshold evidence):

| Stores | Output nodes | Nodes visited | Global inlines | Local inlines | Traced result |
|---|---:|---:|---:|---:|---|
| 64 | 2263 | 316541 | 192 | 1292 | ok |
| 128 | 4503 | 1247421 | 384 | 2572 | ok |
| 179 | 6288 | 2429091 | 537 | 3592 | default heartbeat limit |
| 180 | 6323 | 2456161 | 540 | 3612 | default heartbeat limit |

Doubling 64 to 128 stores raises visits from 316541 to 1247421 (3.94×),
while output nodes rise from 2263 to 4503 (1.99×). The method being compiled
is `size.Probe.write`; the growing pass is the first base-phase LCNF `simp`,
whose local bind-continuation inlining is independent of `compiler.small`.
The trace counters establish the cost mechanism without changing the model
or increasing a limit. No term-preservation check or runtime success is
claimed for a cure: none was adopted. Consequently the brief's conditional
new unit test, failing-size regression, module test and `make proofs` repair
acceptance do not apply. No review request is needed for this docs-only diff.

The unchecked-call source has one JVM local slot but one lifted temporary
per call: the 399-call statement-count comparison has 399 IR temporary
locals. The measured 128-call point has 128 such locals and 257 statements,
and builds in 0.865751 s. It is also inside a 140-IR-local reading of the
real-size bound. The child failure has only two IR locals and four
parameters, so its real-size status does not depend on that distinction.

## Reproduction driver

Run from this worktree. Save the following as `build/m12-t5ca/measure.py`,
then run it in the foreground:

```sh
mkdir -p build/m12-t5ca
python3 build/m12-t5ca/measure.py > build/m12-t5ca/measure.log 2>&1
```

```python
import argparse,json,math,re,subprocess,time
from pathlib import Path
ROOT=Path.cwd()
BASE=ROOT/'build/m12-t5ca'
CAP={'child':265,'parameter':266,'field':399,'scalar':799,'division':399,'call':399}

def run(args,log):
    start=time.monotonic()
    with log.open('w') as f:
        p=subprocess.run([str(a) for a in args],stdout=f,stderr=subprocess.STDOUT)
    return p.returncode,round(time.monotonic()-start,6)

def case(shape,n):
    d=BASE/f'{shape}{n}'
    d.mkdir(exist_ok=True)
    (d/'classes').mkdir(exist_ok=True)
    header='package size; public final class Probe { public int x; '
    sig={'child':'write([[IIII)V','parameter':'write([III)V','field':'write(Lsize/Probe;I)V','scalar':'write(II)I','division':'write(II)I','call':'write(I)I'}[shape]
    if shape=='child':
        method='public static void write(int[][] rows,int row,int i,int v){int[] child=rows[row];'+'child[i]=v;'*n+'}'
    elif shape=='parameter':
        method='public static void write(int[] a,int i,int v){'+'a[i]=v;'*n+'}'
    elif shape=='field':
        method='public static void write(Probe a,int v){'+'a.x=v;'*n+'}'
    elif shape=='scalar':
        method='public static int write(int x,int y){'+'x+=y;'*n+'return x;}'
    elif shape=='division':
        method='public static int write(int x,int y){'+'x/=y;'*n+'return x;}'
    else:
        method='public static int step(int x){return x+1;} public static int write(int x){'+'x=step(x);'*n+'return x;}'
    (d/'Probe.java').write_text(header+method+'}\n')
    commands=[['javac','-g','-d',d/'classes',d/'Probe.java'],[ROOT/'bin/achates','extract','--classpath',d/'classes','--compiler','javac','--entry','size.Probe#'+sig,'--out',d/'ir.json'],[ROOT/'bin/achates','check',d/'ir.json','--out',d/'manifest.json'],[ROOT/'bin/achates','lean',d/'ir.json','--manifest',d/'manifest.json','--out',d/'pkg']]
    if shape=='call': commands[1] += ['--entry','size.Probe#step(I)I']
    for i,args in enumerate(commands):
        rc,sec=run(args,d/f'prepare{i}.log')
        if rc: raise RuntimeError(f'{shape}{n} preparation {i}: {rc}, see {d}')
    doc=json.loads((d/'ir.json').read_text())
    method=next(x for x in doc['methods'] if x['id']=='size.Probe#'+sig)
    def statements(node):
        if isinstance(node,dict):
            return sum(statements(v) for v in node.values())
        if isinstance(node,list):
            return sum(1 if isinstance(x,dict) and 'seq' not in x else statements(x) for x in node)
        return 0
    text=(d/'pkg/Funs.lean').read_text()
    rc,sec=run([ROOT/'scripts/lake.sh','-C',d/'pkg','build','Funs'],d/'build.log')
    output=(d/'build.log').read_text()
    failure=next((s.strip() for s in output.splitlines() if 'timeout at' in s or 'maximum recursion' in s or 'error:' in s),'')
    result={'shape':shape,'count':n,'statements':statements(method['body']),'binds':text.count('←')+len(re.findall(r'^  +_root_\.Java\.',text,re.M)), 'let_binds':text.count('←'),'seconds':sec,'exit':rc,'failure':failure}
    with (BASE/'measurements.jsonl').open('a') as f: f.write(json.dumps(result)+'\n')
    print(json.dumps(result),flush=True)
    return rc==0

def measure(shape):
    cached={r['count']:r['exit']==0 for r in map(json.loads,(BASE/'measurements.jsonl').read_text().splitlines()) if r['shape']==shape} if (BASE/'measurements.jsonl').exists() else {}
    def probe(n):
        if n not in cached: cached[n]=case(shape,n)
        return cached[n]
    lo=0;n=1
    while True:
        if not probe(n):
            hi=n
            while hi-lo>1:
                mid=(lo+hi)//2
                if probe(mid): lo=mid
                else: hi=mid
            print(f'THRESHOLD {shape}: last pass {lo}, first failure {hi}',flush=True)
            break
        lo=n
        if n==CAP[shape]:
            print(f'THRESHOLD {shape}: no failure through {n}',flush=True)
            break
        n=min(n*2,CAP[shape])

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('shapes',nargs='*',default=list(CAP));args=parser.parse_args()
    for shape in args.shapes: measure(shape)
```

For a compiler trace, copy the chosen package's `Funs.lean` to
`build/m12-t5ca/Trace180.lean`, add the following after the imports, then run
`scripts/lake.sh -C build/m12-t5ca/child180/pkg env lean "$PWD/build/m12-t5ca/Trace180.lean"`:

```lean
set_option trace.Compiler.simp.stat true
set_option trace.Compiler.simp.inline true
```

For the option-cost table and the additional size/counter observations,
save this second driver as `build/m12-t5ca/options.py` and run
`python3 build/m12-t5ca/options.py > build/m12-t5ca/options-run.log 2>&1`
in the foreground:

```python
import json,subprocess,time
from pathlib import Path
base=Path.cwd()/'build/m12-t5ca'
# Plain compiler runs: each uses the same generated definition and existing Types/Consts.
# No resource option is changed; only the documented inlining threshold is varied.
experiments=[(180,'default',''),(180,'small0','set_option compiler.small 0 in\n'),(180,'small2','set_option compiler.small 2 in\n'),(180,'small10','set_option compiler.small 10 in\n'),(264,'default',''),(264,'small0','set_option compiler.small 0 in\n'),(264,'small2','set_option compiler.small 2 in\n'),(264,'small10','set_option compiler.small 10 in\n')]
# The reported 264-store input is reproduced with the same generator, at 797 statements.
import runpy
measure=runpy.run_path(str(base/'measure.py'))
measure['case']('child',264)
for n,name,option in experiments:
    source=(base/f'child{n}/pkg/Funs.lean').read_text()
    source=source.replace('def size.Probe.write ',option+'def size.Probe.write ')
    path=base/f'Option_{n}_{name}.lean';path.write_text(source)
    log=base/f'option-{n}-{name}.log'
    start=time.monotonic()
    with log.open('w') as out:
        rc=subprocess.run([str(Path.cwd()/'scripts/lake.sh'),'-C',str(base/f'child{n}/pkg'),'env','lean',str(path)],stdout=out,stderr=subprocess.STDOUT).returncode
    result={'count':n,'option':name,'seconds':round(time.monotonic()-start,6),'exit':rc,'failure':next((s for s in log.read_text().splitlines() if 'error:' in s),'')}
    with (base/'options.jsonl').open('a') as out:out.write(json.dumps(result)+'\n')
    print(json.dumps(result),flush=True)
# Own compiler counters at the doubled sizes and the passing neighbor.
for n in [64,128,179]:
    text=(base/f'child{n}/pkg/Funs.lean').read_text().replace('def size.Probe.write ','set_option trace.Compiler.simp.stat true in\ndef size.Probe.write ')
    path=base/f'Stat{n}.lean';path.write_text(text)
    with (base/f'stat{n}.log').open('w') as out:
        rc=subprocess.run([str(Path.cwd()/'scripts/lake.sh'),'-C',str(base/f'child{n}/pkg'),'env','lean',str(path)],stdout=out,stderr=subprocess.STDOUT).returncode
    print(f'STAT {n}: exit {rc}',flush=True)
```

## Raw evidence inventory

Raw output stays under `build/m12-t5ca/`; the commands and deciding counters
are above. These hashes identify this run, including the two discarded
out-of-range call probes in the raw measurements. No raw evidence is
committed.

| Relative path below `build/m12-t5ca/` | Bytes | SHA-256 |
|---|---:|---|
| `measure.py` | 4083 | `459355a9d3e69f6dd9d3ab42f37a940d707cf65b5958107fb4a928b406374a64` |
| `measurements.jsonl` | 9650 | `25dd6c3df7487299d1f974a0173a2536de6a92eb18b4b4deecc561219d5e98a9` |
| `options.py` | 2141 | `aeb6386ec9e69a8573092fac0d457675daa837f9c4274ffe76b9aac4e1c382dc` |
| `options.jsonl` | 2348 | `dc63ea5d91c64e1fc44eeae7d20a561adc307db64ae2c1c33ad7fe3a754ea338` |
| `trace180.log` | 22626 | `c976c4dd7fa043ac14badf418aa172090d3217a2982ec1087842809b61c965a2` |
| `small0-trace180.log` | 15553 | `efe30ad5a42c23c12af0fa221af56dd1b58b2b02379643a82d4b149140d1d755` |
| `stat64.log` | 700 | `47cf5a6a464be64f149f4b51c32063198f5d1d645073350551438b0103f7b402` |
| `stat128.log` | 701 | `e281f9a4a6bf5a84b0a004a7586096312bc2c01a7e4942f9101d4d3ec3bcd115` |
| `stat179.log` | 1065 | `e72af97730b0bb402d326c0a7bebeb6e4f3e9b2266e6877d385caefe1e6ec2c8` |
| `child179/pkg/Funs.lean` | 62526 | `2de49594e545ddab76ec384a2ab79468d89fc25997fd5383d3c07f3bda308b5d` |
| `child180/pkg/Funs.lean` | 62874 | `9e81152c8838bbf784abc8d72d9c44c0ad40bf4db41b5418a07960caedb27e58` |
| `child264/pkg/Funs.lean` | 92106 | `fd11bda3f19f770239ca567e278deb2f36ffcf9c7915d89aef272940ea6229ec` |

## Validation / continuation

Claim `make t0`: pass, wall 144.9 s, C=169.3 s, f=1.70,
judged=99.2/240.0 CPU s. The normal claim hook also passed: wall 13.2 s,
C=16.1 s, f=1.70, judged=9.4/240.0 CPU s. No test failure or M6-flake3.

Measurement checkpoint `make t0`: pass, wall 13.1 s, C=16.4 s, f=1.00,
judged=16.4/240.0 CPU s. Its normal hook passed at wall 13.2 s, C=16.1 s,
f=1.71, judged=9.4/240.0 CPU s (`d8172f639`). No test failure or M6-flake3.

The original no-cure path completed with thresholds and option costs
recorded, a compiler-side recommendation and a `Needs a human` item in
STATUS (`b216f7dbb`). That commit's subject has no next-owner marker, as
its brief requested. The closure decision above supersedes that
recommendation and closes the item. No gate was run on S2, per the explicit
task instruction. The measurement commits changed only `STATUS.md` and
this note; the closure also saves the supplied scan script. All existing
goldens are byte-identical because no tracked path under them changed.

Final explicit `make t0`: **pass**, wall 12.5 s, C=15.4 s, f=1.70,
judged=9.0/240.0 CPU s (`build/m12-t5ca/final-t0.log`). Record consistency
and `git diff --check` pass. All foreground measurement/trace commands have
finished; no test failure or M6-flake3 occurred. The final commit goes through
the normal hook.


### Closure validation (2026-11-02)

Clean opening `b216f7dbb`. The private dependency cache initially lacked
the four pinned jars; the unchanged t0 Gradle test/install command from
`scripts/gate.sh` lines 733 and 763 prepared them and passed in the
foreground (exit 0, `build/m12-t5ca-close-gradle.log`):

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

No test failure or M6-flake3 occurred. The single scan's output matches
the requested figures and the note's verbatim output block. A byte-for-byte
comparison against `b216f7dbb` confirms that the measurement tables, traces,
compiler-option results, reproduction drivers and raw evidence inventory
are unchanged. No source-change review request or S2 gate is opened.

Closure explicit `make t0`: **pass**, wall 15.1 s, C=18.4 s, f=1.69,
judged=10.8/240.0 CPU s (`build/m12-t5ca-close-t0.log`); every step ok.
The Gradle step was memoized after the successful unchanged foreground
test/install run. Scan/note consistency, unchanged measurement-section
comparison and `git diff --check` pass. The closure commit uses the normal
hook and the requested `(merge next)` subject marker.
