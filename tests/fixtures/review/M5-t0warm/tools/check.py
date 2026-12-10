#!/usr/bin/env python3
"""Reviewer's judge for M5-t0warm (docs/reviews/M5-t0warm.md): whether what each T0 test reads is in its Gradle task's cache key.

Usage: check.py <repo root> <dump.tsv> <reads.tsv> <token file>

<dump.tsv> is what tools/declared.gradle wrote for the root (-Pachates.t0=true). <reads.tsv> has one row per read, tab-separated:
    <task> file <glob>  <evidence>   every file of the root that the glob matches is under a declared input file or directory of the task;
                                     the glob must match at least one file (a renamed file fails the row rather than passing it)
    <task> env  <name>  <evidence>   the variable reaches the key: the token that run.sh gave it is in the value of a declared input property,
                                     or the variable is not in the test JVM's environment (Test.environment)
    *      jdk  -       <evidence>   for every module's test task: the version of the JVM that runs the tests (java.version) is in the value
                                     of a declared input property
    <task> lean <change> <evidence>  the Lean toolchain that lake resolves in lean/ reaches the key: run.sh dumped the root again with
                                     another installed toolchain put by <change> (ELAN_TOOLCHAIN: the variable; PATH: a `lake` first on PATH
                                     that runs it), to <dump.tsv>.<change>, and a leaf input property of the task differs between the dumps
A property value counts only when it is a leaf: the dump writes a nested bean as "(<class>) <toString>", whose text is not what Gradle
fingerprints. <token file> has lines "<name>\t<token>". Prints one line per row; exit 1 when a row fails.
"""
import glob
import os
import sys

root, dump_file, reads_file, token_file = sys.argv[1:5]

def load(path):
    files, props, envs, tasks = {}, {}, {}, set()
    jvm = None
    with open(path, encoding='utf-8') as f:
        for line in f:
            parts = line.rstrip('\n').split('\t')
            if parts[1] == 'jvm':
                jvm = parts[2]
                continue
            task, kind = parts[0], parts[1]
            tasks.add(task)
            if kind == 'file':
                files.setdefault(task, set()).add(parts[2])
            elif kind == 'prop':
                value = parts[3] if len(parts) > 3 else ''
                if not value.startswith('('):
                    props.setdefault(task, []).append((parts[2], value))
            elif kind == 'env':
                envs.setdefault(task, set()).add(parts[2])
    return files, props, envs, tasks, jvm

files, props, envs, tasks, jvm = load(dump_file)
tokens = dict(line.rstrip('\n').split('\t') for line in open(token_file, encoding='utf-8') if line.strip())

fails = 0
def verdict(ok, text):
    global fails
    print(('ok   ' if ok else 'FAIL ') + text)
    fails += 0 if ok else 1

def covered(task, rel):
    declared = files.get(task, set())
    return rel in declared or any(rel.startswith(d.rstrip('/') + '/') for d in declared)

if jvm is None or not tasks:
    verdict(False, 'the dump names no JVM or no test task: tools/declared.gradle did not run')
for task in sorted(tasks):
    if 'PATH' not in envs.get(task, set()) and not props.get(task):
        verdict(False, f'{task}: the dump has neither the environment nor the properties of the task')

with open(reads_file, encoding='utf-8') as f:
    for line in f:
        if not line.strip() or line.startswith('#'):
            continue
        task, kind, what, evidence = line.rstrip('\n').split('\t')
        if kind == 'file':
            if task not in tasks:
                verdict(False, f'{task} {what}: no such test task in the dump ({evidence})')
                continue
            matched = sorted(os.path.relpath(p, root) for p in glob.glob(os.path.join(root, what), recursive=True) if os.path.isfile(p))
            if not matched:
                verdict(False, f'{task} reads {what}: the glob matches no file of the root ({evidence})')
                continue
            missing = [m for m in matched if not covered(task, m)]
            verdict(not missing, f'{task} reads {what} ({len(matched)} file(s)): '
                    + ('all declared' if not missing else f'{len(missing)} not declared, e.g. {missing[0]}') + f' ({evidence})')
        elif kind == 'env':
            token = tokens[what]
            in_key = any(token in v for _, v in props.get(task, []))
            in_env = what in envs.get(task, set())
            verdict(in_key or not in_env, f'{task} reads ${what}: ' + ('in an input property' if in_key else
                    'not in the test JVM\'s environment' if not in_env else 'in the test JVM\'s environment and in no input property') + f' ({evidence})')
        elif kind == 'jdk':
            lacking = [t for t in sorted(tasks) if not any(jvm and jvm in v for _, v in props.get(t, []))]
            verdict(not lacking, f'the JVM of the tests, {jvm}, is in an input property of ' + (f'all {len(tasks)} test tasks' if not lacking else
                    f'{len(tasks) - len(lacking)} of {len(tasks)} test tasks; not of {", ".join(lacking)}') + f' ({evidence})')
        elif kind == 'lean':
            if task not in tasks:
                verdict(False, f'{task} lean {what}: no such test task in the dump ({evidence})')
                continue
            if not os.path.isfile(f'{dump_file}.{what}'):
                verdict(False, f'{task} runs the Lean toolchain: run.sh made no dump under the change {what} ({evidence})')
                continue
            other = load(f'{dump_file}.{what}')[1].get(task, [])
            changed = sorted(set(props.get(task, [])) ^ set(other))
            verdict(bool(changed), f'{task} runs the Lean toolchain; another one put by {what}: ' + (
                    f'changes input property {changed[0][0]}' if changed else 'no leaf input property changes') + f' ({evidence})')
        else:
            verdict(False, f'unknown row kind {kind}')
print(f'{fails} row(s) failed')
sys.exit(1 if fails else 0)
