#!/usr/bin/env python3
"""C2-T1s review: packages above the bound for the validation check (decision "C2-T1r", item 1 (d); the task's entry, item 4).

  packages.py list <document>               the plants of the honest package of <document>, one a line
  packages.py make <plant> <honest> <out>   the honest package's sources with the plant's change of Ir.lean, in <out>
  packages.py judge <plant> <stdout> <exit> the check's answer against the plant's: `honest` validates, every other is
                                            refused at ir.term and validates no method
  packages.py uncover-control <honest> <out> the honest package with its records uncovered (`uncover`'s control: the check
                                            passes it as uncovered, exit 0)
  packages.py uncover <build log> <package> since C2-T1n: for a plant whose Tv.lean, as the tool wrote it, no longer builds on
                                            the changed Ir.lean. Requires that the log's errors are all in Tv.lean and that Ir
                                            was built; rewrites the package's Tv.lean to its header and its records, each
                                            `tv-covered: no`, with no preparation line and no theorem; prints the first error

Each plant changes the package's Ir.lean, in a way a package's author could: the definitions stay well typed, and the package
builds (run.sh requires the plant to build before it asks the check). Until C2-T1n Tv.lean stayed as written and its theorem
still closed on every plant. Since C2-T1n (decision "C2-T1r", item 1, "The source": the library's commands read `Ir.doc`'s lists
through the writer's parts; decision "C2-T1zj": every lookup by the list's order) the preparation lines of Tv.lean stop on most
changed documents (a part gone, a key out of order), so the package as written does not build and the check would not be
asked. The library is not what the property is about: the check (`lean/AchatesProof/TvCheck`, unchanged) must refuse the
changed Ir.lean whatever Tv.lean holds. So run.sh builds the plant as written first; where that stops in Tv.lean alone, the
author's next move is made for him: the method's record says `tv-covered: no` and Tv.lean holds no command and no theorem
(`uncover`), which builds, and which the check would pass as `uncovered` (exit 0, its summary line) if it did not compare
Ir.lean. The judge is unchanged: the first refusal is `<package> ir.term`, no method is validated, no summary line.
The documents: g257 (the gate's: 257 methods), p600 (600 methods, 286 classes, 300 constants: every list of the document is
above the bound). q300 (a method of 65,537 statements, whose list of part names was cut as well) and its four plants of a
second-level list went with C2-T1zc: no class file holds such a method (decision "C2-T1zb").
"""
import os
import re
import shutil
import sys

M, K, C = "«#methodsmethodspart%d»", "«#constantsconstantspart%d»", "«#classesclassespart%d»"


def body(text, name):
    m = re.search(r"\ndef " + re.escape(name) + r" : [^\n]* :=\n  ([^\n]*)\n", text)
    if not m:
        raise SystemExit(f"packages.py: no definition of {name}")
    return m.group(1)


def set_body(text, name, new):
    old = body(text, name)
    head = re.search(r"\ndef " + re.escape(name) + r" : [^\n]* :=\n  ", text)
    return text[:head.end()] + new + text[head.end() + len(old):]


def drop(text, name):
    m = re.search(r"\ndef " + re.escape(name) + r" : [^\n]* :=\n  [^\n]*\n", text)
    if not m:
        raise SystemExit(f"packages.py: no definition of {name}")
    return text[:m.start()] + text[m.end():]


def names(term):
    """The names of `[a, b]` or `(_root_.List.flatten [a, b])`: both hold names only here."""
    inner = term[term.index("[") + 1:term.rindex("]")]
    return [x.strip() for x in inner.split(",")] if inner.strip() else []


def with_names(term, new):
    return term[:term.index("[") + 1] + ", ".join(new) + term[term.rindex("]"):]


def root(text, field):
    m = re.search(r"\n  " + field + r" := ([^\n]*)\n", text)
    return m.group(1)


def set_root(text, field, new):
    return text.replace(f"\n  {field} := {root(text, field)}\n", f"\n  {field} := {new}\n")


def swap(xs, i, j):
    xs = list(xs)
    xs[i], xs[j] = xs[j], xs[i]
    return xs


def entry(text):
    """One method's name in a part replaced by its neighbour's: the joined list holds a record twice and one never."""
    xs = names(body(text, M % 0))
    return set_body(text, M % 0, with_names(body(text, M % 0), xs[:5] + [xs[4]] + xs[6:]))


def part_missing(text):
    """A part that is gone, definition and name."""
    xs = names(root(text, "methods"))
    return set_root(drop(text, xs[0]), "methods", with_names(root(text, "methods"), xs[1:]))


def flat(field):
    def plant(text):
        """The list as one literal, as the writer before the change wrote it, the parts gone."""
        out, all_names = text, []
        for part in names(root(text, field)):
            all_names += names(body(text, part))
            out = drop(out, part)
        return set_root(out, field, "[" + ", ".join(all_names) + "]")
    return plant


def boundary(text):
    """The cut moved by one entry: the joined list is the same list, the parts are not the writer's."""
    a, b = names(body(text, M % 0)), names(body(text, M % 1))
    text = set_body(text, M % 0, with_names(body(text, M % 0), a[:-1]))
    return set_body(text, M % 1, with_names(body(text, M % 1), [a[-1]] + b))


def contents_swapped(text):
    """Two parts with each other's entries, the list of their names as written."""
    a, b = body(text, M % 0), body(text, M % 1)
    return set_body(set_body(text, M % 0, b), M % 1, a)


def root_of(field, change):
    def plant(text):
        return set_root(text, field, with_names(root(text, field), change(names(root(text, field)))))
    return plant


def part_of(name, change):
    def plant(text):
        return set_body(text, name, with_names(body(text, name), change(names(body(text, name)))))
    return plant


def extra_part(text):
    """A part of the writer's kept as written and unused, the list naming a copy under another name with one entry changed."""
    xs = names(body(text, M % 0))
    copy = "«#methodsmethodspart0'»"
    at = text.index("\ndef " + M % 0)
    text = text[:at] + f"\ndef {copy} : _root_.List _root_.Sem.Ir.MethodRecord :=\n  [{', '.join(swap(xs, 0, 1))}]\n" + text[at:]
    return set_root(text, "methods", root(text, "methods").replace(M % 0, copy))


def uncover(package):
    """Rewrites the package's Tv.lean to its header and its records, each `tv-covered: no`: no preparation line, no theorem.
    Returns (records, theorems gone), or None when Tv.lean is not of the form the tool writes."""
    path = os.path.join(package, "Tv.lean")
    text = open(path, encoding="utf-8").read()
    end = "-- Each record has a Lean string method id, sorted construct kinds, and coverage.\n"
    records = re.findall(r"^-- tv-method: .*\n-- tv-kinds: .+\n-- tv-covered: (?:yes|no)\n", text, re.M)
    theorems = len(re.findall(r"^theorem \S+\.tv : ", text, re.M))
    if text.count(end) != 1 or not records or theorems == 0:
        return None
    new = text[:text.index(end) + len(end)] + "".join("\n" + r.replace("-- tv-covered: yes\n", "-- tv-covered: no\n") for r in records)
    open(path, "w", encoding="utf-8").write(new)
    return len(records), theorems


PLANTS = {
    "g257": {
        "methods-entry": entry,
        "methods-part-missing": part_missing,
    },
    "p600": {
        "methods-entry": entry,
        "methods-part-missing": part_missing,
        "methods-order-in-part": part_of(M % 1, lambda xs: swap(xs, 0, 1)),
        "methods-root-skips": root_of("methods", lambda xs: [xs[0], xs[2]]),
        "methods-root-swapped": root_of("methods", lambda xs: swap(xs, 0, 1)),
        "methods-root-twice": root_of("methods", lambda xs: [xs[0], xs[0]] + xs[1:]),
        "methods-boundary": boundary,
        "methods-contents-swapped": contents_swapped,
        "methods-flat": flat("methods"),
        "methods-extra-part": extra_part,
        "constants-order-in-part": part_of(K % 0, lambda xs: swap(xs, 0, 1)),
        "constants-root-skips": root_of("constants", lambda xs: xs[:1]),
        "constants-root-swapped": root_of("constants", lambda xs: swap(xs, 0, 1)),
        "constants-flat": flat("constants"),
        "classes-root-swapped": root_of("classes", lambda xs: swap(xs, 0, 1)),
        "classes-root-twice": root_of("classes", lambda xs: xs + xs[-1:]),
    },
}


def main():
    command = sys.argv[1]
    if command == "list":
        print("honest")
        for name in PLANTS[sys.argv[2]]:
            print(name)
        return 0
    if command == "make":
        plant, honest, out = sys.argv[2:5]
        document = os.path.basename(honest.rstrip("/"))
        os.makedirs(out)
        for file in os.listdir(honest):
            if os.path.isfile(os.path.join(honest, file)):
                shutil.copy(os.path.join(honest, file), os.path.join(out, file))
        text = open(os.path.join(honest, "Ir.lean"), encoding="utf-8").read()
        new = PLANTS[document][plant](text)
        if new == text:
            raise SystemExit(f"packages.py: the plant {plant} changes nothing")
        open(os.path.join(out, "Ir.lean"), "w", encoding="utf-8").write(new)
        return 0
    if command == "judge":
        plant, out, status = sys.argv[2], open(sys.argv[3], encoding="utf-8").read(), sys.argv[4]
        lines = out.splitlines()
        if plant == "honest":
            good = (status == "0" and "ok\tp.E#value(I)I" in lines
                    and lines[-1:] == ["tv-check: 1 accepted, 1 validated, 0 uncovered"])
            print(f"{'PASS' if good else 'FAIL'}: honest: {lines[-1] if lines else 'no output'} (exit {status})")
            return 0 if good else 1
        if plant == "uncovered-control":
            good = (status == "0" and "uncovered\tp.E#value(I)I\tcoverage.record" in lines
                    and lines[-1:] == ["tv-check: 1 accepted, 0 validated, 1 uncovered"]
                    and not any(x.startswith("ok\t") or x.startswith("refused\t") for x in lines))
            print(f"{'PASS' if good else 'FAIL'}: uncovered-control: {lines[-1] if lines else 'no output'} (exit {status})")
            return 0 if good else 1
        refusals = [x for x in lines if x.startswith("refused\t")]
        good = (status == "1" and bool(refusals) and refusals[0].startswith("refused\t<package>\tir.term\t")
                and not any(x.startswith("ok\t") or x.startswith("tv-check:") for x in lines))
        said = refusals[0].split("\t", 3)[3][:110] if good else (lines[-1][:200] if lines else "no output")
        print(f"{'PASS' if good else 'FAIL'}: {plant}: {'refused at ir.term' if good else 'not refused at ir.term'}: {said} (exit {status})")
        return 0 if good else 1
    if command == "uncover":
        log, package = open(sys.argv[2], encoding="utf-8").read(), sys.argv[3]
        errors = [x for x in log.splitlines() if x.startswith("error: ")]
        tv_errors = [x for x in errors if x.startswith("error: Tv.lean:")]
        others = [x for x in errors if not x.startswith("error: Tv.lean:") and x != "error: build failed"]
        built = all(re.search(r"^✔ \[\d+/\d+\] Built " + mod + r" ", log, re.M) for mod in ("Types", "Consts", "Funs", "Ir"))
        if others or not tv_errors or not built:
            print("the build stops outside Tv.lean: " + (others[0][:160] if others else "no error of Tv.lean, or a module before it not built"))
            return 1
        done = uncover(package)
        if done is None:
            print("Tv.lean is not of the form the tool writes (its header, a record, a theorem)")
            return 1
        records, theorems = done
        first = re.match(r"error: (Tv\.lean:\d+):\d+: (.*)", tv_errors[0])
        print(f"{first.group(2)[:60]} at {first.group(1)}, the first of {len(tv_errors)} errors; {records} record(s) uncovered, {theorems} theorem(s) gone")
        return 0
    if command == "uncover-control":
        # The control of `uncover`: the honest package, Ir.lean as written, with its records uncovered. The check must pass it
        # as uncovered, so a plant's refusal comes from its Ir.lean and not from the uncovered Tv.lean.
        honest, out = sys.argv[2:4]
        os.makedirs(out)
        for file in os.listdir(honest):
            if os.path.isfile(os.path.join(honest, file)):
                shutil.copy(os.path.join(honest, file), os.path.join(out, file))
        return 0 if uncover(out) else 1
    raise SystemExit(f"packages.py: unknown command {command}")


if __name__ == "__main__":
    sys.exit(main())
