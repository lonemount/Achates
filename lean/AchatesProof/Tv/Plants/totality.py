#!/usr/bin/env python3
"""M12-T7a whole-package plants. All mutations are copies under build/."""
import pathlib
import re
import shutil
import subprocess

ROOT = pathlib.Path(__file__).resolve().parents[4]
OUT = ROOT / 'build/m12-t7a-totality-plants'
OUT.mkdir(parents=True, exist_ok=True)
LAKE = ['bash', str(ROOT / 'scripts/lake.sh')]
ROUTE = ['bash', str(ROOT / 'lean/AchatesProof/Tv/Plants/totality-tools.sh')]


def run(args, log, *, succeeds=True):
    with log.open('w') as stream:
        result = subprocess.run(args, cwd=ROOT, stdout=stream, stderr=subprocess.STDOUT)
    if (result.returncode == 0) != succeeds:
        raise SystemExit(f'plant: unexpected build result; see {log.relative_to(ROOT)}')
    return log.read_text()


def baseline(unit, name):
    package = OUT / name
    package.mkdir(exist_ok=True)
    run(ROUTE + ['generate', unit, str(package)], OUT / f'{name}-generate.log')
    run(LAKE + ['-C', str(package), 'build', 'Tv'], OUT / f'{name}-baseline.log')
    return package


def mutant(base, name):
    target = OUT / name
    if target.exists():
        shutil.rmtree(target)
    shutil.copytree(base, target, ignore=shutil.ignore_patterns('.lake'))
    return target


def refused(package, name, expected):
    # Dependencies must build: the plant is refused in the theorem's module.
    run(LAKE + ['-C', str(package), 'build', 'Types', 'Consts', 'Funs', 'Ir'], OUT / f'{name}-deps.log')
    text = run(LAKE + ['-C', str(package), 'build', 'Tv'], OUT / f'{name}.log', succeeds=False)
    if not re.search(r'error: Tv\.lean:\d+:\d+:', text) or expected not in text:
        raise SystemExit(f'plant: refusal outside the expected proof; see {name}.log')
    print(f'totality plant: {name} refused at Tv build')


base = baseline('javac/java/tricky/AlgoPopCount', 'popcount')
p2 = mutant(base, 'P2')
funs = p2 / 'Funs.lean'
src = funs.read_text()
assert src.count('def tricky.AlgoPopCount.popLongTricks (') == 1
src = src.replace('def tricky.AlgoPopCount.popLongTricks (', 'def tricky.AlgoPopCount.popLongTricks_ok (')
src += '''
structure tricky.W where
  bits : _root_.JLong
instance : _root_.Sem.Abs tricky.W where
  abs _ _ _ := none
  descr := {ty := .J}
def tricky.AlgoPopCount.popLongTricks (_ : tricky.W) : _root_.JResult _root_.JInt := .ok 42#32
'''
funs.write_text(src)
tv = p2 / 'Tv.lean'
src = tv.read_text()
pattern = r'(theorem tricky\.AlgoPopCount\.popLongTricks\.tv : .*? := by\n)  achates_tv'
body = '''    have h : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I"
        _root_.tricky.AlgoPopCount.popLongTricks_ok [] [.clinitOk,.noStackOverflow,.noOom] := by achates_tv
    have none_abs : ∀ (d : _root_.Sem.Ir.Doc) (hp : _root_.Sem.Heap) (n : Bool)
        (v : _root_.Sem.Val) (c : Bool), _root_.Sem.abstract (α := tricky.W) d hp n v c = none := by
      intro d hp n v c
      unfold _root_.Sem.abstract
      repeat' split
      all_goals rfl
    have none_apply (e : _root_.Sem.Entry) :
        _root_.Sem.Fn.apply tricky.AlgoPopCount.popLongTricks Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I" e = none := by
      simp [_root_.Sem.Fn.apply,_root_.Sem.Fn.applyAt,none_abs]
    refine ⟨h.1,?_⟩
    intro e hA hc ht arguments
    refine ⟨(h.2 e hA hc ht arguments).1,?_,?_⟩
    · simp only [none_apply,reduceCtorEq,exists_false]
    · intro r hr
      rw [none_apply] at hr
      cases hr'''
src, count = re.subn(pattern, lambda m: m[1] + body, src, flags=re.S)
assert count == 1
# The target theorem alone is planted; its six correct peers remain.
tv.write_text(src)
refused(p2, 'P2', 'unsolved goals')

base = baseline('assembler/java/spec/AllStaticField', 'all-static-field')
p3 = mutant(base, 'P3')
ir = p3 / 'Ir.lean'
src = ir.read_text()
old = '  classes := ['
assert src.count(old) == 1
src = src.replace(old, old + '{ name := "spec.AllStaticFieldU", kind := "final", super := "spec.AllStaticFieldT", fields := [], «sealed» := none }, ')
ir.write_text(src.replace('.closedWorld, ', ''))
tv = p3 / 'Tv.lean'
tv.write_text(tv.read_text().replace('.closedWorld, ', ''))
# F1 rejects the now-non-leaf carrier at the signature, before total decoding.
# Keep the same document, refused verdict and exact diagnostic comparison.
# TotalReaderTests.childDoc separately reaches the all-record tag obligation.
refused(p3, 'P3', 'reference signature metadata mismatch')

application = OUT / 'ApplicationDomain.lean'
shutil.copyfile(ROOT / 'lean/AchatesProof/Tv/Plants/ApplicationDomain.lean.in', application)
text = run(ROUTE + ['application', str(application)], OUT / 'ApplicationDomain.log', succeeds=False)
if 'unsolved goals' not in text or '⊢ False' not in text:
    raise SystemExit('plant: ApplicationDomain failed outside the value-existence proof')
print('totality plant: ApplicationDomain refused at proof build')
