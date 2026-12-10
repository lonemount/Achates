#!/usr/bin/env python3
"""facts6.py <root> --built <dir>: the class-file facts that M6-F1's headers and prose rest on, read with javap (not the
tool), so that a recompiled kotlinc, javac or ECJ that writes another shape is seen as a change of what the fixture tests:
  * KtNamedArgs: the reordered arguments are evaluated in source order and kept in temporaries (istore/iload), and every
    call is an invokestatic of the callee in its own order; no `$default` method exists (no default argument);
  * KtLetApplyAlso: every judged method has the `nop` of an inlined lambda's end (L21) or none, no invokedynamic, no
    Function1, no call of a kotlin.* method but Intrinsics.checkNotNullParameter (the lambda is inlined); applyCell has
    new/<init>/getfield/putfield of tricky.Cell; applyFresh has newarray;
  * KtBangBang: each `!!` is `dup; invokestatic Intrinsics.checkNotNull(Object)V` and no judged method calls
    checkNotNullParameter (nullable parameters have no such test); Cell has `static Cell gen(int)` and a companion;
  * UnsupKotlinStringTemplate: four methods have one invokedynamic of makeConcatWithConstants and String.length;
    templateOnlyPart has String.valueOf(I) and no invokedynamic; templateChar has i2c;
  * UnsupKotlinLambda: useLambda and useCapture have one invokedynamic each and the invokestatic of applyTwice, no boxing;
    applyTwice takes a Function1 and calls Function1.invoke;
  * UnsupCoroutine: both methods take a Continuation and return Object, call Boxing.boxInt/boxLong and have no
    invokedynamic, no instanceof, no checkcast and one class file (no continuation class);
  * UnsupSwitchPattern (javac and ECJ): one invokedynamic of typeSwitch, Objects.requireNonNull, new MatchException and
    its <init>, athrow, two checkcasts, a lookupswitch or tableswitch, getfield of Sq.side and Ci.r; Shape is a sealed
    interface and Sq and Ci final classes.
Prints ok/FAIL lines; exit 1 on any FAIL."""
import os
import re
import subprocess
import sys

fails = 0
checks = 0


def fail(m):
    global fails
    fails += 1
    print('FAIL ' + m)


def check(cond, what):
    global checks
    checks += 1
    if not cond:
        fail(what)


def javap(cp, binary):
    out = subprocess.run(['javap', '-c', '-p', '-s', '-cp', cp, binary], capture_output=True, text=True)
    if out.returncode != 0:
        fail('javap %s: %s' % (binary, out.stderr.strip()[:200]))
        return ''
    return out.stdout


def methods(text):
    """name -> body text (the Code block), from a javap -c -p -s listing."""
    out = {}
    cur = None
    for ln in text.split('\n'):
        m = re.match(r'^  [^ ].*?([\w$<>]+|<init>)\((.*)\);$', ln)
        if ln.startswith('  ') and not ln.startswith('    ') and ln.rstrip().endswith(';') and '(' in ln:
            head = ln.strip()
            name = re.sub(r'<.*>$', '', head[:head.index('(')].split()[-1])
            cur = name
            out.setdefault(cur, '')
            continue
        if ln.startswith('  static {}'):
            cur = '<clinit>'
            out.setdefault(cur, '')
            continue
        if cur is not None:
            out[cur] += ln + '\n'
    return out


def count(body, pat):
    return len(re.findall(pat, body))


def main():
    root = os.path.abspath(sys.argv[1])
    built = os.path.abspath(sys.argv[sys.argv.index('--built') + 1])
    k = os.path.join(built, 'kotlinc')

    # KtNamedArgs
    t = javap(os.path.join(k, 'kotlin/tricky/KtNamedArgs'), 'tricky.KtNamedArgsKt')
    ms = methods(t)
    check('$default' not in t, 'KtNamedArgs: a $default method exists')
    for name, seq in (('namedEvalOrder', [1, 2, 3]), ('namedEvalOrderSecond', [4, 5, 6])):
        b = ms.get(name, '')
        calls = re.findall(r'(\d+): invokestatic .*// Method (tick|weigh):', b)
        check([c[1] for c in calls] == ['tick', 'tick', 'tick', 'weigh'], 'KtNamedArgs.%s: calls %s' % (name, calls))
        consts = re.findall(r'(?:iconst_(\d)|bipush\s+(\d+))\n\s+\d+: invokestatic .*// Method tick:', b)
        check([int(a or b_) for a, b_ in consts] == seq, 'KtNamedArgs.%s: tick arguments %s' % (name, consts))
        check(count(b, r': istore') == 3 and count(b, r'\d+: iload') == 3, 'KtNamedArgs.%s: three temporaries stored and loaded' % name)
        stores = re.findall(r': istore_(\d)', b)
        loads = re.findall(r': iload_(\d)', b)
        check(stores == ['1', '2', '3'], 'KtNamedArgs.%s: stores %s' % (name, stores))
        check(loads == (['2', '3', '1'] if name == 'namedEvalOrder' else ['1', '3', '2']), 'KtNamedArgs.%s: loads %s (the callee\'s order)' % (name, loads))
    check(re.search(r'namedReorder.*\n(.*\n){2,3}\s+0: iload_1\n\s+1: iload_2\n\s+2: iload_0\n\s+3: invokestatic .*weigh', t), 'KtNamedArgs.namedReorder: iload_1 iload_2 iload_0 weigh')
    check(count(t, 'invokedynamic') == 0, 'KtNamedArgs: an invokedynamic')

    # KtLetApplyAlso
    cp = os.path.join(k, 'kotlin/tricky/KtLetApplyAlso')
    t = javap(cp, 'tricky.KtLetApplyAlsoKt')
    ms = methods(t)
    check(count(t, 'invokedynamic') == 0 and 'Function' not in t, 'KtLetApplyAlso: a lambda object (invokedynamic or Function)')
    kcalls = set(re.findall(r'// (?:Interface)?Method (kotlin/[\w/$]+\.[\w$]+):', t))
    check(kcalls <= {'kotlin/jvm/internal/Intrinsics.checkNotNullParameter'}, 'KtLetApplyAlso: calls of the standard library %s' % sorted(kcalls))
    for name in ('letInt', 'letLong', 'letArray', 'letNested', 'alsoAccumulate', 'applyFresh', 'runBlock', 'runReceiver', 'runLocalsTwice'):
        check(count(ms.get(name, ''), r': nop') >= 1, 'KtLetApplyAlso.%s: no nop of an inlined lambda' % name)
    check(count(ms.get('letNested', ''), r': nop') == 3 and count(ms.get('runLocalsTwice', ''), r': nop') == 2, 'KtLetApplyAlso: nested and twice-inlined bodies have 3 and 2 nops')
    b = ms.get('applyCell', '')
    check(count(b, r'new .*// class tricky/Cell') == 1 and count(b, r'invokespecial .*// Method tricky/Cell."<init>":\(I\)V') == 1
          and count(b, r'getfield .*Cell\.v:I') == 2 and count(b, r'putfield .*Cell\.v:I') == 1, 'KtLetApplyAlso.applyCell: new Cell, <init>(I)V, two getfield and one putfield of v')
    check(count(ms.get('applyFresh', ''), r'newarray\s+int') == 1, 'KtLetApplyAlso.applyFresh: newarray int')
    check(count(ms.get('alsoWrite', ''), r': iastore') == 1 and count(ms.get('alsoWrite', ''), r': arraylength') == 1, 'KtLetApplyAlso.alsoWrite: iastore then arraylength')
    tc = javap(cp, 'tricky.Cell')
    check('public static final tricky.Cell gen(int)' in tc and 'public int v;' in tc, 'KtLetApplyAlso: Cell has gen(int) and a public int v')

    # KtBangBang
    cp = os.path.join(k, 'kotlin/tricky/KtBangBang')
    t = javap(cp, 'tricky.KtBangBangKt')
    ms = methods(t)
    check('checkNotNullParameter' not in t, 'KtBangBang: a checkNotNullParameter on a nullable parameter')
    for name, n in (('bangLen', 1), ('bangSumLoop', 1), ('bangTwoParams', 2), ('bangStoreThenRead', 1), ('bangLongElem', 1), ('bangRowLen', 1), ('bangCellValue', 1), ('bangCellSet', 1)):
        b = ms.get(name, '')
        check(count(b, r': dup\n\s+\d+: invokestatic .*Intrinsics\.checkNotNull:\(Ljava/lang/Object;\)V') == n, 'KtBangBang.%s: %d dup; checkNotNull(Object)' % (name, n))
    check(count(ms.get('bangStoreThenRead', ''), r': iastore') == 1, 'KtBangBang.bangStoreThenRead: a store')
    check(count(ms.get('bangLongElem', ''), r': laload') == 1 and count(ms.get('bangRowLen', ''), r': aaload') == 1, 'KtBangBang: laload and aaload')
    check(count(ms.get('bangCellSet', ''), r'putfield .*Cell\.v:I') == 1 and count(ms.get('bangCellValue', ''), r'getfield .*Cell\.v:I') == 1, 'KtBangBang: putfield/getfield of Cell.v')
    tc = javap(cp, 'tricky.Cell')
    check('public static final tricky.Cell gen(int)' in tc and 'Companion' in tc, 'KtBangBang: Cell has the gen hook and a companion')

    # UnsupKotlinStringTemplate
    t = javap(os.path.join(k, 'kotlin/spec/UnsupKotlinStringTemplate'), 'spec.UnsupKotlinStringTemplateKt')
    ms = methods(t)
    for name in ('templateSimple', 'templateExpr', 'templateLong', 'templateChar'):
        b = ms.get(name, '')
        check(count(b, r'invokedynamic .*makeConcatWithConstants') == 1 and count(b, r'String\.length:\(\)I') == 1, 'UnsupKotlinStringTemplate.%s: one makeConcatWithConstants and length()' % name)
    b = ms.get('templateOnlyPart', '')
    check(count(b, 'invokedynamic') == 0 and count(b, r'String\.valueOf:\(I\)Ljava/lang/String;') == 1 and count(b, r'String\.length:\(\)I') == 1, 'UnsupKotlinStringTemplate.templateOnlyPart: valueOf(I) and length(), no invokedynamic')
    check(count(ms.get('templateChar', ''), r': i2c') == 1 and 'makeConcatWithConstants:(C)' in ms.get('templateChar', ''), 'UnsupKotlinStringTemplate.templateChar: i2c and a (C) template')
    check('makeConcatWithConstants:(J)' in ms.get('templateLong', ''), 'UnsupKotlinStringTemplate.templateLong: a (J) template')

    # UnsupKotlinLambda
    t = javap(os.path.join(k, 'kotlin/spec/UnsupKotlinLambda'), 'spec.UnsupKotlinLambdaKt')
    ms = methods(t)
    for name in ('useLambda', 'useCapture'):
        b = ms.get(name, '')
        check(count(b, r'invokedynamic .*InvokeDynamic #\d:invoke:') == 1 and count(b, r'invokestatic .*applyTwice:\(Lkotlin/jvm/functions/Function1;I\)I') == 1 and 'valueOf' not in b and 'intValue' not in b,
              'UnsupKotlinLambda.%s: one invokedynamic, the call of applyTwice, no boxing' % name)
    b = ms.get('applyTwice', '')
    check(count(b, r'Function1\.invoke:') == 2 and 'Integer.valueOf' in b and 'Number.intValue' in b, 'UnsupKotlinLambda.applyTwice: two Function1.invoke with boxing')
    check('private static final int useLambda$lambda$0(int)' in t and 'private static final int useCapture$lambda$0(int, int)' in t, 'UnsupKotlinLambda: the lambda bodies are private static methods')

    # UnsupCoroutine
    cp = os.path.join(k, 'kotlin/spec/UnsupCoroutine')
    t = javap(cp, 'spec.UnsupCoroutineKt')
    ms = methods(t)
    check(sorted(f for f in os.listdir(os.path.join(cp, 'spec')) if f.endswith('.class')) == ['UnsupCoroutineKt.class'], 'UnsupCoroutine: more than one class file (a continuation class)')
    check('descriptor: (ILkotlin/coroutines/Continuation;)Ljava/lang/Object;' in t and 'descriptor: (JILkotlin/coroutines/Continuation;)Ljava/lang/Object;' in t, 'UnsupCoroutine: the descriptors with a Continuation and an Object result')
    check('Boxing.boxInt:(I)Ljava/lang/Integer;' in ms.get('plainSuspend', '') and 'Boxing.boxLong:(J)Ljava/lang/Long;' in ms.get('suspendLong', ''), 'UnsupCoroutine: Boxing.boxInt and boxLong')
    check(all(w not in t for w in ('invokedynamic', 'instanceof', 'checkcast', 'tableswitch', 'getfield', 'putfield')), 'UnsupCoroutine: a state machine instruction')

    # UnsupSwitchPattern under javac and ECJ
    for c in ('javac', 'ecj'):
        cp = os.path.join(built, c, 'java/spec/UnsupSwitchPattern')
        t = javap(cp, 'spec.UnsupSwitchPattern')
        b = methods(t).get('area', '')
        check(count(b, r'invokedynamic .*typeSwitch:\(Ljava/lang/Object;I\)I') == 1, '%s UnsupSwitchPattern.area: one typeSwitch' % c)
        check(count(b, r'Objects\.requireNonNull:\(Ljava/lang/Object;\)Ljava/lang/Object;') == 1, '%s UnsupSwitchPattern.area: requireNonNull' % c)
        check(count(b, r'new .*// class java/lang/MatchException') == 1 and count(b, r'MatchException\."<init>":\(Ljava/lang/String;Ljava/lang/Throwable;\)V') == 1 and count(b, r': athrow') == 1,
              '%s UnsupSwitchPattern.area: new MatchException, its <init> and athrow' % c)
        check(count(b, r': checkcast') == 2 and (count(b, r': lookupswitch') + count(b, r': tableswitch')) == 1, '%s UnsupSwitchPattern.area: two checkcasts and one switch' % c)
        check(count(b, r'getfield .*UnsupSwitchPattern\$Sq\.side:I') == 2 and count(b, r'getfield .*UnsupSwitchPattern\$Ci\.r:I') == 2, '%s UnsupSwitchPattern.area: getfield of side and r' % c)
        check(count(b, r'Exception table') == 0, '%s UnsupSwitchPattern.area: a handler' % c)
        ts = javap(cp, 'spec.UnsupSwitchPattern$Shape')
        check(re.search(r'^.*\binterface spec\.UnsupSwitchPattern\$Shape\b', ts, re.M) is not None and 'abstract class' not in ts, '%s UnsupSwitchPattern: Shape is an interface' % c)
        for v in ('Sq', 'Ci'):
            tv = javap(cp, 'spec.UnsupSwitchPattern$%s' % v)
            check(re.search(r'^(static )?final class spec\.UnsupSwitchPattern\$%s implements spec\.UnsupSwitchPattern\$Shape' % v, tv, re.M) is not None, '%s UnsupSwitchPattern: %s is a final class implementing Shape' % (c, v))
    if fails == 0:
        print('ok   the class files of the 8 builds hold the facts the headers rest on: %d checks' % checks)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
