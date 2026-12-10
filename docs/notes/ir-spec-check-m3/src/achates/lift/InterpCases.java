package achates.lift;

import static achates.lift.HarnessCases.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * SCRATCH, M3-T1a: direct tests of Interp (the oracle for the narrowing is Java's own casts, written in this file, not in Interp), the
 * cases the validator must have excluded, the limits, and the examples of the spec text (M1, M2 and, when they exist, M3) against the JVM.
 * {@code InterpCases [path of ir-spec.md]}.
 */
final class InterpCases {
    static int[] ints() {
        List<Integer> v = new ArrayList<>(List.of(0, 1, -1, 2, -2, 127, 128, 129, -128, -129, 255, 256, 32767, 32768, 32769, -32768, -32769, 65535, 65536, 65537, 0x7fffffff,
            0x80000000, 0x80000001, 0x7ffffffe, 0xff00, 0x1ff, 0xfffe, 0x12345678, 0xdeadbeef));
        Random r = new Random(7);
        for (int i = 0; i < 3000; i++) {
            v.add(r.nextInt());
        }
        return v.stream().mapToInt(Integer::intValue).toArray();
    }

    static void throwsCls(Interp in, String id, String cls, Object... args) {
        try {
            Object r = in.invoke(id, args);
            expect(false, id + ": expected " + cls + ", returned " + r);
        } catch (Interp.Throws t) {
            expect(t.cls.equals(cls), id + ": expected " + cls + ", threw " + t.cls);
        }
    }

    static void asserts(Interp in, String id, Object... args) {
        try {
            Object r = in.invoke(id, args);
            expect(false, id + ": expected an AssertionError, returned " + r);
        } catch (AssertionError e) {
            // the case that the validator must have excluded
        } catch (RuntimeException e) {
            expect(false, id + ": expected an AssertionError, got " + e);
        }
    }

    static Object run(Interp in, String id, Object... args) {
        return in.invoke(id, args);
    }

    static Interp.Arr mkArr(String type, Object... elems) {
        Interp.Arr a = Interp.Arr.alloc(type, elems.length);
        for (int i = 0; i < elems.length; i++) {
            a.set(i, elems[i]);
        }
        return a;
    }

    // ------------------------------------------------------------------ section 1: reads and writes of the elements

    static void elementTable() {
        List<String> ms = new ArrayList<>();
        for (String t : new String[] {"B", "S", "C", "Z", "I"}) {
            ms.add(m("IC", "rw" + t, "([" + t + "II)I", "a:[" + t + ",i:I,v:I", "t:I", wr("a", ld("i"), ld("v")), rd("t", "a", ld("i")), ret(ld("t"))));
        }
        ms.add(m("IC", "rwJ", "([JIJ)J", "a:[J,i:I,v:J", "t:J", wr("a", ld("i"), ld("v")), rd("t", "a", ld("i")), ret(ld("t"))));
        Interp in = new Interp(doc(ms.toArray(new String[0])));
        for (int v : ints()) {
            for (String t : new String[] {"B", "S", "C", "Z", "I"}) {
                Interp.Arr a = Interp.Arr.alloc("[" + t, 3);
                int expected = switch (t) {
                    case "B" -> (byte) v;
                    case "S" -> (short) v;
                    case "C" -> (char) v;
                    case "Z" -> v & 1;
                    default -> v;
                };
                Object got = run(in, "IC#rw" + t + "([" + t + "II)I", a, 1, v);
                expect(got.equals(expected), "rw" + t + "(" + v + ") read " + got + ", expected " + expected);
                Object typed = a.get(1);
                Object texp = switch (t) {
                    case "B" -> (Object) (byte) v;
                    case "S" -> (Object) (short) v;
                    case "C" -> (Object) (char) v;
                    case "Z" -> (Object) ((v & 1) == 1);
                    default -> (Object) v;
                };
                expect(typed.equals(texp), "rw" + t + "(" + v + ") stored " + typed + ", expected " + texp);
                Object zero = (t.equals("Z") ? (Object) false : t.equals("B") ? (Object) (byte) 0 : t.equals("S") ? (Object) (short) 0 : t.equals("C") ? (Object) (char) 0 : (Object) 0);
                expect(a.get(0).equals(zero) && a.get(2).equals(zero), "rw" + t + "(" + v + ") changed a neighbour: " + a);
            }
            long lv = ((long) v << 32) | (v * 2654435761L & 0xffffffffL);
            Interp.Arr a = Interp.Arr.alloc("[J", 3);
            expect(run(in, "IC#rwJ([JIJ)J", a, 2, lv).equals(lv), "rwJ " + lv);
        }
        System.out.println("element table: ok");
    }

    // ------------------------------------------------------------------ 3.2.1: the conversions

    static void conversions() {
        List<String> ms = new ArrayList<>();
        for (String op : new String[] {"i2b", "i2s", "i2c"}) {
            ms.add(m("IC", op, "(I)I", "x:I", "", ret(conv(op, ld("x")))));
        }
        ms.add(m("IC", "toByte", "(I)B", "x:I", "", ret(conv("toByte", ld("x")))));
        ms.add(m("IC", "toShort", "(I)S", "x:I", "", ret(conv("toShort", ld("x")))));
        ms.add(m("IC", "toChar", "(I)C", "x:I", "", ret(conv("toChar", ld("x")))));
        ms.add(m("IC", "toBool", "(I)Z", "x:I", "", ret(conv("toBool", ld("x")))));
        ms.add(m("IC", "ofByte", "(B)I", "b:B", "t:I", asg("t", conv("ofByte", ld("b"))), ret(ld("t"))));
        ms.add(m("IC", "ofShort", "(S)I", "b:S", "t:I", asg("t", conv("ofShort", ld("b"))), ret(ld("t"))));
        ms.add(m("IC", "ofChar", "(C)I", "b:C", "t:I", asg("t", conv("ofChar", ld("b"))), ret(ld("t"))));
        ms.add(m("IC", "ofBool", "(Z)I", "b:Z", "t:I", asg("t", conv("ofBool", ld("b"))), ret(ld("t"))));
        Interp in = new Interp(doc(ms.toArray(new String[0])));
        for (int v : ints()) {
            expect(run(in, "IC#i2b(I)I", v).equals((int) (byte) v), "i2b " + v);
            expect(run(in, "IC#i2s(I)I", v).equals((int) (short) v), "i2s " + v);
            expect(run(in, "IC#i2c(I)I", v).equals((int) (char) v), "i2c " + v);
            expect(run(in, "IC#toByte(I)B", v).equals((byte) v), "toByte " + v);
            expect(run(in, "IC#toShort(I)S", v).equals((short) v), "toShort " + v);
            expect(run(in, "IC#toChar(I)C", v).equals((char) v), "toChar " + v);
            expect(run(in, "IC#toBool(I)Z", v).equals((v & 1) == 1), "toBool " + v);
        }
        for (int b = -128; b < 128; b++) {
            expect(run(in, "IC#ofByte(B)I", (byte) b).equals(b), "ofByte " + b);
        }
        for (int s = -32768; s < 32768; s++) {
            expect(run(in, "IC#ofShort(S)I", (short) s).equals(s), "ofShort " + s);
        }
        for (int c = 0; c < 65536; c++) {
            expect(run(in, "IC#ofChar(C)I", (char) c).equals(c), "ofChar " + c);
        }
        expect(run(in, "IC#ofBool(Z)I", true).equals(1) && run(in, "IC#ofBool(Z)I", false).equals(0), "ofBool");
        asserts(in, "IC#ofByte(B)I", 5); // an Integer is not a B argument
        System.out.println("conversions: ok");
    }

    // ------------------------------------------------------------------ section 4: the heap, aliasing, the checks

    static void heap() {
        Map<String, Object> d = docC();
        Interp in = new Interp(d);
        // two parameters that are one object: a write through one is seen through the other
        Interp.Arr one = mkArr("[I", 5);
        run(in, "HC#inc2([I[I)V", one, one);
        expect(one.get(0).equals(7), "inc2 on one object: " + one);
        Interp.Arr x = mkArr("[I", 5), y = mkArr("[I", 5);
        run(in, "HC#inc2([I[I)V", x, y);
        expect(x.get(0).equals(6) && y.get(0).equals(6), "inc2 on two objects: " + x + y);
        // a row stored into a matrix is the same object afterwards
        Interp.Arr mat = Interp.Arr.alloc("[[I", 2);
        Interp.Arr r = mkArr("[I", 1, 2);
        Object res = run(in, "HC#aliasrow([[I[I)V", mat, r);
        expect(res == Interp.VOID, "void result is Interp.VOID: " + res);
        expect(mat.get(0) == r && r.get(0).equals(42), "aliasrow: " + mat + r);
        // a parameter that is a row of another: v[0] = 2 overwrites m[0][0] = 1
        Interp.Arr row = mkArr("[I", 9, 9);
        Interp.Arr m2 = Interp.Arr.alloc("[[I", 1);
        m2.set(0, row);
        run(in, "HC#rowvec([[I[I)V", m2, row);
        expect(row.get(0).equals(2), "rowvec with v a row of m: " + row);
        Interp.Arr row2 = mkArr("[I", 9, 9);
        run(in, "HC#rowvec([[I[I)V", m2, row2);
        expect(row.get(0).equals(1) && row2.get(0).equals(2), "rowvec with v apart: " + row + row2);
        // swapref assigns array parameters: a == b gives 7
        Interp.Arr s1 = mkArr("[I", 3, 4);
        expect(run(in, "HC#swapref([I[I)I", s1, s1).equals(7), "swapref on one object");
        Interp.Arr s2 = mkArr("[I", 3, 4), s3 = mkArr("[I", 5);
        expect(run(in, "HC#swapref([I[I)I", s2, s3).equals(3) && s2.get(0).equals(3) && s3.get(0).equals(7), "swapref on two objects: " + s2 + s3);
        // an array that is returned is an identity of the heap (the caller may compare it); null is null
        Interp.Arr p = mkArr("[I", 1), q = mkArr("[I", 2);
        expect(run(in, "HC#pick([I[II)[I", p, q, 1) == p && run(in, "HC#pick([I[II)[I", p, q, 0) == q, "pick");
        expect(run(in, "HC#pick([I[II)[I", null, q, 1) == null, "pick returns null");
        expect(run(in, "HC#rowof([[II)[I", mat, 1) == null, "a null row");
        // new objects: zero-filled, every inner array made and distinct (3.2)
        Interp.Arr z = (Interp.Arr) run(in, "HC#mk2(II)[[I", 3, 2);
        expect(z.length == 3 && z.get(0) != z.get(1) && z.get(1) != z.get(2) && ((Interp.Arr) z.get(2)).length == 2 && ((Interp.Arr) z.get(2)).get(1).equals(0), "mk2: " + z);
        expect(run(in, "HC#distinct(II)I", 3, 4).equals(0), "inner arrays are distinct objects");
        Interp.Arr e0 = (Interp.Arr) run(in, "HC#mk2(II)[[I", 0, 5);
        expect(e0.length == 0, "mk2(0, 5)");
        Interp.Arr e1 = (Interp.Arr) run(in, "HC#mk2(II)[[I", 2, 0);
        expect(e1.length == 2 && ((Interp.Arr) e1.get(0)).length == 0 && e1.get(0) != e1.get(1), "mk2(2, 0): " + e1);
        Interp.Arr t3 = (Interp.Arr) run(in, "HC#mk3(III)[[[I", 2, 0, 7);
        expect(t3.length == 2 && ((Interp.Arr) t3.get(1)).length == 0, "mk3(2, 0, 7): rows below a length of 0 are not made: " + t3);
        Interp.Arr t4 = (Interp.Arr) run(in, "HC#mk3(III)[[[I", 2, 2, 3);
        expect(((Interp.Arr) ((Interp.Arr) t4.get(1)).get(1)).length == 3, "mk3(2, 2, 3)");
        Interp.Arr zb = (Interp.Arr) run(in, "HC#mkz(I)[Z", 3);
        expect(zb.get(0).equals(false) && zb.get(2).equals(false), "[Z is false");
        // null in, null tests, null local
        expect(run(in, "HC#isnull([I)I", (Object) null).equals(1) && run(in, "HC#isnull([I)I", mkArr("[I")).equals(0), "isnull");
        expect(run(in, "HC#nnull([I)I", (Object) null).equals(0) && run(in, "HC#nnull([I)I", mkArr("[I")).equals(1), "notnull");
        expect(run(in, "HC#nl(I)I", 2).equals(-1) && run(in, "HC#nl(I)I", 5).equals(5), "null local");
        // throws
        throwsCls(in, "HC#two([I[I)I", "java.lang.NullPointerException", null, mkArr("[I"));
        throwsCls(in, "HC#cp([I[I)V", "java.lang.NullPointerException", null, mkArr("[I", 1));
        throwsCls(in, "HC#cp([I[I)V", "java.lang.ArrayIndexOutOfBoundsException", mkArr("[I", 1), mkArr("[I"));
        throwsCls(in, "HC#cp([I[I)V", "java.lang.ArrayIndexOutOfBoundsException", null, mkArr("[I")); // b[0] is read first
        throwsCls(in, "HC#rowget([[III)I", "java.lang.NullPointerException", mat, 1, 0); // a null row
        throwsCls(in, "HC#rowget([[III)I", "java.lang.ArrayIndexOutOfBoundsException", mat, -1, 0);
        throwsCls(in, "HC#rowget([[III)I", "java.lang.ArrayIndexOutOfBoundsException", mat, 2, 0);
        throwsCls(in, "HC#mk(I)[I", "java.lang.NegativeArraySizeException", -1);
        throwsCls(in, "HC#mk2(II)[[I", "java.lang.NegativeArraySizeException", 0, -1); // n == 0 does not excuse m
        throwsCls(in, "HC#mk2(II)[[I", "java.lang.NegativeArraySizeException", -1, 3);
        throwsCls(in, "HC#mk2(II)[[I", "java.lang.NegativeArraySizeException", 3, -1);
        throwsCls(in, "HC#mk3(III)[[[I", "java.lang.NegativeArraySizeException", 0, 0, -5);
        Interp in2 = new Interp(doc(m("IC", "dv", "(II)I", "a:I,b:I", "", dv(ld("b")), ret(bin("idiv", ld("a"), ld("b")))),
            m("IC", "dvj", "(JJ)J", "a:J,b:J", "", dv(ld("b")), ret(bin("ldiv", ld("a"), ld("b"))))));
        throwsCls(in2, "IC#dv(II)I", "java.lang.ArithmeticException", 1, 0);
        throwsCls(in2, "IC#dvj(JJ)J", "java.lang.ArithmeticException", 1L, 0L);
        expect(run(in2, "IC#dvj(JJ)J", 8L, 4294967296L).equals(0L), "a long 2^32 is not 0");
        expect(run(in2, "IC#dv(II)I", Integer.MIN_VALUE, -1).equals(Integer.MIN_VALUE), "MIN / -1");
        System.out.println("heap: ok");
    }

    // ------------------------------------------------------------------ cases that the validator must have excluded

    static void undefined() {
        List<String> ms = new ArrayList<>();
        ms.add(m("IC", "readUnguarded", "([II)I", "a:[I,i:I", "t:I", asg("t", elemLd("a", ld("i"))), ret(ld("t"))));
        ms.add(m("IC", "readNoIndexCheck", "([II)I", "a:[I,i:I", "t:I", nn("a"), asg("t", elemLd("a", ld("i"))), ret(ld("t"))));
        ms.add(m("IC", "storeUnguarded", "([II)V", "a:[I,i:I", "", store("a", ld("i"), ci(1)), retv()));
        ms.add(m("IC", "alenUnguarded", "([I)I", "a:[I", "", ret(alen("a"))));
        ms.add(m("IC", "indexNoNonnull", "([II)V", "a:[I,i:I", "", ck("a", ld("i")), retv()));
        ms.add(m("IC", "newUnguarded", "(I)I", "n:I", "a:[I", asg("a", newarr("[I", ld("n"))), ret(ci(0))));
        ms.add(m("IC", "multiUnguarded", "(II)I", "n:I,m:I", "a:[[I", ns(ld("n")), asg("a", multi("[[I", ld("n"), ld("m"))), ret(ci(0))));
        ms.add(m("IC", "multiBadCount", "(I)I", "n:I", "a:[[I", ns(ld("n")), asg("a", multi("[[I", ld("n"))), ret(ci(0))));
        ms.add(m("IC", "newTwoDims", "(I)I", "n:I", "a:[[I", ns(ld("n")), asg("a", newarr("[[I", ld("n"))), ret(ci(0))));
        ms.add(m("IC", "heapInExpr", "([II)I", "a:[I,i:I", "", nn("a"), ck("a", ld("i")), ret(bin("iadd", elemLd("a", ld("i")), ci(1)))));
        ms.add(m("IC", "heapInReturn", "([II)I", "a:[I,i:I", "", nn("a"), ck("a", ld("i")), ret(elemLd("a", ld("i")))));
        ms.add(m("IC", "assignBoundary", "(Z)I", "z:Z", "", asg("z", conv("toBool", ci(1))), ret(ci(0))));
        ms.add(m("IC", "retValueInVoid", "()V", "", "", ret(ci(0))));
        ms.add(m("IC", "retNoValue", "()I", "", "", retv()));
        ms.add(m("IC", "retIntInBool", "()Z", "", "", ret(ci(1))));
        ms.add(m("IC", "storeLong", "([I)V", "a:[I", "", wr("a", ci(0), cj(1)), retv()));
        ms.add(m("IC", "storeWrongRow", "([[I[J)V", "m:[[I,r:[J", "", wr("m", ci(0), ld("r")), retv()));
        ms.add(m("IC", "constBad", "()I", "", "a:[I", asg("a", "{\"k\":\"const\",\"type\":\"[I\",\"value\":\"7\"}"), ret(ci(0))));
        ms.add(m("IC", "idivUnguarded", "(II)I", "a:I,b:I", "", ret(bin("idiv", ld("a"), ld("b")))));
        ms.add(m("IC", "unassigned", "()I", "", "t:I", ret(ld("t"))));
        ms.add(m("IC", "assignWrongType", "(I)I", "n:I", "a:[I", asg("a", ld("n")), ret(ci(0))));
        ms.add(m("IC", "nonnullOfInt", "(I)I", "n:I", "", nn("n"), ret(ci(0))));
        ms.add(m("IC", "nullcmpOfInt", "(I)I", "n:I", "", iff(nullc("isnull", ld("n")), arr(ret(ci(0))), arr(ret(ci(1))))));
        Interp in = new Interp(doc(ms.toArray(new String[0])));
        Interp.Arr a2 = mkArr("[I", 1, 2);
        asserts(in, "IC#readUnguarded([II)I", null, 0);
        asserts(in, "IC#readUnguarded([II)I", a2, 2);
        asserts(in, "IC#readUnguarded([II)I", a2, -1);
        asserts(in, "IC#readNoIndexCheck([II)I", a2, 5);
        expect(run(in, "IC#readNoIndexCheck([II)I", a2, 1).equals(2), "guarded read");
        asserts(in, "IC#storeUnguarded([II)V", null, 0);
        asserts(in, "IC#storeUnguarded([II)V", a2, 2);
        asserts(in, "IC#alenUnguarded([I)I", (Object) null);
        asserts(in, "IC#indexNoNonnull([II)V", null, 0);
        asserts(in, "IC#newUnguarded(I)I", -1);
        asserts(in, "IC#multiUnguarded(II)I", 0, -1);
        throwsCls(in, "IC#multiUnguarded(II)I", "java.lang.NegativeArraySizeException", -1, 0); // n is checked
        asserts(in, "IC#multiBadCount(I)I", 1);
        asserts(in, "IC#newTwoDims(I)I", 1);
        asserts(in, "IC#heapInExpr([II)I", a2, 0);
        asserts(in, "IC#heapInReturn([II)I", a2, 0);
        asserts(in, "IC#assignBoundary(Z)I", true);
        asserts(in, "IC#retValueInVoid()V");
        asserts(in, "IC#retNoValue()I");
        asserts(in, "IC#retIntInBool()Z");
        asserts(in, "IC#storeLong([I)V", a2);
        asserts(in, "IC#storeWrongRow([[I[J)V", Interp.Arr.alloc("[[I", 1), mkArr("[J", 1L));
        asserts(in, "IC#constBad()I");
        asserts(in, "IC#idivUnguarded(II)I", 1, 0);
        asserts(in, "IC#unassigned()I");
        asserts(in, "IC#assignWrongType(I)I", 1);
        asserts(in, "IC#nonnullOfInt(I)I", 1);
        asserts(in, "IC#nullcmpOfInt(I)I", 1);
        asserts(in, "IC#nothere()I");
        asserts(in, "IC#readUnguarded([II)I", a2); // wrong argument count
        asserts(in, "IC#readUnguarded([II)I", 1, 1); // an Integer is not an array
        asserts(in, "IC#readUnguarded([II)I", Interp.Arr.alloc("[J", 1), 0); // an array of the wrong type
        System.out.println("undefined cases: ok");
    }

    // ------------------------------------------------------------------ limits

    static void limits() {
        Interp in = new Interp(doc(
            m("IC", "spin", "()I", "", "", loop(0), ret(ci(0))),
            m("IC", "one", "()I", "", "", ret(ci(1))),
            m("IC", "rec", "(I)I", "n:I", "t:I", asg("t", call("IC#rec(I)I", ld("n"))), ret(ld("t"))),
            m("IC", "big", "(I)I", "n:I", "a:[I", ns(ld("n")), asg("a", newarr("[I", ld("n"))), nn("a"), ret(alen("a"))),
            m("IC", "bigloop", "()I", "", "a:[I", loop(0, asg("a", newarr("[I", ci(100000))), ns(ci(100000))), ret(ci(0)))));
        in.maxSteps = 1000;
        try {
            run(in, "IC#spin()I");
            expect(false, "spin returned");
        } catch (Interp.Diverges d) {
            // ok
        }
        expect(run(in, "IC#one()I").equals(1), "the step count is per top-level run");
        try {
            run(in, "IC#rec(I)I", 1);
            expect(false, "rec returned");
        } catch (Interp.Diverges d) {
            // ok
        }
        expect(in.depth == 0, "depth restored after a divergence");
        try {
            run(in, "IC#big(I)I", Integer.MAX_VALUE);
            expect(false, "big(MAX) returned");
        } catch (Interp.Diverges d) {
            // ok
        }
        expect(run(in, "IC#big(I)I", 1000).equals(1000), "big(1000)");
        in.maxSteps = 4_000_000;
        try {
            run(in, "IC#bigloop()I");
            expect(false, "bigloop returned");
        } catch (Interp.Diverges d) {
            // ok: the allocations of one run add up
        }
        System.out.println("limits: ok");
    }

    // ------------------------------------------------------------------ the examples of the spec text, against the JVM

    static final Pattern SRC = Pattern.compile("<!-- source(?:-m3)?: ([\\w-]+) -->\\s*```java\\n(.*?)```", Pattern.DOTALL);
    static final Pattern EX = Pattern.compile("<!-- example(?:-m3)?: valid/([\\w-]+) -->\\s*```json\\n(.*?)```", Pattern.DOTALL);

    static void specExamples(Path spec, int limit) throws Exception {
        String text = Files.readString(spec);
        Map<String, String> sources = new java.util.LinkedHashMap<>();
        Matcher ms = SRC.matcher(text);
        while (ms.find()) {
            sources.put(ms.group(1), ms.group(2));
        }
        Matcher me = EX.matcher(text);
        int docs = 0, methods = 0, compared = 0;
        while (me.find()) {
            String name = me.group(1);
            String src = sources.get(name);
            Map<String, Object> d = Json.m(Json.parse(me.group(2)));
            List<String> ids = liftedIds(d);
            if (src == null || ids.isEmpty()) {
                System.out.println(String.format("spec     %-18s (no Java source or no lifted method: skipped)", name));
                continue;
            }
            Matcher pk = Pattern.compile("package\\s+([\\w.]+)\\s*;").matcher(src);
            Matcher cn = Pattern.compile("(?:public\\s+)?(?:final\\s+)?class\\s+(\\w+)").matcher(src);
            if (!cn.find()) {
                System.out.println(String.format("spec     %-18s (no class in the source: skipped)", name));
                continue;
            }
            String cls = (pk.find() ? pk.group(1) + "." : "") + cn.group(1);
            Path dir = Harness.compile(cls, src);
            docs++;
            int mismatches = 0, runs = 0, skipped = 0;
            for (String id : new TreeSet<>(ids)) {
                methods++;
                Harness.Result r = Harness.compare(dir, List.of(cls), d, Set.of(id), 1, limit);
                runs += r.runs;
                skipped += r.skipped;
                mismatches += r.mismatches;
                if (r.runs - r.skipped > 0) {
                    compared++;
                }
                expect(r.mismatches == 0, id + ": " + r.problems);
            }
            System.out.println(String.format("spec     %-18s methods %2d runs %5d skipped %4d mismatches %d", name, ids.size(), runs, skipped, mismatches));
        }
        System.out.println("spec examples: " + docs + " documents, " + methods + " lifted methods, " + compared + " with compared runs");
        expect(docs > 0, "no example of the spec was found in " + spec);
    }

    public static void main(String[] args) throws Exception {
        Path spec = Path.of(args.length > 0 ? args[0] : "docs/ir-spec.md");
        elementTable();
        conversions();
        heap();
        undefined();
        limits();
        Harness.maxSteps = 1_000_000; // a run that diverges costs this many steps
        specExamples(spec, 300);
        System.out.println(failures == 0 ? "InterpCases: ok" : "InterpCases: " + failures + " failures");
        System.exit(failures == 0 ? 0 : 1);
    }
}
