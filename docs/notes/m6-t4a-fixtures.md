# M6-T4a written-fixture inventory

Generated for the text-round-1 repair on 2026-10-14 from the tracked tree at `8789381b` plus this repair (no fixture changed). This is rule 3 (c)'s conservative rereading list, not a verdict prediction. Owners rederive each selected file's headers from ir-spec 2.6.1, 3.2.4, 3.3, 6.1, 7.3 and ownership 3.1. All header selectors of each selected file are retained, including adjacent parts; a class record or closure can affect a method with no test of its own. Files without `method:` selectors are named as whole files or probes, never silently counted as one method.

The search reads **21399 tracked repository files**, with **no filter on file type**, suffix, ignore rules or binary-file detection. Of them, **18705 fixture/conformance files** are the inventory population (`tests/fixtures/` and `conformance/`). Every matching file in that population outside the product-golden directory is listed below, including review pins, scripts, prose, Lean and JSON. The independent reading of **1884 tracked IR goldens** identifies CHA, tests/casts and Kotlin library throws, mapping their compiler-relative stems back to written paths. Finally the list includes every non-expected file of the approved reviewer set. It contains **1637 paths and 3109 explicit `method:` selector occurrences**. This is a path/header inventory, not a count of all compiled methods or fixture parts: implicit entries and assembler-generated probes are identified by file. A broad hit (including a comment, a Lean `sealed def`, a plant or an unrelated cast) stays visible for its owner to classify.

The suffix-filter gap of text-round-1 N8 is closed by this full tracked-file search. In particular the added `review/M4/expected/KRejects.kotlinc.txt` and `KAccepts.kotlinc.txt` rows retain F1's two pins: `review.KRPair#equals(Ljava/lang/Object;)Z` and `review.KAPt#equals(Ljava/lang/Object;)Z`, both pairing `UNSUPPORTED_TYPE:Ljava/lang/Object;` with `UNSUPPORTED_INSN:instanceof`. They stay unchanged by ir-spec 7.3, as do the four MyInteger goldens named there. The other newly visible files provide context, controls or plants, rather than further verdict moves; all are retained in the table.

## Search expressions

```
hierarchy/nest = \bsealed\b|\bpermits\b|PermittedSubclasses|PERMITTEDSUBCLASSES|visitPermittedSubclass|NestHost|NestMembers|visitNest|ACC_ABSTRACT
test/cast = \binstanceof\b|\bcheckcast\b|\bINSTANCEOF\b|\bCHECKCAST\b|\b(?:is|as)\s+[A-Z_]|\bas\?\s+|\(\s*[A-Z][A-Za-z0-9_.$]*(?:\[\])*\s*\)
dispatch = \b(?:UNRESOLVED_DISPATCH|invokeinterface|INVOKEINTERFACE|INVOKEVIRTUAL)\b|dispatch.{0,8}cha|rule:dispatch
library/default arm = NoWhenBranchMatchedException|KotlinNothingValueException|UninitializedPropertyAccessException|KotlinNullPointerException|ReadAfterEOFException|typeSwitch|\bwhen\s*\(
exception-record regression = ExnShapes|ThrowAppExn
```

The exact generator is [m6-t4a-inventory.py](m6-t4a-inventory.py). Run from the repository root: `python3 docs/notes/m6-t4a-inventory.py`. It prints this Markdown to stdout and writes no fixture. Add `--hits` to print every matched line and emitted-form source path; the last column retains every source line number, permitting inspection without reading implementation. The `--hits` output includes matches throughout the repository, including product/module tests and docs; the table selects the fixture/conformance population by path, never by file type. Product goldens are searched too and read independently as structured output, never edited. Newly written files on other branches are inventoried by their owner from the final text when those branches enter the activation.

## Paths and header selectors

| Written file | Header selectors to reread | Search category and source lines |
|---|---|---|
| `conformance/cases/aastore.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/baload.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/bastore.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/caload.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/castore.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/i2l.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/iaload.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/iastore.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/imul.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/ineg.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/isub.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/jdk_arrays_copyof_b.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/jdk_arrays_copyof_c.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/jdk_arrays_copyof_i.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/jdk_arrays_copyof_j.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/jdk_arrays_copyof_s.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/jdk_arrays_copyof_z.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/jdk_math_abs_i.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/jdk_math_abs_j.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/laload.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/lastore.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/lmul.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/lneg.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/lsub.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/ofBool.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/putfield.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/putfieldB.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/putfieldC.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/putfieldS.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/putfieldZ.case` | whole-file/probe (no `method:` selector) | test/cast: 1,3 |
| `conformance/cases/saload.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/sastore.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `conformance/cases/toBool.case` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `conformance/cases/zaload.case` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `conformance/cases/zastore.case` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/CATALOG.md` | `fill([II)V`; `keep([I)V`; `read(I)I`; `sum(I)I`; `outer([I)V`; `add-*(II)I`; `add-*(JJ)J`; `f(II)I`; `f$default(IIILjava/lang/Object;)I`; `isEven(I)Z`; `isOdd(I)Z`; `<init>(I)V` | dispatch: 218,219,220,368,515,518,519,520,895,953,957,1012,1056,1354,1361,1475,1489,1507,1508; exception-record regression: 237,1032,1034,1408,1409; hierarchy/nest: 177,278,350,351,719,720,897,1070,1608; library/default arm: 342,1342,1422; test/cast: 20,22,26,30,69,95,133,155,177,220,222,232,240,247,304,315,318,320,321,350,351,593,650,673,674,688,689,782,786,789,792,793,794,811,818,822,824,831,832,835,868,892,893,895,896,897,929,942,945,946,947,948,949,956,957,958,968,971,972,974,976,977,985,1097,1107,1164,1175,1179,1189,1207,1219,1240,1241,1254,1268,1270,1284,1327,1331,1337,1339,1342,1343,1358,1359,1360,1367,1373,1382,1392,1394,1396,1417,1422,1433,1434,1439,1457,1459,1465,1467,1476,1486,1489,1490,1491,1492,1493,1494,1504,1514,1515,1557,1558,1575,1581,1591,1607,1609,1610,1621,1635,1639,1644,1655,1656,1661,1704,1705,1707,1713 |
| `tests/fixtures/java/ownership/OwnCalleeAfterNpe.java` | `f`; `afterNpe`; `dead`; `afterNpeGood` | test/cast: 12,15 |
| `tests/fixtures/java/ownership/OwnCalleeRejected.java` | `f`; `g`; `h` | test/cast: 12,15 |
| `tests/fixtures/java/ownership/OwnClinitCallsUnmodeled.java` | `read(I)I`; `CallsOwn#read(I)I` | test/cast: 10,11 |
| `tests/fixtures/java/ownership/OwnClinitLoopModeled.java` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/java/ownership/OwnClinitReadsOtherClass.java` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/java/ownership/OwnClinitTable.java` | `fib(I)I`; `last()I`; `wide(I)J` | test/cast: 9,11 |
| `tests/fixtures/java/ownership/OwnClinitWritesCounter.java` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/java/ownership/OwnClinitWritesOtherStatic.java` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/java/ownership/OwnConstantArrayWritten.java` | `write(II)V`; `viaLocal(II)V`; `writeCell(III)V`; `replaceRow(I)V` | test/cast: 11,12,13,14 |
| `tests/fixtures/java/ownership/OwnCtorFreshField.java` | `<init>(I)V`; `<init>(II)V`; `<init>(IZ)V`; `<init>(Lownership/Box;)V` | test/cast: 9,11,13,20 |
| `tests/fixtures/java/ownership/OwnDispatchAbstract.java` | `run` | dispatch: 7,9,16 |
| `tests/fixtures/java/ownership/OwnDispatchCha.java` | `run`; `viaParam`; `Base#get()I` | dispatch: 9,18; emitted form: 1 |
| `tests/fixtures/java/ownership/OwnDispatchFinalClass.java` | `run`; `Counter#bump(I)I` | dispatch: 8; test/cast: 10 |
| `tests/fixtures/java/ownership/OwnDispatchFinalMethod.java` | `run`; `viaNew`; `Gauge#<init>(I)V`; `Gauge#read()I`; `Gauge#raise(I)V` | dispatch: 8; test/cast: 11,13 |
| `tests/fixtures/java/ownership/OwnDispatchInterfaceOne.java` | `run`; `Sq#<init>(I)V`; `Sq#area()I` | dispatch: 8,16; emitted form: 1; test/cast: 10 |
| `tests/fixtures/java/ownership/OwnDispatchInterfaceTwo.java` | `run` | dispatch: 7,9,15 |
| `tests/fixtures/java/ownership/OwnDispatchLeaf.java` | `tick`; `twice`; `run`; `Ctr#next()I`; `Ctr#bumpTwice()I` | dispatch: 8,18; emitted form: 1 |
| `tests/fixtures/java/ownership/OwnDispatchOverride.java` | `run` | dispatch: 7,9,15 |
| `tests/fixtures/java/ownership/OwnDispatchPrivate.java` | `run`; `Cell#twice(I)I`; `Cell#step(I)I` | dispatch: 8; test/cast: 10,11 |
| `tests/fixtures/java/ownership/OwnExnThrowNonFresh.java` | `nothing`; `rethrow` | test/cast: 16 |
| `tests/fixtures/java/ownership/OwnExternalArraycopyAlias.java` | `shiftUp([II)V`; `shiftDown([II)V`; `samePos([II)V`; `rowShift([[II)V`; `rowVar([[III)V`; `rowLocal([[II)V`; `freshShift(II)[I`; `freshRead(II)I`; `move([I[II)V`; `callDisjoint([I[II)V`; `callTwoRows([[II)V`; `callSame([II)V`; `callRows([[IIII)V` | test/cast: 25,28 |
| `tests/fixtures/java/ownership/OwnExternalModeled.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/ownership/OwnExternalUnknown.java` | `rev`; `reverseAbs`; `twice` | test/cast: 10,12,14,18,21 |
| `tests/fixtures/java/ownership/OwnExternalUnknownTwo.java` | `modInt`; `modLong`; `modLongInt`; `maxOfMod` | test/cast: 10,12,14,16,21 |
| `tests/fixtures/java/ownership/OwnFieldAllPaths.java` | `Buf#<init>(IZ)V`; `Buf#<init>(I)V`; `Hold#<init>(II)V`; `make`; `total` | test/cast: 9,10,11 |
| `tests/fixtures/java/ownership/OwnMultiFull.java` | `full`; `full3`; `fullConst` | test/cast: 19 |
| `tests/fixtures/java/ownership/OwnMutableStaticClinitOk.java` | `scale(I)I`; `widen(J)J`; `narrow(I)I` | test/cast: 9,10,11 |
| `tests/fixtures/java/ownership/OwnMutableStaticCounter.java` | `inc`; `set` | test/cast: 18 |
| `tests/fixtures/java/ownership/OwnNullFieldMaybe.java` | `<init>(Z)V` | test/cast: 10 |
| `tests/fixtures/java/ownership/OwnNullFieldReadEarly.java` | `<init>(I)V` | test/cast: 10 |
| `tests/fixtures/java/ownership/OwnNullFieldUnset.java` | `<init>(IZ)V` | test/cast: 10 |
| `tests/fixtures/java/ownership/OwnRecordHashCode.java` | `hash` | test/cast: 16 |
| `tests/fixtures/java/ownership/OwnRecordValue.java` | `make`; `shift`; `sum`; `Pair#<init>(II)V`; `Pair#x()I`; `Pair#y()I` | test/cast: 12 |
| `tests/fixtures/java/ownership/OwnStaticArrayRead.java` | `at(I)I`; `sumTo(I)I`; `size()I` | test/cast: 9,10,15 |
| `tests/fixtures/java/ownership/OwnStaticTablePassed.java` | `passRead()I`; `passRow(I)I`; `passScaled()I`; `passWrite()V`; `passRowWrite(I)V` | test/cast: 10,21,59,63 |
| `tests/fixtures/java/ownership/OwnStaticTableReturned.java` | `table()[I`; `row(I)[I`; `rowViaLocal(I)[I`; `copy()[I`; `rowCopy(I)[I` | test/cast: 12,17,25 |
| `tests/fixtures/java/ownership/OwnTypeImmutableValue.java` | `shift`; `dot`; `Pt#<init>(II)V` | test/cast: 11 |
| `tests/fixtures/java/ownership/OwnTypeLeafCtor.java` | `makeCtr`; `ctrSumNew`; `callsInside`; `Ctr#<init>(I)V`; `Ctr#<init>(II)V`; `Ctr#<init>(IZ)V` | test/cast: 12,13,14,22,23 |
| `tests/fixtures/java/ownership/OwnTypeLeafExtended.java` | `useCtr`; `setCtr`; `Ctr#<init>(I)V`; `Ctr#next()I` | test/cast: 12 |
| `tests/fixtures/java/ownership/OwnTypeLeafValue.java` | `next`; `same`; `mix`; `put`; `Tag#<init>(IJ)V`; `Tag#weight()J`; `Tag#shifted(I)Lownership/Tag;` | test/cast: 13,15 |
| `tests/fixtures/java/ownership/OwnTypeNonFinal.java` | `bump`; `peek`; `Meter#<init>(I)V`; `Meter#add(I)V` | test/cast: 11,12 |
| `tests/fixtures/java/ownership/OwnUsedAfterLen.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/pitfall/PitAbsMin.java` | whole-file/probe (no `method:` selector) | test/cast: 13,25,27 |
| `tests/fixtures/java/pitfall/PitBoundsEmpty.java` | `emptyLocal`; `emptyLength`; `first`; `sum`; `minOf`; `fillAndEnds`; `emptyBytes`; `clear`; `atAny`; `storeAny` | test/cast: 25 |
| `tests/fixtures/java/pitfall/PitBoundsMaxIndex.java` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/java/pitfall/PitCompareSigned.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/pitfall/PitDivMinInt.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/pitfall/PitDivMinLong.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/pitfall/PitDivRoundInt.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/pitfall/PitDivZeroInt.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/pitfall/PitFloorDivMod.java` | `truncDiv`; `truncRem`; `floorDivHand`; `floorModHand`; `floorDivLib`; `floorModLib` | test/cast: 21,25,32 |
| `tests/fixtures/java/pitfall/PitIncOverflowInt.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/pitfall/PitLongToIntTrunc.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/pitfall/PitLoopCounterOverflow.java` | `sumFrom`; `countInclusive`; `lessThanSum`; `downFrom`; `lastValue` | test/cast: 25 |
| `tests/fixtures/java/pitfall/PitNullCompare.java` | `paramIsNull`; `bothNull`; `localKnownNull`; `localNonNull`; `reassigned`; `rowIsNull`; `maybeLocal` | test/cast: 34 |
| `tests/fixtures/java/pitfall/PitNullFirstLocal.java` | `eqLocal`; `neLocal`; `rowsLocal`; `twoLocals`; `maybeLocal` | test/cast: 42 |
| `tests/fixtures/java/spec/Arith.java` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/java/spec/ArrStoreNarrow.asm` | whole-file/probe (no `method:` selector) | test/cast: 16,27,38,49 |
| `tests/fixtures/java/spec/BoolParamReturn.java` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/java/spec/CallCalleeThrows.java` | `div(II)I`; `viaCall(II)I`; `viaTwo(II)I`; `guarded(II)I`; `divLong(JJ)J`; `viaLong(JJ)J`; `deep(I)I` | test/cast: 8,9,10,11,12,13,14 |
| `tests/fixtures/java/spec/CallCha.java` | `areaOf`; `areaNew`; `cellsOf`; `grow`; `callsInside`; `Sq#<init>(I)V`; `Sq#area()I`; `Sq#cells()[I`; `Sq#grow(I)V` | dispatch: 8,23; emitted form: 1; test/cast: 14,17 |
| `tests/fixtures/java/spec/CallFinalMethod.java` | `run`; `viaNew`; `Acct#<init>(J)V`; `Acct#deposit(J)V`; `Acct#sign()I` | test/cast: 10,11 |
| `tests/fixtures/java/spec/CallInstance.java` | `tick`; `viaNew`; `total`; `scale`; `wipe`; `selfPlus`; `Counter#<init>(I)V`; `Counter#add(I)V`; `Counter#get()I`; `Counter#scaled(J)J`; `Counter#sumInto([I)I`; `Counter#reset()V`; `Counter#plus(Lspec/Counter;)I`; `Counter#addTwice(I)I` | dispatch: 8; test/cast: 15,16,18,22 |
| `tests/fixtures/java/spec/CallInterfaceSingle.java` | `sizeOf`; `sumSizes`; `viaNew`; `bumpIt`; `Impl#<init>(I)V`; `Impl#size()I`; `Impl#bump(I)V`; `ignoreIface` | dispatch: 8,24,25; emitted form: 1; test/cast: 13,15 |
| `tests/fixtures/java/spec/CallLeaf.java` | `dotTwo`; `selfDot`; `scaleBy`; `Vec#<init>(II)V`; `Vec#dot(Lspec/Vec;)J`; `Vec#scale(I)V` | dispatch: 18; emitted form: 1; test/cast: 11,13 |
| `tests/fixtures/java/spec/CallMutualRecursion.java` | `ping(I)I`; `pong(I)I`; `pingLong(J)J`; `pongLong(J)J`; `both(I)I` | test/cast: 9,11,13,15,17 |
| `tests/fixtures/java/spec/CallNarrowArgRange.asm` | `takeByte`; `takeShort`; `takeChar`; `takeBool`; `passParamByte`; `passByteToShort`; `passConstByte`; `passMask7`; `passMaskChar`; `passOr`; `passBoolParam`; `passBoolMask`; `passInt`; `passShort`; `passChar`; `passMask255`; `passMaskFFFF`; `passAdd`; `passIntBool`; `passByteToChar` | test/cast: 22,26,30,34,38,42,46,50,66,70,74,78,82,84,87,89,94,97,101,104,108,111,119,122,124,127,131,134,136,139,141,144,146,149,153,156,160,163,169,172,174,177,179 |
| `tests/fixtures/java/spec/CallNarrowArgs.java` | `fromConv`; `fromParam`; `fromArray`; `fromCall`; `fromWiden`; `fromConst`; `fromLocals`; `fromTernary`; `fromField`; `setAll`; `make`; `Cell#<init>(BSC)V`; `Cell#set(BSC)V`; `Cell#sum()I` | test/cast: 19,20 |
| `tests/fixtures/java/spec/CallNarrowConstRange.asm` | `takeByte(B)I`; `takeShort(S)I`; `takeChar(C)I`; `takeBool(Z)I`; `passByteMax()I`; `passByteMin()I`; `passShortMax()I`; `passShortMin()I`; `passCharZero()I`; `passCharMax()I`; `passBoolZero()I`; `passBoolOne()I`; `passByte128()I`; `passByteMinus129()I`; `passByte255()I`; `passShort32768()I`; `passShortMinus32769()I`; `passShort65535()I`; `passCharMinus1()I`; `passChar65536()I`; `passBool2()I`; `passBoolMinus1()I`; `passBoolMinInt()I` | test/cast: 8,9,10,11,22,26,30,34,38,42,46,50,54,58,62,76,80,84,88,94,99,104,109,114,119,124,129,134,139,144,149,154,159,164,169,174,179,184 |
| `tests/fixtures/java/spec/CallNarrowExnCtorDrop.java` | `takeByte`; `takeBool`; `plainByte`; `modeledDropThenByte`; `modeledDropThenBool`; `dropThenByte`; `dropThenBool`; `dropThenBoth`; `dropThenByteMsg` | test/cast: 33,34,35,38,41,56,60,65 |
| `tests/fixtures/java/spec/CallNarrowExnCtorRaw.asm` | `takeByte(B)I`; `modeledDropThenInRange(I)I`; `dropThenInRange(I)I`; `dropThenRaw(I)I`; `modeledDropThenRaw(I)I`; `rawThenDrop(I)I` | test/cast: 8,9,10,14,16,18,20,22,24,28,32,35,38,42,49,52,59,62,69,72,79,82,84 |
| `tests/fixtures/java/spec/CallPrivate.java` | `<init>(I)V`; `twice()I`; `bump(I)V`; `sq(I)I`; `viaTwice()I`; `addBumped(I)V`; `staticCaller`; `callSq`; `CallPrivate$Inner#<init>(I)V`; `CallPrivate$Inner#secret()I`; `CallPrivate$Inner#open()I`; `peekInner` | dispatch: 8; test/cast: 9,11,12,14,17 |
| `tests/fixtures/java/spec/CallRecursion.java` | `gcd(II)I`; `gcdLong(JJ)J`; `sumTo(I)I`; `pow(JI)J` | test/cast: 9,10,11,13 |
| `tests/fixtures/java/spec/CallStatic.java` | `twice(I)I`; `callInt(I)I`; `addInts(II)I`; `callNested(II)I`; `cube(J)J`; `callLong(J)J`; `mix(IJI)J`; `callMix(IJ)J`; `callMixConst(J)J`; `narrow(J)I`; `callNarrow(II)I`; `isPos(I)Z`; `callBool(II)Z`; `pick(ZII)I`; `callPick(II)I` | test/cast: 8,9,10,11,12,13,14,15,16,17,18,19,20,21,22 |
| `tests/fixtures/java/spec/CallSuper.java` | `callSub`; `Sub#m()I`; `Sub#<init>(I)V`; `Base#m()I`; `Base#<init>(I)V` | test/cast: 12,14 |
| `tests/fixtures/java/spec/ConstStringToExn.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/spec/CtorChain.java` | `Chain#<init>(III)V`; `Chain#<init>(II)V`; `Chain#<init>(I)V`; `Chain#<init>()V`; `sumOf`; `viaDefault`; `viaTwo`; `total` | test/cast: 8,9,10 |
| `tests/fixtures/java/spec/CtorInstanceInit.java` | `Init#<init>(I)V`; `Init#<init>()V`; `Init#<init>(J)V`; `probe`; `probeDefault`; `probeLong` | test/cast: 8,10 |
| `tests/fixtures/java/spec/CtorObjectInit.java` | `Empty#<init>()V`; `Duo#<init>(II)V`; `Wide#<init>(JIZBSC)V`; `emptyObject`; `makeSum`; `makeWide`; `roundTrip` | test/cast: 9,10 |
| `tests/fixtures/java/spec/DispatchUnreferencedImpl.java` | `viaClass`; `viaAbstractOnly`; `viaIface` | dispatch: 12,20; emitted form: 1 |
| `tests/fixtures/java/spec/FieldArray.java` | `first`; `at`; `put`; `length`; `sum`; `replace`; `fillFresh`; `cell`; `setCell`; `resetRow`; `lane`; `Grid#<init>()V`; `Grid#<init>(I)V`; `Grid#total()I`; `Lanes#<init>(I)V`; `Lanes#<init>()V` | test/cast: 23,26 |
| `tests/fixtures/java/spec/FieldBoolean.java` | `get`; `set`; `flip`; `andIn`; `orIn`; `xorIn`; `setIf`; `count`; `both`; `any`; `copy`; `Flag#isOn()Z`; `Flag#toggle()V`; `Flag#assign(Z)V` | test/cast: 21 |
| `tests/fixtures/java/spec/FieldByte.java` | `get`; `getInt`; `setInt`; `setByte`; `inc`; `addTo`; `negate`; `copy`; `isNegative`; `unsigned`; `sum`; `ByteBox#plus(I)I`; `ByteBox#store(I)V` | test/cast: 19,20 |
| `tests/fixtures/java/spec/FieldChar.java` | `get`; `getInt`; `setInt`; `setChar`; `inc`; `dec`; `addTo`; `copy`; `isUpper`; `sum`; `CharBox#plus(I)I`; `CharBox#store(I)V` | test/cast: 18,19 |
| `tests/fixtures/java/spec/FieldInt.java` | `get`; `set`; `setGet`; `inc`; `addTo`; `copy`; `sum`; `swap`; `wrap`; `IntBox#twice()I`; `IntBox#reset()V`; `IntBox#addGet(I)I` | test/cast: 19 |
| `tests/fixtures/java/spec/FieldNestedObject.java` | `readNested`; `writeNested`; `bump`; `replaceInner`; `moveThenWrite`; `build`; `sumBoth`; `Outer#<init>()V`; `Outer#<init>(I)V`; `Outer#depth()I` | test/cast: 16 |
| `tests/fixtures/java/spec/FieldShort.java` | `get`; `getInt`; `setInt`; `setShort`; `inc`; `addTo`; `negate`; `copy`; `isNegative`; `unsigned`; `sum`; `ShortBox#plus(I)I`; `ShortBox#store(I)V` | test/cast: 19,20 |
| `tests/fixtures/java/spec/Goto.java` | `breakOut`; `backEdge`; `skipElse`; `jumpOverChain`; `nestedGoto`; `longLoop` | test/cast: 22 |
| `tests/fixtures/java/spec/ImmutableValue.java` | `add`; `identity`; `swapXY`; `pick`; `sum`; `mkSeg`; `flip`; `span`; `retag`; `Point#<init>(II)V`; `Point#withX(I)Lspec/Point;`; `Point#plus(Lspec/Point;)Lspec/Point;`; `Seg#<init>(Lspec/Point;Lspec/Point;)V`; `Tag#<init>(JZBCS)V` | test/cast: 17,18,21 |
| `tests/fixtures/java/spec/JdkIntBitCount.java` | whole-file/probe (no `method:` selector) | test/cast: 11,18,19 |
| `tests/fixtures/java/spec/JdkIntNlz.java` | whole-file/probe (no `method:` selector) | test/cast: 11,18,19 |
| `tests/fixtures/java/spec/JdkIntNtz.java` | whole-file/probe (no `method:` selector) | test/cast: 11,17,18 |
| `tests/fixtures/java/spec/JdkIntRotate.java` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/java/spec/JdkLongBitCount.java` | whole-file/probe (no `method:` selector) | test/cast: 11,16,17 |
| `tests/fixtures/java/spec/JdkLongNlz.java` | whole-file/probe (no `method:` selector) | test/cast: 11,18,19 |
| `tests/fixtures/java/spec/JdkLongNtz.java` | whole-file/probe (no `method:` selector) | test/cast: 11,16,17 |
| `tests/fixtures/java/spec/JdkLongRotate.java` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/java/spec/JdkMathAbs.java` | whole-file/probe (no `method:` selector) | test/cast: 11,12,18,19 |
| `tests/fixtures/java/spec/JdkUnlisted.java` | `sum`; `hashInt`; `hashBool`; `hashLong`; `strictAbs`; `absExact`; `signum`; `compare`; `reverse`; `highestBit`; `integerMax`; `floorMod`; `mulHigh`; `copyRange`; `equalArrays` | test/cast: 8,12,16,20,24,28,32,36,40,44,48,52,56 |
| `tests/fixtures/java/spec/LookupSwitch.java` | `sparse`; `viaShift`; `unsortedScaled`; `twoKeys`; `viaBreak`; `negKeysScaled` | test/cast: 24 |
| `tests/fixtures/java/spec/NamesDollar.java` | `plus$one(I)I`; `a$b$c(II)I`; `$start(I)I`; `end$(J)J`; `params(II)I`; `NamesDollar$Inner#f(I)I`; `NamesDollar$Inner$Deeper#f(II)I`; `Box$1#f(I)I` | test/cast: 8,9,10,11,12,13,14,15,19 |
| `tests/fixtures/java/spec/NamesDropDivisionPop.asm` | whole-file/probe (no `method:` selector) | test/cast: 16,24,32,40,48,58,69,81 |
| `tests/fixtures/java/spec/NamesFourWordClasses.java` | `plain(I)I`; `unsafe#f(I)I`; `Sorry#f(II)I`; `axiom#f(I)I`; `implemented_by#f(II)I`; `UnsafeBox#f(I)I` | test/cast: 8,9,10,11,12,13 |
| `tests/fixtures/java/spec/NamesHygRootClasses.java` | `plain(I)I`; `_hyg#f(II)I`; `_root_#f(II)I`; `_private#f(I)I` | test/cast: 8,9,10,11 |
| `tests/fixtures/java/spec/NamesJavaClass.java` | `div(II)I`; `rem(II)I`; `divLong(JJ)J`; `remLong(JJ)J`; `add(II)I`; `mixed(III)I`; `widen(I)J`; `Java#idiv(II)I`; `Java#irem(II)I`; `Java#ldiv(JJ)J`; `Java#lrem(JJ)J`; `Java#iadd(II)I`; `Java#ineg(I)I`; `Java#i2l(I)J`; `Java#quot(II)I` | test/cast: 8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,26 |
| `tests/fixtures/java/spec/NamesLeanKeywordClasses.java` | `plain(I)I`; `end#f(I)I`; `fun#f(I)I`; `def#f(II)I`; `Type#f(J)J`; `Prop#f(II)I`; `namespace#f(I)I`; `section#f(II)I` | test/cast: 8,9,10,11,12,13,14,15 |
| `tests/fixtures/java/spec/NamesOverloadBool.java` | whole-file/probe (no `method:` selector) | test/cast: 11,12,13 |
| `tests/fixtures/java/spec/NamesOverloadClass.java` | `size(Lspec/Box;)I`; `size(Lspec/Cell;)I`; `size(Lspec/Box;Lspec/Cell;)I`; `size(Lspec/Cell;Lspec/Box;)I`; `touch(Lspec/Box;)V`; `touch(Lspec/Cell;)V`; `make(I)Lspec/Box;`; `make(II)Lspec/Cell;`; `callAll`; `Box#<init>()V`; `Box#<init>(I)V`; `Box#<init>(Lspec/Box;)V`; `Box#<init>(Lspec/Cell;)V`; `Box#add(I)I`; `Box#add(Lspec/Cell;)I`; `Box#add(J)J`; `Cell#<init>(II)V` | test/cast: 14,15,18,21,23,24,29,30,32 |
| `tests/fixtures/java/spec/NamesOverloadIntLong.java` | whole-file/probe (no `method:` selector) | test/cast: 12,13 |
| `tests/fixtures/java/spec/NamesOverloadKeyword.java` | whole-file/probe (no `method:` selector) | test/cast: 11,12,13 |
| `tests/fixtures/java/spec/NamesOverloadNarrow.java` | whole-file/probe (no `method:` selector) | test/cast: 11,12 |
| `tests/fixtures/java/spec/NamesOverloadRefused.java` | `f(I)I`; `f(F)F` | test/cast: 8,9,18,19 |
| `tests/fixtures/java/spec/NamesOverloadShapes.java` | whole-file/probe (no `method:` selector) | test/cast: 12,13 |
| `tests/fixtures/java/spec/NamesOverloadVoid.java` | whole-file/probe (no `method:` selector) | test/cast: 11,12 |
| `tests/fixtures/java/spec/NamesPackageCapture.asm` | `add(II)I`; `spec.spec.NamesPackageCapture#add(II)I`; `spec.spec.spec.NamesPackageCapture#add(II)I`; `spec.spec.NamesPackageCapture#twice(I)I` | test/cast: 8,9,10,11,14,21,28,34,41 |
| `tests/fixtures/java/spec/NamesPackageJava.asm` | `div(II)I`; `rem(JJ)J`; `Java.Java#idiv(II)I`; `Java.Java#ldiv(JJ)J`; `Java.Java#quot(II)I`; `Java.A#f(I)I`; `JInt.Java#idiv(II)I` | test/cast: 8,9,10,11,12,13,14,16,23,29,36,42,48,55,62 |
| `tests/fixtures/java/spec/NamesPackageWords.asm` | `plain(II)I`; `end.fun#f(II)I`; `_root_.A#f(II)I`; `_hyg.A#f(II)I`; `unsafe.sorry#f(II)I`; `axiom.implemented_by#f(I)I`; `_.B#f(I)I`; `p$q.R#f(II)I`; `spec.Main#f(I)I`; `Bridge.Entry#f(II)I` | test/cast: 8,9,10,11,12,13,14,15,16,17,27,34,41,50,57,64,70,77,84,91 |
| `tests/fixtures/java/spec/NamesRegistryMain.java` | `main(I)I`; `Main(I)I`; `registry(II)I`; `Registry(I)I`; `registry2(I)I`; `params(II)I`; `main#f(I)I`; `registry#f(II)I` | test/cast: 8,9,10,11,12,13,14,15,22 |
| `tests/fixtures/java/spec/NamesRuntimeClasses.java` | `div(II)I`; `JInt#f(I)I`; `JLong#f(J)J`; `Bool#f(II)I`; `JResult#ok(I)I`; `JResult#f(II)I`; `Unit#f(I)I`; `List#f(I)I`; `IO#f(II)I`; `Bridge#respond(II)I`; `Bridge#serve(I)I`; `UInt32#f(I)I` | test/cast: 8,9,10,11,12,13,14,15,16,17,18,19 |
| `tests/fixtures/java/spec/NamesUnderscore.java` | `trailing(I)I`; `trailing_(II)I`; `a__b(I)I`; `params(III)I`; `locals(JJ)J`; `_C#f(I)I`; `__#f(II)I`; `_1#f(I)I` | test/cast: 8,9,10,11,12,13,14,15 |
| `tests/fixtures/java/spec/NamesUnicode.java` | whole-file/probe (no `method:` selector) | test/cast: 13,15 |
| `tests/fixtures/java/spec/NamesUnwritableOverrider.asm` | `viaClass(I)I`; `viaOther(I)I`; `viaIface(I)I`; `viaSuperIface(I)I` | dispatch: 12,16,20,21,38,58,68; emitted form: 1; test/cast: 8,9,10,14,31,35,41,45,51,55,61,65,77,111,146 |
| `tests/fixtures/java/spec/NamesUnwritableSubclass.asm` | `readLeaf(Lspec/UwLeaf;)I`; `UwLeaf#<init>(I)V`; `passBase(Lspec/UwBase;)I`; `passTop(Lspec/UwTop;)I`; `passMid(Lspec/UwMid;)I`; `passBadFieldName(Lspec/UwBadFieldName;)I`; `passBadFieldType(Lspec/UwBadFieldType;)I`; `passBadSuper(Lspec/UwBadSuper;)I`; `readBase(Lspec/UwBase;)I` | test/cast: 9,155 |
| `tests/fixtures/java/spec/ObjNewGet.java` | `roundTrip`; `make`; `viaParam`; `twoObjects`; `Item#get()I`; `Item#<init>(I)V` | test/cast: 13 |
| `tests/fixtures/java/spec/StackDupField.java` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/java/spec/StackPop2Ints.asm` | whole-file/probe (no `method:` selector) | test/cast: 15,24,35 |
| `tests/fixtures/java/spec/StackSwap.asm` | whole-file/probe (no `method:` selector) | test/cast: 14,21,29 |
| `tests/fixtures/java/spec/StaticClinitAssert.java` | `sum(I)I`; `at(I)I` | test/cast: 10,11 |
| `tests/fixtures/java/spec/StaticClinitCycle.java` | `at(I)I`; `k()I`; `StaticClinitCycleB#at(I)I`; `StaticClinitCycleB#k()I` | test/cast: 10,12 |
| `tests/fixtures/java/spec/StaticClinitNullConst.java` | `okAt(I)I`; `noneAt(I)I`; `noneLength()I` | test/cast: 10,11 |
| `tests/fixtures/java/spec/StaticClinitNullRow.java` | `goodAt(I)I`; `StaticClinitFwd#firstOfT()I`; `StaticClinitFwd#u()I`; `StaticClinitFwd#sumT()I`; `rowLength(I)I` | test/cast: 9,13,23 |
| `tests/fixtures/java/spec/StaticClinitThrows.java` | `at(I)I`; `StaticClinitThrowsDiv#value()I`; `StaticClinitThrowsDiv#at(I)I` | test/cast: 10,12 |
| `tests/fixtures/java/spec/StaticNestedClass.java` | `viaNested`; `make`; `bump`; `viaDeep`; `StaticNestedClass$Cell#<init>(I)V`; `StaticNestedClass$Cell#get()I`; `StaticNestedClass$Mid$Leaf#<init>(I)V`; `StaticNestedClass$Mid$Leaf#get()I` | test/cast: 12,14 |
| `tests/fixtures/java/spec/StaticNestmateRead.java` | `own(I)I`; `StaticNestmateRead$Open#read(I)I`; `StaticNestmateRead$Peer#read(I)I` | hierarchy/nest: 22,23; test/cast: 9,10,11 |
| `tests/fixtures/java/spec/StaticNullTop.asm` | `readOk(I)I`; `readNull(I)I`; `lengthNull()I` | test/cast: 9,10,19,22,25,31 |
| `tests/fixtures/java/spec/StaticReadViaSubclass.java` | `viaDeclaring(I)I`; `viaSubclass(I)I`; `lengthViaSubclass()I` | test/cast: 9,10 |
| `tests/fixtures/java/spec/StaticSameNameTypes.asm` | `readInts(I)I`; `readLongs(I)J`; `lengths()I` | test/cast: 9,10,21,27 |
| `tests/fixtures/java/spec/StaticSuperInit.java` | `baseAt(I)I`; `baseSize()I`; `ownAt(I)I`; `ownSize()I` | test/cast: 9,11 |
| `tests/fixtures/java/spec/StaticTableBound.java` | `at(I)I`; `BoundExact2#atA(I)I`; `BoundExact2#atB(I)I`; `BoundExactMulti#at(II)I`; `BoundOver1#at(I)I`; `BoundOver2#atA(I)I`; `BoundOver2#atB(I)I`; `BoundOverMulti#at(II)I` | test/cast: 9,10,11,12,13,18,23,28 |
| `tests/fixtures/java/spec/StaticTableImplements.java` | `at(I)I`; `sum(I)I`; `StaticTableImplementsOwn#at(I)I`; `StaticTableImplementsOwn#size()I` | test/cast: 10,11,12 |
| `tests/fixtures/java/spec/StaticTableLinksOther.java` | `at(I)I`; `LinksThrow#at(I)I`; `LinksSuper#at(I)I`; `LinksIface#at(I)I` | test/cast: 9,10,15,20 |
| `tests/fixtures/java/spec/StaticTableLong.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/spec/StaticTableSharedRow.java` | `soloAt(I)I`; `distinctAt(II)I`; `gridAt(II)I`; `aAt(I)I`; `bAt(I)I` | test/cast: 9,10,11,16,21 |
| `tests/fixtures/java/spec/StaticTableV50.asm` | `at51(I)I`; `len51()I`; `at50(I)I`; `len50()I` | hierarchy/nest: 21; test/cast: 9,11,20,27,38 |
| `tests/fixtures/java/spec/ThrowAppExn.java` | whole-file/probe (no `method:` selector) | exception-record regression: 3,17 |
| `tests/fixtures/java/spec/ThrowChecked.java` | whole-file/probe (no `method:` selector) | exception-record regression: 16 |
| `tests/fixtures/java/spec/ThrowConditional.java` | `checkedStore`; `divide`; `clamp`; `scan`; `Counter#add(I)V`; `Counter#addChecked(I)I` | test/cast: 12,13 |
| `tests/fixtures/java/spec/ThrowFresh.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/spec/ThrowNameGrammar.java` | `dollar`; `underscore`; `nested`; `conditional`; `unicode`; `unicodeMessage`; `unicodeGuard` | exception-record regression: 32 |
| `tests/fixtures/java/spec/ThrowNameGrammarRaw.asm` | `throwDollar(I)I`; `throwUnderscore(I)I`; `throwNested(I)I`; `throwCond(I)I`; `throwDigit(I)I`; `throwHyphen(I)I`; `throwPkgDigit(I)I`; `throwHash(I)I` | test/cast: 8,9,10,11,12,16,20,24,42,48,54,60,66,72,78,84 |
| `tests/fixtures/java/spec/UnsupBoxing.java` | `box`; `unbox` | test/cast: 9,15 |
| `tests/fixtures/java/spec/UnsupCheckcast.java` | whole-file/probe (no `method:` selector) | emitted form: 1; hierarchy/nest: 16; test/cast: 7,12,13,20 |
| `tests/fixtures/java/spec/UnsupDoubleArith.java` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/java/spec/UnsupFloatArith.java` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/java/spec/UnsupFloatCmp.java` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/java/spec/UnsupInstanceof.java` | whole-file/probe (no `method:` selector) | emitted form: 1; test/cast: 7,12,13,16 |
| `tests/fixtures/java/spec/UnsupInterfaceMulti.java` | `Square#<init>(I)V`; `Square#size()I`; `Tri#<init>(II)V`; `Tri#size()I`; `callSized` | dispatch: 14,16,20,22; test/cast: 8,10 |
| `tests/fixtures/java/spec/UnsupIrreducible.asm` | whole-file/probe (no `method:` selector) | test/cast: 10,16 |
| `tests/fixtures/java/spec/UnsupJsrRet.asm` | whole-file/probe (no `method:` selector) | test/cast: 18 |
| `tests/fixtures/java/spec/UnsupLambda.java` | whole-file/probe (no `method:` selector) | dispatch: 16; test/cast: 16 |
| `tests/fixtures/java/spec/UnsupMethodRef.java` | whole-file/probe (no `method:` selector) | dispatch: 16; test/cast: 16,17 |
| `tests/fixtures/java/spec/UnsupReflection.java` | `byName`; `literalName`; `classNameOf` | test/cast: 17 |
| `tests/fixtures/java/spec/UnsupStringConcat.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/spec/UnsupStringOps.java` | `len`; `at`; `same` | test/cast: 11,17 |
| `tests/fixtures/java/spec/UnsupTryCatch.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/spec/UnsupTryFinally.java` | whole-file/probe (no `method:` selector) | test/cast: 13,14 |
| `tests/fixtures/java/spec/VerifierChoiceClass.asm` | `VcClass49#sum(II)I`; `VcClass49#clamp(I)I`; `VcClass51#sum(II)I`; `VcClass51#clamp(I)I`; `VcObj49#<init>()V`; `VcObj51#<init>()V`; `sum(II)I`; `clamp(I)I`; `VcObj50#<init>()V` | test/cast: 8,9,10,11,14,18,36,37,39,45,55,61,71,77 |
| `tests/fixtures/java/spec/VerifierChoiceConstant.asm` | `at49(I)I`; `at51(I)I`; `scalar49()I`; `scalar51()I`; `at50(I)I`; `size50()I`; `scalar50()I` | test/cast: 8,9,12,28,32,35,50,56 |
| `tests/fixtures/java/spec/VerifierChoiceField.asm` | `read49(Lspec/VcFld49;)I`; `write49(Lspec/VcFld49;I)V`; `read51(Lspec/VcFld51;)I`; `write51(Lspec/VcFld51;I)V`; `read50(Lspec/VcFld50;)I`; `write50(Lspec/VcFld50;I)V`; `readSub(Lspec/VcFldSub;)I`; `writeSub(Lspec/VcFldSub;I)V` | test/cast: 30 |
| `tests/fixtures/java/spec/VerifierChoiceNew.asm` | `allocCtor49(I)I`; `allocCtor51(I)I`; `allocPop(I)I`; `allocSub(I)I`; `allocCtor(I)I` | test/cast: 8,9,10,14,18,24,34,40,46,54,62 |
| `tests/fixtures/java/spec/VerifierChoiceNotLinked.asm` | `named(Lspec/VcNamed50;)I`; `take(Lspec/VcIfc50b;)I`; `callsInto(I)I` | test/cast: 13,15,30,45,48,66 |
| `tests/fixtures/java/spec/VerifierChoiceSupertype.asm` | `VcOkSuper49#f(I)I`; `VcOkSuper51#f(I)I`; `VcOkIfc49#f(I)I`; `VcOkIfc51#f(I)I`; `VcOkMid51#f(I)I`; `VcOkGrand51#f(I)I`; `viaSuper(I)I`; `VcViaIfc#f(I)I`; `VcViaMid#f(I)I`; `VcViaSuperIfc#f(I)I`; `VcViaGrand#f(I)I` | test/cast: 8,9,10,11,12,13,14,18,22,26,30,38,49,53,61,70,79,88,95,102,109,116,125,133 |
| `tests/fixtures/java/tricky/AlgoCrcStep.java` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/java/tricky/AlgoPopCount.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/java/tricky/ObjectMethodCalls.java` | `len`; `at`; `put`; `push`; `total`; `pushPair`; `scaleAll`; `sumFrom`; `addInto`; `addToCount`; `countOwn`; `selfAdd`; `raw`; `viaRaw` | dispatch: 9,13,17,21,25,29,33,37,50 |
| `tests/fixtures/java/tricky/RecursionDepthCounter.java` | `countdown(III)I`; `halvings(II)I`; `limited(II)I`; `start(II)I` | test/cast: 9,11,12,14 |
| `tests/fixtures/java/tricky/RecursionFibBounded.java` | `fib(I)I`; `fibFuel(II)I`; `fibAcc(IJJ)J`; `fibLong(I)J` | test/cast: 9,11,13,15 |
| `tests/fixtures/java/tricky/RecursionGcd.java` | `gcd(II)I`; `gcdLong(JJ)J`; `gcdAbs(II)I`; `lcm(II)I` | test/cast: 9,10,11,12,18 |
| `tests/fixtures/java/tricky/RecursionMutualParity.java` | `isEven(I)Z`; `isOdd(I)Z`; `cycle0(I)I`; `cycle1(I)I`; `cycle2(I)I` | test/cast: 9,11,13,15,17 |
| `tests/fixtures/java/tricky/RecursionOverflowFact.java` | `factInt(I)I`; `factLong(I)J`; `factLongArg(J)J`; `factSat(I)I` | test/cast: 9,11,13,15 |
| `tests/fixtures/java/tricky/SwitchDense.java` | `dense`; `denseAssign`; `denseHoles`; `denseNegative`; `denseNoDefault`; `denseLong`; `denseAtMin`; `denseAtMax` | test/cast: 82 |
| `tests/fixtures/java/tricky/TernaryBoolean.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/java/tricky/TernaryInt.java` | whole-file/probe (no `method:` selector) | test/cast: 17 |
| `tests/fixtures/java/tricky/TernaryLong.java` | whole-file/probe (no `method:` selector) | test/cast: 17 |
| `tests/fixtures/java/tricky/TrickyShortCompound.java` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/ownership/OwnCalleeAfterNpe.kt` | `f`; `afterNpe`; `dead`; `afterNpeGood` | test/cast: 12,15 |
| `tests/fixtures/kotlin/ownership/OwnCalleeRejected.kt` | `f`; `g`; `h` | test/cast: 12,15,20 |
| `tests/fixtures/kotlin/ownership/OwnClinitCallsUnmodeled.kt` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnClinitLoopModeled.kt` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnClinitReadsOtherClass.kt` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnClinitTable.kt` | `fib(I)I`; `last()I`; `wide(I)J` | test/cast: 9,11 |
| `tests/fixtures/kotlin/ownership/OwnClinitWritesCounter.kt` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnClinitWritesOtherStatic.kt` | `read(I)I` | test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnConstantArrayWritten.kt` | `write(II)V`; `viaLocal(II)V`; `writeCell(III)V`; `replaceRow(I)V` | test/cast: 11,12,13,14 |
| `tests/fixtures/kotlin/ownership/OwnCtorFreshField.kt` | `<init>(I)V`; `<init>(II)V`; `<init>(IZ)V`; `<init>(Lownership/Box;)V` | test/cast: 9,11,13,19 |
| `tests/fixtures/kotlin/ownership/OwnDispatchAbstract.kt` | `run` | dispatch: 7,9,15 |
| `tests/fixtures/kotlin/ownership/OwnDispatchCha.kt` | `run`; `viaParam`; `Base#get()I` | dispatch: 9; emitted form: 1 |
| `tests/fixtures/kotlin/ownership/OwnDispatchFinalClass.kt` | `run`; `Counter#bump(I)I` | dispatch: 8; test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnDispatchFinalMethod.kt` | `run`; `viaNew`; `Gauge#<init>(I)V`; `Gauge#read()I`; `Gauge#raise(I)V` | dispatch: 8; test/cast: 11,13 |
| `tests/fixtures/kotlin/ownership/OwnDispatchInterfaceOne.kt` | `run`; `Sq#<init>(I)V`; `Sq#area()I` | dispatch: 8,16; emitted form: 1; test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnDispatchInterfaceTwo.kt` | `run` | dispatch: 7,9,15 |
| `tests/fixtures/kotlin/ownership/OwnDispatchLeaf.kt` | `tick`; `twice`; `run`; `Ctr#next()I`; `Ctr#bumpTwice()I` | dispatch: 8,18; emitted form: 1 |
| `tests/fixtures/kotlin/ownership/OwnDispatchOverride.kt` | `run` | dispatch: 7,9,15 |
| `tests/fixtures/kotlin/ownership/OwnDispatchPrivate.kt` | `run`; `Cell#twice(I)I`; `Cell#step(I)I` | dispatch: 8; test/cast: 10,11 |
| `tests/fixtures/kotlin/ownership/OwnExnAppSetsField.kt` | `check` | test/cast: 15 |
| `tests/fixtures/kotlin/ownership/OwnExnThrowFresh.kt` | `check`; `always` | test/cast: 15 |
| `tests/fixtures/kotlin/ownership/OwnExternalArraycopyAlias.kt` | `shiftUp([II)V`; `shiftDown([II)V`; `samePos([II)V`; `rowShift([[II)V`; `rowVar([[III)V`; `rowLocal([[II)V`; `freshShift(II)[I`; `freshRead(II)I`; `move([I[II)V`; `callDisjoint([I[II)V`; `callTwoRows([[II)V`; `callSame([II)V`; `callRows([[IIII)V` | test/cast: 25,28 |
| `tests/fixtures/kotlin/ownership/OwnExternalModeled.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/ownership/OwnExternalUnknown.kt` | `rev`; `reverseAbs`; `twice` | test/cast: 10,12,14,18 |
| `tests/fixtures/kotlin/ownership/OwnExternalUnknownTwo.kt` | `modInt`; `modLong`; `modLongInt`; `maxOfMod` | test/cast: 10,12,14,16 |
| `tests/fixtures/kotlin/ownership/OwnFieldAllPaths.kt` | `Buf#<init>(IZ)V`; `Buf#<init>(I)V`; `Hold#<init>(II)V`; `make`; `total` | test/cast: 9,10,11 |
| `tests/fixtures/kotlin/ownership/OwnIndexLenParam.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/ownership/OwnKtOpenClass.kt` | `bump`; `peek`; `Dial#<init>()V`; `Dial#getLevel()I`; `Dial#setLevel(I)V`; `Dial#getStep()I` | dispatch: 8; emitted form: 1; test/cast: 13 |
| `tests/fixtures/kotlin/ownership/OwnKtValNonNull.kt` | `<init>(I)V`; `len()I`; `first()I` | test/cast: 9 |
| `tests/fixtures/kotlin/ownership/OwnMaybeNullUse.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/ownership/OwnMutableStaticClinitOk.kt` | `scale(I)I`; `widen(J)J`; `narrow(I)I` | test/cast: 9,10,11 |
| `tests/fixtures/kotlin/ownership/OwnMutableStaticCounter.kt` | `inc`; `set` | test/cast: 18 |
| `tests/fixtures/kotlin/ownership/OwnNullElemsNew2D.kt` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/kotlin/ownership/OwnNullFieldUnset.kt` | `<init>(IZ)V` | test/cast: 10 |
| `tests/fixtures/kotlin/ownership/OwnParamReadOnly.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/ownership/OwnStaticArrayRead.kt` | `at(I)I`; `sumTo(I)I`; `size()I` | test/cast: 9,10 |
| `tests/fixtures/kotlin/ownership/OwnStaticTablePassed.kt` | `passRead()I`; `passRow(I)I`; `passScaled()I`; `passWrite()V`; `passRowWrite(I)V` | test/cast: 10,21,53,57 |
| `tests/fixtures/kotlin/ownership/OwnStaticTableReturned.kt` | `table()[I`; `row(I)[I`; `rowViaLocal(I)[I`; `copy()[I`; `rowCopy(I)[I` | test/cast: 12,17,25,47 |
| `tests/fixtures/kotlin/ownership/OwnTypeImmutableValue.kt` | `shift`; `dot`; `Pt#<init>(II)V` | test/cast: 11 |
| `tests/fixtures/kotlin/ownership/OwnTypeLeafCtor.kt` | `makeCtr`; `ctrSumNew`; `callsInside`; `Ctr#<init>(I)V`; `Ctr#<init>(II)V`; `Ctr#<init>(IZ)V` | test/cast: 12,13,14,20,21 |
| `tests/fixtures/kotlin/ownership/OwnTypeLeafExtended.kt` | `useCtr`; `setCtr`; `Ctr#<init>(I)V`; `Ctr#next()I` | test/cast: 12 |
| `tests/fixtures/kotlin/ownership/OwnTypeLeafValue.kt` | `next`; `same`; `mix`; `put`; `Tag#<init>(IJ)V`; `Tag#weight()J`; `Tag#shifted(I)Lownership/Tag;` | test/cast: 13,15 |
| `tests/fixtures/kotlin/ownership/OwnTypeNonFinal.kt` | `bump`; `peek`; `Meter#<init>(I)V`; `Meter#add(I)V` | test/cast: 11,12 |
| `tests/fixtures/kotlin/ownership/OwnTypeObject.kt` | `f` | test/cast: 16 |
| `tests/fixtures/kotlin/ownership/OwnTypeString.kt` | `f` | test/cast: 16 |
| `tests/fixtures/kotlin/pitfall/PitAbsMin.kt` | whole-file/probe (no `method:` selector) | test/cast: 12,21,23 |
| `tests/fixtures/kotlin/pitfall/PitDivMinInt.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/pitfall/PitDivMinLong.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/pitfall/PitDivRoundInt.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/pitfall/PitDivZeroInt.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/pitfall/PitEvalOrderOperands.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/pitfall/PitFloorDivMod.kt` | `truncDiv`; `truncRem`; `floorDivHand`; `floorModHand`; `floorDivLib`; `floorModLib` | test/cast: 21,25 |
| `tests/fixtures/kotlin/pitfall/PitIncOverflowInt.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/pitfall/PitLongToIntTrunc.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/pitfall/PitNullLocalUse.kt` | `loadNull`; `lengthNull`; `storeNull`; `divideFirst`; `copyThenUse`; `writeThenNull`; `afterLoop`; `loadNullLong`; `loadNullByte` | library/default arm: 27; test/cast: 24 |
| `tests/fixtures/kotlin/spec/Arith.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/ArrLength.kt` | `lenI`; `lenJ`; `lenB`; `lenS`; `lenC`; `lenZ`; `lenInner`; `lastIndex`; `isEmpty`; `lenAfterWrite`; `lenSum`; `lenRows` | test/cast: 27 |
| `tests/fixtures/kotlin/spec/ArrNegSize.kt` | `lenI`; `lenJ`; `lenB`; `lenS`; `lenC`; `lenZ`; `sizeSum`; `negConst`; `minSize` | test/cast: 42 |
| `tests/fixtures/kotlin/spec/ArrNested.kt` | `get`; `set`; `rowLen`; `sumRows`; `fillRows`; `swapCells`; `incrementRow`; `setFirst`; `replaceRow`; `moveThenWrite`; `rows`; `sumAll`; `fillAll` | test/cast: 35 |
| `tests/fixtures/kotlin/spec/BoolParamReturn.kt` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/kotlin/spec/CallCalleeThrows.kt` | `div(II)I`; `viaCall(II)I`; `viaTwo(II)I`; `guarded(II)I`; `divLong(JJ)J`; `viaLong(JJ)J`; `deep(I)I` | test/cast: 8,9,10,11,12,13,14 |
| `tests/fixtures/kotlin/spec/CallCha.kt` | `areaOf`; `areaNew`; `cellsOf`; `grow`; `callsInside`; `Sq#<init>(I)V`; `Sq#area()I`; `Sq#cells()[I`; `Sq#grow(I)V` | dispatch: 8,23; emitted form: 1; test/cast: 14,17 |
| `tests/fixtures/kotlin/spec/CallExnCtor.kt` | `msgOnly`; `conditional`; `noArg`; `bothForms`; `dropped`; `ioExn`; `errorExn` | test/cast: 27 |
| `tests/fixtures/kotlin/spec/CallFinalMethod.kt` | `run`; `viaNew`; `Acct#<init>(J)V`; `Acct#deposit(J)V`; `Acct#sign()I` | test/cast: 10,11 |
| `tests/fixtures/kotlin/spec/CallInstance.kt` | `tick`; `viaNew`; `total`; `scale`; `wipe`; `selfPlus`; `Counter#<init>(I)V`; `Counter#add(I)V`; `Counter#get()I`; `Counter#scaled(J)J`; `Counter#sumInto([I)I`; `Counter#reset()V`; `Counter#plus(Lspec/Counter;)I`; `Counter#addTwice(I)I` | dispatch: 8; test/cast: 15,16,18,22 |
| `tests/fixtures/kotlin/spec/CallInterfaceSingle.kt` | `sizeOf`; `sumSizes`; `viaNew`; `bumpIt`; `Impl#<init>(I)V`; `Impl#size()I`; `Impl#bump(I)V`; `ignoreIface` | dispatch: 8,24; emitted form: 1; test/cast: 13,15,26 |
| `tests/fixtures/kotlin/spec/CallLeaf.kt` | `dotTwo`; `selfDot`; `scaleBy`; `Vec#<init>(II)V`; `Vec#dot(Lspec/Vec;)J`; `Vec#scale(I)V` | dispatch: 18; emitted form: 1; test/cast: 11,13 |
| `tests/fixtures/kotlin/spec/CallMutualRecursion.kt` | `ping(I)I`; `pong(I)I`; `pingLong(J)J`; `pongLong(J)J`; `both(I)I` | test/cast: 9,11,13,15,17 |
| `tests/fixtures/kotlin/spec/CallNarrowArgs.kt` | `fromConv`; `fromParam`; `fromArray`; `fromCall`; `fromWiden`; `fromConst`; `fromLocals`; `fromTernary`; `fromField`; `setAll`; `make`; `Cell#<init>(BSC)V`; `Cell#set(BSC)V`; `Cell#sum()I` | test/cast: 19,20 |
| `tests/fixtures/kotlin/spec/CallNarrowExnCtorDrop.kt` | `takeByte`; `takeBool`; `plainByte`; `modeledDropThenByte`; `modeledDropThenBool`; `dropThenByte`; `dropThenBool`; `dropThenBoth`; `dropThenByteMsg` | test/cast: 32,34,36,54,59,65 |
| `tests/fixtures/kotlin/spec/CallPrivate.kt` | `<init>(I)V`; `twice()I`; `bump(I)V`; `viaTwice()I`; `addBumped(I)V`; `CallPrivateKt#staticCaller`; `CallPrivateKt#callSq`; `CallPrivateKt#sq(I)I`; `CallPrivate$Inner#<init>(I)V`; `CallPrivate$Inner#secret()I`; `CallPrivate$Inner#open()I` | dispatch: 8; test/cast: 9,11,13,16,17 |
| `tests/fixtures/kotlin/spec/CallRecursion.kt` | `gcd(II)I`; `gcdLong(JJ)J`; `sumTo(I)I`; `pow(JI)J` | test/cast: 9,10,11,13 |
| `tests/fixtures/kotlin/spec/CallStatic.kt` | `twice(I)I`; `callInt(I)I`; `addInts(II)I`; `callNested(II)I`; `cube(J)J`; `callLong(J)J`; `mix(IJI)J`; `callMix(IJ)J`; `callMixConst(J)J`; `narrow(J)I`; `callNarrow(II)I`; `isPos(I)Z`; `callBool(II)Z`; `pick(ZII)I`; `callPick(II)I` | test/cast: 8,9,10,11,12,13,14,15,16,17,18,19,20,21,22 |
| `tests/fixtures/kotlin/spec/CallSuper.kt` | `callSub`; `Sub#m()I`; `Sub#<init>(I)V`; `Base#m()I`; `Base#<init>(I)V` | test/cast: 12,14 |
| `tests/fixtures/kotlin/spec/ConstLong.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/ConstStringToExn.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/ConvBoolInt.kt` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/kotlin/spec/CtorChain.kt` | `Chain#<init>(III)V`; `Chain#<init>(II)V`; `Chain#<init>(I)V`; `Chain#<init>()V`; `sumOf`; `viaDefault`; `viaTwo`; `total` | test/cast: 8,9,10 |
| `tests/fixtures/kotlin/spec/CtorInstanceInit.kt` | `Init#<init>(I)V`; `Init#<init>()V`; `Init#<init>(J)V`; `probe`; `probeDefault`; `probeLong` | test/cast: 8,10,18 |
| `tests/fixtures/kotlin/spec/CtorObjectInit.kt` | `Empty#<init>()V`; `Duo#<init>(II)V`; `Wide#<init>(JIZBSC)V`; `emptyObject`; `makeSum`; `makeWide`; `roundTrip` | test/cast: 9,10 |
| `tests/fixtures/kotlin/spec/DispatchUnreferencedImpl.kt` | `viaClass`; `viaAbstractOnly`; `viaIface` | dispatch: 12,18; emitted form: 1 |
| `tests/fixtures/kotlin/spec/ExitReturnMulti.kt` | `firstNeg`; `threeWay`; `longMulti`; `boolMulti`; `inLoop`; `inNestedLoop`; `inSwitch`; `afterWrite`; `mixedExits` | library/default arm: 63 |
| `tests/fixtures/kotlin/spec/FieldArray.kt` | `first`; `at`; `put`; `length`; `sum`; `replace`; `fillFresh`; `lane`; `Grid#<init>()V`; `Grid#<init>(I)V`; `Grid#total()I`; `Lanes#<init>(I)V`; `Lanes#<init>()V` | test/cast: 19,22 |
| `tests/fixtures/kotlin/spec/FieldBoolean.kt` | `get`; `set`; `flip`; `andIn`; `orIn`; `xorIn`; `setIf`; `count`; `both`; `any`; `copy`; `Flag#isOn()Z`; `Flag#toggle()V`; `Flag#assign(Z)V` | test/cast: 21 |
| `tests/fixtures/kotlin/spec/FieldByte.kt` | `get`; `getInt`; `setInt`; `setByte`; `inc`; `addTo`; `negate`; `copy`; `isNegative`; `unsigned`; `sum`; `ByteBox#plus(I)I`; `ByteBox#store(I)V` | test/cast: 19,20 |
| `tests/fixtures/kotlin/spec/FieldChar.kt` | `get`; `getInt`; `setInt`; `setChar`; `inc`; `dec`; `addTo`; `copy`; `isUpper`; `sum`; `CharBox#plus(I)I`; `CharBox#store(I)V` | test/cast: 18,19 |
| `tests/fixtures/kotlin/spec/FieldInt.kt` | `get`; `set`; `setGet`; `inc`; `addTo`; `copy`; `sum`; `swap`; `wrap`; `IntBox#twice()I`; `IntBox#reset()V`; `IntBox#addGet(I)I` | test/cast: 19 |
| `tests/fixtures/kotlin/spec/FieldNestedObject.kt` | `readNested`; `writeNested`; `bump`; `replaceInner`; `moveThenWrite`; `build`; `sumBoth`; `Outer#<init>()V`; `Outer#<init>(I)V`; `Outer#depth()I` | test/cast: 16 |
| `tests/fixtures/kotlin/spec/FieldShort.kt` | `get`; `getInt`; `setInt`; `setShort`; `inc`; `addTo`; `negate`; `copy`; `isNegative`; `unsigned`; `sum`; `ShortBox#plus(I)I`; `ShortBox#store(I)V` | test/cast: 19,20 |
| `tests/fixtures/kotlin/spec/ImmutableValue.kt` | `add`; `identity`; `swapXY`; `pick`; `sum`; `mkSeg`; `flip`; `span`; `retag`; `Point#<init>(II)V`; `Point#withX(I)Lspec/Point;`; `Point#plus(Lspec/Point;)Lspec/Point;`; `Seg#<init>(Lspec/Point;Lspec/Point;)V`; `Tag#<init>(JZBCS)V` | test/cast: 17,18,21 |
| `tests/fixtures/kotlin/spec/IntBitwise.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/IntDivRem.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/JdkArraysCopyOf.kt` | `growI`; `growJ`; `growB`; `growS`; `growC`; `growZ`; `lengthOf`; `growThenSet`; `independent`; `rowCopy`; `copyEqual`; `copyEmpty`; `copyNegative`; `copyMinInt` | test/cast: 37 |
| `tests/fixtures/kotlin/spec/JdkIntBitCount.kt` | whole-file/probe (no `method:` selector) | test/cast: 11,16,18 |
| `tests/fixtures/kotlin/spec/JdkIntNlz.kt` | whole-file/probe (no `method:` selector) | test/cast: 11,17,19 |
| `tests/fixtures/kotlin/spec/JdkIntNtz.kt` | whole-file/probe (no `method:` selector) | test/cast: 11,16,18 |
| `tests/fixtures/kotlin/spec/JdkIntRotate.kt` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/kotlin/spec/JdkLongBitCount.kt` | whole-file/probe (no `method:` selector) | test/cast: 11,16,18 |
| `tests/fixtures/kotlin/spec/JdkLongNlz.kt` | whole-file/probe (no `method:` selector) | test/cast: 11,17,19 |
| `tests/fixtures/kotlin/spec/JdkLongNtz.kt` | whole-file/probe (no `method:` selector) | test/cast: 11,16,18 |
| `tests/fixtures/kotlin/spec/JdkLongRotate.kt` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/kotlin/spec/JdkMathAbs.kt` | whole-file/probe (no `method:` selector) | test/cast: 11,12,17,19 |
| `tests/fixtures/kotlin/spec/JdkUnlisted.kt` | `sum`; `hashInt`; `hashBool`; `hashLong`; `strictAbs`; `absExact`; `signum`; `compare`; `reverse`; `highestBit`; `integerMax`; `floorMod`; `mulHigh`; `copyRange`; `equalArrays` | test/cast: 8,12,16,20,24,28,32,36,40,44,48,52,56 |
| `tests/fixtures/kotlin/spec/KtIntrinsicsCheckNotNull.kt` | `bangIndex`; `bangSize`; `bangStore`; `bangTwice`; `bangLong`; `bangByte`; `bangRow`; `bangLocal`; `copyOfCall` | test/cast: 25,29,36 |
| `tests/fixtures/kotlin/spec/KtIntrinsicsNoop.kt` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/kotlin/spec/KtStaticCompanion.kt` | `KtStaticCompanionKt#at(I)I`; `KtStaticCompanionKt#size()I` | test/cast: 10 |
| `tests/fixtures/kotlin/spec/KtStaticObject.kt` | `KtStaticObjectKt#at(I)I`; `KtStaticObjectKt#size()I` | test/cast: 10 |
| `tests/fixtures/kotlin/spec/LookupSwitch.kt` | `sparse`; `viaShift`; `unsortedScaled`; `twoKeys`; `viaBreak`; `negKeysScaled` | library/default arm: 24,31,40,48,55,64 |
| `tests/fixtures/kotlin/spec/NamesOverloadClass.kt` | `size(Lspec/Box;)I`; `size(Lspec/Cell;)I`; `size(Lspec/Box;Lspec/Cell;)I`; `size(Lspec/Cell;Lspec/Box;)I`; `touch(Lspec/Box;)V`; `touch(Lspec/Cell;)V`; `make(I)Lspec/Box;`; `make(II)Lspec/Cell;`; `callAll`; `Box#<init>()V`; `Box#<init>(I)V`; `Box#<init>(Lspec/Box;)V`; `Box#<init>(Lspec/Cell;)V`; `Box#add(I)I`; `Box#add(Lspec/Cell;)I`; `Box#add(J)J`; `Cell#<init>(II)V` | test/cast: 14,15,18,21,23,24 |
| `tests/fixtures/kotlin/spec/ObjNewGet.kt` | `roundTrip`; `make`; `viaParam`; `twoObjects`; `Item#get()I`; `Item#<init>(I)V` | test/cast: 13 |
| `tests/fixtures/kotlin/spec/StaticClinitThrows.kt` | whole-file/probe (no `method:` selector) | test/cast: 15 |
| `tests/fixtures/kotlin/spec/StaticNestedClass.kt` | `StaticNestedClassKt#viaNested`; `StaticNestedClassKt#make`; `StaticNestedClassKt#bump`; `StaticNestedClassKt#viaDeep`; `StaticNestedClass$Cell#<init>(I)V`; `StaticNestedClass$Cell#get()I`; `StaticNestedClass$Mid$Leaf#<init>(I)V`; `StaticNestedClass$Mid$Leaf#get()I` | test/cast: 12,14 |
| `tests/fixtures/kotlin/spec/StaticTableBound.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/StaticTableLinksOther.kt` | `at(I)I` | test/cast: 10 |
| `tests/fixtures/kotlin/spec/StaticTableScalar.kt` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/kotlin/spec/StaticTableSharedRow.kt` | `soloAt(I)I`; `distinctAt(II)I`; `gridAt(II)I`; `aAt(I)I`; `bAt(I)I` | test/cast: 9,10,11,15,19 |
| `tests/fixtures/kotlin/spec/SwitchDefaultOnly.kt` | whole-file/probe (no `method:` selector) | library/default arm: 16,19,22,25 |
| `tests/fixtures/kotlin/spec/SwitchNegKeys.kt` | `negLow`; `negOnly`; `crossZero`; `extremes`; `minMaxOnly`; `negSparseShift` | library/default arm: 22,31,37,43,51,56 |
| `tests/fixtures/kotlin/spec/SwitchOnNarrow.kt` | whole-file/probe (no `method:` selector) | library/default arm: 14,24,34,44,55 |
| `tests/fixtures/kotlin/spec/TableSwitch.kt` | `dense`; `denseWide`; `viaBreak`; `grouped`; `offset`; `holes`; `longSelector`; `afterSwitch` | library/default arm: 29,37,47,56,62,70,78,87 |
| `tests/fixtures/kotlin/spec/ThrowAppExn.kt` | whole-file/probe (no `method:` selector) | exception-record regression: 3 |
| `tests/fixtures/kotlin/spec/ThrowConditional.kt` | `checkedStore`; `divide`; `clamp`; `scan`; `Counter#add(I)V`; `Counter#addChecked(I)I` | test/cast: 12,13 |
| `tests/fixtures/kotlin/spec/ThrowFresh.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/ThrowNameGrammar.kt` | `dollar`; `underscore`; `nested`; `conditional`; `unicode`; `unicodeMessage`; `unicodeGuard` | test/cast: 31 |
| `tests/fixtures/kotlin/spec/UnsupClassLiteral.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/spec/UnsupDoubleArith.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/UnsupDoubleArray.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/spec/UnsupEnum.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/spec/UnsupFloatArith.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/spec/UnsupFloatCmp.kt` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/kotlin/spec/UnsupFloatParam.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/spec/UnsupInterfaceMulti.kt` | `Square#<init>(I)V`; `Square#size()I`; `Tri#<init>(II)V`; `Tri#size()I`; `callSized` | dispatch: 14,16,20,21; test/cast: 8,10 |
| `tests/fixtures/kotlin/spec/UnsupLambda.kt` | `addOne`; `capture`; `twoArgs` | dispatch: 19; test/cast: 20 |
| `tests/fixtures/kotlin/spec/UnsupMethodRef.kt` | `viaAbs`; `viaSum` | dispatch: 18; test/cast: 18 |
| `tests/fixtures/kotlin/spec/UnsupPartialMulti.kt` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/kotlin/spec/UnsupReflection.kt` | `byName`; `literalName`; `classNameOf` | test/cast: 17 |
| `tests/fixtures/kotlin/spec/UnsupStringConcat.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/spec/UnsupStringOps.kt` | `len`; `at`; `same` | test/cast: 11,17,18 |
| `tests/fixtures/kotlin/spec/UnsupStringSwitch.kt` | whole-file/probe (no `method:` selector) | library/default arm: 16 |
| `tests/fixtures/kotlin/spec/UnsupTryCatch.kt` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/kotlin/spec/UnsupTryFinally.kt` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/kotlin/tricky/AlgoPopCount.kt` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/kotlin/tricky/ArrEnhancedFor.kt` | `sum`; `sumLong`; `sumBytes`; `sumUnsignedBytes`; `sumChars`; `sumShorts`; `countTrue`; `max`; `firstNegative`; `sumUntil`; `sumNonNegative`; `noWrite`; `dot`; `sumRows`; `countEmptyRows`; `zeroFirst` | test/cast: 39,40,42 |
| `tests/fixtures/kotlin/tricky/ArrIndexIncrement.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/tricky/ArrPrefixSum.kt` | `prefix`; `prefixLong`; `prefixBytes`; `prefixShorts`; `prefixChars`; `suffix`; `difference`; `prefixExclusive`; `prefixInto`; `prefixRows` | test/cast: 27,28 |
| `tests/fixtures/kotlin/tricky/KtInlineFun.kt` | `twice`; `mixBits`; `widenSum`; `callTwice`; `callMix`; `callWiden`; `inlineInArgument`; `shadowedNames`; `nestedTwice` | test/cast: 30 |
| `tests/fixtures/kotlin/tricky/KtRepeat.kt` | `sumRepeat`; `countTo`; `indexUsed`; `nestedRepeat`; `longAcc` | test/cast: 41 |
| `tests/fixtures/kotlin/tricky/KtStep.kt` | `stepToLast`; `stepDown`; `stepClosed`; `stepThree`; `stepLong` | test/cast: 25 |
| `tests/fixtures/kotlin/tricky/KtStepUntil.kt` | `untilStepSum`; `untilStepLong`; `untilStepHigh`; `untilStepFrom`; `manualUntil`; `manualHigh`; `manualFrom` | emitted form: 1; test/cast: 8,13,18,23,50,51,52 |
| `tests/fixtures/kotlin/tricky/KtStepVariable.kt` | `variableUp`; `variableDown`; `variableLong`; `variableUntil`; `manualUp`; `manualDown` | emitted form: 1; test/cast: 8,13,18,23,44 |
| `tests/fixtures/kotlin/tricky/KtWhenElse.kt` | `pick`; `pickLong`; `nested`; `asArgument`; `returnedInBranch` | library/default arm: 19,24,29,30,38,45 |
| `tests/fixtures/kotlin/tricky/KtWhenInt.kt` | `classify`; `nameOf`; `daysIn`; `scale`; `longKey`; `sparseKey`; `negKey`; `whenInLoop` | library/default arm: 25,34,42,49,58,65,73,83 |
| `tests/fixtures/kotlin/tricky/KtWhenManyRanges.kt` | `bucket26`; `bucket40`; `bucketLong30`; `mixedMany` | library/default arm: 21,51,95,130 |
| `tests/fixtures/kotlin/tricky/KtWhenRanges.kt` | `bucket`; `grade`; `inOut`; `mixedBranches`; `longRange`; `atEnds`; `subjectUsed` | library/default arm: 23,37,43,51,59,65 |
| `tests/fixtures/kotlin/tricky/NestedLoopsTwoBreaks.kt` | `twoBreaksFor`; `twoBreaksWhile`; `threeLevels`; `twoInts`; `twoIntsParam`; `twoLongs`; `twoLongsParam`; `switchThenRead`; `whileSwitchThenRead` | library/default arm: 121,136 |
| `tests/fixtures/kotlin/tricky/ObjectMethodCalls.kt` | `len`; `at`; `put`; `push`; `total`; `pushPair`; `scaleAll`; `sumFrom`; `addInto`; `addToCount`; `countOwn`; `selfAdd`; `raw`; `viaRaw` | dispatch: 9,13,17,21,25,29,33,37,50 |
| `tests/fixtures/kotlin/tricky/RecursionDepthCounter.kt` | `countdown(III)I`; `halvings(II)I`; `limited(II)I`; `start(II)I` | test/cast: 9,11,12,14 |
| `tests/fixtures/kotlin/tricky/RecursionFibBounded.kt` | `fib(I)I`; `fibFuel(II)I`; `fibAcc(IJJ)J`; `fibLong(I)J` | test/cast: 9,11,13,15 |
| `tests/fixtures/kotlin/tricky/RecursionGcd.kt` | `gcd(II)I`; `gcdLong(JJ)J`; `gcdAbs(II)I`; `lcm(II)I` | test/cast: 9,10,11,12 |
| `tests/fixtures/kotlin/tricky/RecursionMutualParity.kt` | `isEven(I)Z`; `isOdd(I)Z`; `cycle0(I)I`; `cycle1(I)I`; `cycle2(I)I` | test/cast: 9,11,13,15,17 |
| `tests/fixtures/kotlin/tricky/RecursionOverflowFact.kt` | `factInt(I)I`; `factLong(I)J`; `factLongArg(J)J`; `factSat(I)I` | test/cast: 9,11,13,15 |
| `tests/fixtures/kotlin/tricky/SwitchBreakInLoop.kt` | `loopSwitch`; `whileSwitch`; `breakLoopFromSwitch`; `fixedLoop`; `plainBreakLeavesLoop` | library/default arm: 29,46,57,72,83 |
| `tests/fixtures/kotlin/tricky/SwitchContinueInLoop.kt` | `skipCases`; `whileContinue`; `doWhileContinue`; `continueOuter` | library/default arm: 24,38,52,68 |
| `tests/fixtures/kotlin/tricky/SwitchDense.kt` | `dense`; `denseAssign`; `denseHoles`; `denseNegative`; `denseNoDefault`; `denseLong`; `denseAtMin`; `denseAtMax` | library/default arm: 31,41,52,62,73,83,91,99; test/cast: 80 |
| `tests/fixtures/kotlin/tricky/SwitchNested.kt` | `nestedReturn`; `nestedAssign`; `denseInSparse` | library/default arm: 22,23,35,37,45,60,62 |
| `tests/fixtures/kotlin/tricky/SwitchSparse.kt` | `sparse`; `sparseExtremes`; `sparseSingle`; `sparseShifted`; `sparseSum` | library/default arm: 25,34,44,50,61 |
| `tests/fixtures/kotlin/tricky/TernaryBoolean.kt` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/kotlin/tricky/TernaryInt.kt` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/kotlin/tricky/TernaryLong.kt` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/kotlin/tricky/TrickyCompoundLongInt.kt` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/public/jpf-regression/ExDarkoFalse/ExDarkoFalse.java` | `entry(III)V`; `unboxed(II)V`; `boxed(II)V`; `customBoxed(II)V` | emitted form: 1; test/cast: 6,10,14,18,36,95,98 |
| `tests/fixtures/public/jpf-regression/ExDarkoFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 34 |
| `tests/fixtures/public/jpf-regression/ExDarkoTrue/ExDarkoTrue.java` | `entry(II)V`; `unboxed(II)V`; `boxed(II)V`; `customBoxed(II)V` | emitted form: 1; test/cast: 6,10,14,18,36,99,102 |
| `tests/fixtures/public/jpf-regression/ExDarkoTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExExceptionFalse/ExExceptionFalse.java` | `zero()I`; `test(I)I`; `entry(I)V` | test/cast: 9,13,31 |
| `tests/fixtures/public/jpf-regression/ExExceptionFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExExceptionTrue/ExExceptionTrue.java` | `zero()I`; `test(I)I`; `entry(Z)V` | test/cast: 9,13,31 |
| `tests/fixtures/public/jpf-regression/ExExceptionTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExGenSymExeFalse/ExGenSymExeFalse.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExGenSymExeFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExGenSymExeTrue/ExGenSymExeTrue.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExGenSymExeTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExLazyFalse/ExLazyFalse.java` | `test(Ljpf_regression/ExLazyFalse;I)V`; `entry(I)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExLazyFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExLazyTrue/ExLazyTrue.java` | `test(Ljpf_regression/ExLazyTrue;I)V`; `entry(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExLazyTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExMITFalse/ExMITFalse.java` | `entry(I)V`; `foo(I)I`; `boo(F)I` | test/cast: 6,10,14,32 |
| `tests/fixtures/public/jpf-regression/ExMITFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExMITTrue/ExMITTrue.java` | `entry(I)V`; `foo(I)I`; `boo(F)I` | test/cast: 6,10,14,32 |
| `tests/fixtures/public/jpf-regression/ExMITTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe10False/ExSymExe10False.java` | `entry(I)V`; `test(II)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe10False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe10True/ExSymExe10True.java` | `entry(I)V`; `test(II)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe10True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe11False/ExSymExe11False.java` | `entry(I)V`; `test(II)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe11False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe11True/ExSymExe11True.java` | `entry(I)V`; `test(II)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe11True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe12False/ExSymExe12False.java` | `entry(I)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe12False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe12True/ExSymExe12True.java` | `entry(S)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe12True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe13False/ExSymExe13False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe13False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe13True/ExSymExe13True.java` | `entry(I)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe13True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe14False/ExSymExe14False.java` | `entry(I)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe14False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe14True/ExSymExe14True.java` | `entry(S)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe14True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe15False/ExSymExe15False.java` | `entry(I)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe15False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe15True/ExSymExe15True.java` | `entry(S)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe15True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe16False/ExSymExe16False.java` | `entry()V`; `test(II)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe16False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe16True/ExSymExe16True.java` | `entry()V`; `test(II)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe16True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe17False/ExSymExe17False.java` | `entry()V`; `test(II)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe17False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe17True/ExSymExe17True.java` | `entry()V`; `test(II)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe17True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe18False/ExSymExe18False.java` | `entry(I)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe18False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe18True/ExSymExe18True.java` | `entry()V`; `test(III)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe18True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe19False/ExSymExe19False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe19False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe19True/ExSymExe19True.java` | `entry(I)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe19True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe1False/ExSymExe1False.java` | `entry(II)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe1False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe1True/ExSymExe1True.java` | `entry()V`; `test(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe1True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe20False/ExSymExe20False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe20False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe20True/ExSymExe20True.java` | `entry()V`; `test(III)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe20True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe21False/ExSymExe21False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe21False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe21True/ExSymExe21True.java` | `entry()V`; `test(III)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe21True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe25False/ExSymExe25False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe25False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe25True/ExSymExe25True.java` | `entry()V`; `test(III)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe25True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe26False/ExSymExe26False.java` | `entry(I)V`; `test(III)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe26False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe26True/ExSymExe26True.java` | `entry()V`; `test(III)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe26True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe27False/ExSymExe27False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe27False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe27True/ExSymExe27True.java` | `entry()V`; `test(III)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe27True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe28False/ExSymExe28False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe28False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe28True/ExSymExe28True.java` | `entry()V`; `test(III)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe28True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe29False/ExSymExe29False.java` | `entry(II)V`; `test(III)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe29False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe29True/ExSymExe29True.java` | `entry()V`; `test(III)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe29True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe2False/ExSymExe2False.java` | `entry(II)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe2False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe2True/ExSymExe2True.java` | `entry()V`; `test(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe2True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe3False/ExSymExe3False.java` | `entry(II)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe3False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe3True/ExSymExe3True.java` | `entry()V`; `test(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe3True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe4False/ExSymExe4False.java` | `entry(II)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe4False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe4True/ExSymExe4True.java` | `entry()V`; `test(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe4True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe5False/ExSymExe5False.java` | `entry(II)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe5False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe5True/ExSymExe5True.java` | `entry()V`; `test(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe5True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe6False/ExSymExe6False.java` | `entry(II)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe6False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe6True/ExSymExe6True.java` | `entry()V`; `test(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe6True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe7False/ExSymExe7False.java` | `entry(I)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe7False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe7True/ExSymExe7True.java` | `entry(I)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe7True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExe8False/ExSymExe8False.java` | `entry(II)V`; `test(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe8False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExe8True/ExSymExe8True.java` | `entry()V`; `test(II)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExe8True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe9False/ExSymExe9False.java` | `entry()V`; `test(II)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe9False/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExe9True/ExSymExe9True.java` | `entry()V`; `test(II)V` | test/cast: 11,29 |
| `tests/fixtures/public/jpf-regression/ExSymExe9True/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeArraysFalse/ExSymExeArraysFalse.java` | `entry()V`; `test(I)V` | test/cast: 11,30 |
| `tests/fixtures/public/jpf-regression/ExSymExeArraysFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeArraysTrue/ExSymExeArraysTrue.java` | `entry()V`; `test(I)V` | test/cast: 11,30 |
| `tests/fixtures/public/jpf-regression/ExSymExeArraysTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeBoolFalse/ExSymExeBoolFalse.java` | `entry()V`; `test(ZI)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeBoolFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeBoolTrue/ExSymExeBoolTrue.java` | `entry()V`; `test(ZI)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeBoolTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeComplexMathFalse/ExSymExeComplexMathFalse.java` | `entry()V`; `test2(D)V`; `test1(DDDIIIDD)V`; `angleXY_(DD)V` | test/cast: 11,15,19,37 |
| `tests/fixtures/public/jpf-regression/ExSymExeComplexMathFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeComplexMathTrue/ExSymExeComplexMathTrue.java` | `entry()V`; `test2(D)V`; `test1(DDDIIIDD)V`; `angleXY_(DD)V` | test/cast: 11,15,19,37 |
| `tests/fixtures/public/jpf-regression/ExSymExeComplexMathTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2IFalse/ExSymExeD2IFalse.java` | `entry()V`; `test(D)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2IFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2ITrue/ExSymExeD2ITrue.java` | `entry(D)V`; `test(D)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2ITrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2LFalse/ExSymExeD2LFalse.java` | `entry(D)V`; `test(D)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2LFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2LTrue/ExSymExeD2LTrue.java` | `entry(D)V`; `test(D)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeD2LTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2IFalse/ExSymExeF2IFalse.java` | `entry()V`; `test(F)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2IFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2ITrue/ExSymExeF2ITrue.java` | `entry(F)V`; `test(F)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2ITrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2LFalse/ExSymExeF2LFalse.java` | `entry(F)V`; `test(F)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2LFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2LTrue/ExSymExeF2LTrue.java` | `entry(F)V`; `test(F)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeF2LTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeFNEGFalse/ExSymExeFNEGFalse.java` | `entry(F)V`; `test(F)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeFNEGFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeFNEGTrue/ExSymExeFNEGTrue.java` | `entry(F)V`; `test(F)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeFNEGTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeFalse/ExSymExeFalse.java` | `entry()V`; `testa(I[Z)V`; `test5(DD)V`; `test3(DD)V`; `test4(II)I`; `test1(IZ)V`; `test(II)V`; `test2(II)V` | test/cast: 15,19,23,27,31,35,53 |
| `tests/fixtures/public/jpf-regression/ExSymExeFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeGetStaticFalse/ExSymExeGetStaticFalse.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExSymExeGetStaticFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeGetStaticTrue/ExSymExeGetStaticTrue.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExSymExeGetStaticTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2DFalse/ExSymExeI2DFalse.java` | `entry(I)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2DFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2DTrue/ExSymExeI2DTrue.java` | `entry(I)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2DTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2FFalse/ExSymExeI2FFalse.java` | `entry()V`; `test(I)V` | test/cast: 10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2FFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2FTrue/ExSymExeI2FTrue.java` | `entry(Z)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeI2FTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeLCMPFalse/ExSymExeLCMPFalse.java` | `entry(J)V`; `test(JJ)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeLCMPFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeLCMPTrue/ExSymExeLCMPTrue.java` | `entry(I)V`; `test(JJ)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeLCMPTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeLongBytecodesFalse/ExSymExeLongBytecodesFalse.java` | `entry(J)V`; `test(JJ)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeLongBytecodesFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeLongBytecodesTrue/ExSymExeLongBytecodesTrue.java` | `entry(I)V`; `test(JJ)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeLongBytecodesTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeResearchFalse/ExSymExeResearchFalse.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExSymExeResearchFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeResearchTrue/ExSymExeResearchTrue.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExSymExeResearchTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeSimpleFalse/ExSymExeSimpleFalse.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExSymExeSimpleFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeSimpleTrue/ExSymExeSimpleTrue.java` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/public/jpf-regression/ExSymExeSimpleTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeSuzetteFalse/ExSymExeSuzetteFalse.java` | `test(II)V`; `method_a(II)I`; `method_b(I)I`; `entry(II)V` | test/cast: 6,10,13,16,34 |
| `tests/fixtures/public/jpf-regression/ExSymExeSuzetteFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/public/jpf-regression/ExSymExeSuzetteTrue/ExSymExeSuzetteTrue.java` | `test(II)V`; `method_a(II)I`; `method_b(I)I`; `entry(I)V` | test/cast: 6,10,13,16,34 |
| `tests/fixtures/public/jpf-regression/ExSymExeSuzetteTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeSwitchFalse/ExSymExeSwitchFalse.java` | `entry(I)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeSwitchFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeSwitchTrue/ExSymExeSwitchTrue.java` | `entry(I)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeSwitchTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestAssignmentsFalse/ExSymExeTestAssignmentsFalse.java` | `entry(I)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestAssignmentsFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestAssignmentsTrue/ExSymExeTestAssignmentsTrue.java` | `entry(I)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestAssignmentsTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestClassFieldsFalse/ExSymExeTestClassFieldsFalse.java` | `entry(I)V`; `test(I)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestClassFieldsFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestClassFieldsTrue/ExSymExeTestClassFieldsTrue.java` | `entry(I)V`; `test()V` | test/cast: 6,28 |
| `tests/fixtures/public/jpf-regression/ExSymExeTestClassFieldsTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/ExSymExeTrue/ExSymExeTrue.java` | `entry()V`; `testa(I[Z)V`; `test5(DD)V`; `test3(DD)V`; `test4(II)I`; `test1(IZ)V`; `test(II)V`; `test2(II)V` | test/cast: 15,19,23,27,31,35,53 |
| `tests/fixtures/public/jpf-regression/ExSymExeTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/public/jpf-regression/TestLazyFalse/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/TestLazyFalse/TestLazyFalse.java` | `entry(I)V`; `f(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/public/jpf-regression/TestLazyTrue/SOURCE.md` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/public/jpf-regression/TestLazyTrue/TestLazyTrue.java` | `entry(I)V`; `f(II)V` | test/cast: 6,10,28 |
| `tests/fixtures/regression/C1-host-sup/daemon-leader-first-seen-dead.sh` | whole-file/probe (no `method:` selector) | test/cast: 29 |
| `tests/fixtures/review/C1-S2-f2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 9 |
| `tests/fixtures/review/C1-S2-f2/captured/base.diff.txt` | whole-file/probe (no `method:` selector) | test/cast: 3,4,5,6,7,8,9,10 |
| `tests/fixtures/review/C1-S2-f2/captured/fresh.diff.txt` | whole-file/probe (no `method:` selector) | test/cast: 3,4,5,6,7,8,9,10 |
| `tests/fixtures/review/C1-S2-f2/captured/sel.diff.txt` | whole-file/probe (no `method:` selector) | test/cast: 3,4,5,6,7,8,9,10 |
| `tests/fixtures/review/C1-S2-f2/tools/attacks.sh` | whole-file/probe (no `method:` selector) | test/cast: 27,34,47,54,80,88,93,107,113,119,122,123,124,125,126,127,140,167,170,171,184,186,188,194,195,196,240,285,299,300,309,370,372,373,374,377,378,379,380,386,392,428,429,455 |
| `tests/fixtures/review/C1-S2-f2/tools/plants.sh` | whole-file/probe (no `method:` selector) | test/cast: 38 |
| `tests/fixtures/review/C1-S2-f2/tools/render.sh` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/review/M0-T4/D1Edge.java` | whole-file/probe (no `method:` selector) | library/default arm: 54; test/cast: 18 |
| `tests/fixtures/review/M0-T5/README.md` | whole-file/probe (no `method:` selector) | test/cast: 20 |
| `tests/fixtures/review/M0-T6/README.md` | whole-file/probe (no `method:` selector) | test/cast: 43 |
| `tests/fixtures/review/M0-T6/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 71 |
| `tests/fixtures/review/M1-S1/Mixed.java` | `add(II)I`; `scaled(JI)J`; `viaHelper(I)I`; `inst(I)I` | test/cast: 8,9,10,14 |
| `tests/fixtures/review/M1-S1/README.md` | whole-file/probe (no `method:` selector) | dispatch: 60; exception-record regression: 76; test/cast: 41,58,59,67,69,77,99,100,103,134 |
| `tests/fixtures/review/M1-S1/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 95,109,134 |
| `tests/fixtures/review/M1-S1/tools/Goldens.java` | whole-file/probe (no `method:` selector) | dispatch: 105,182,195,199; test/cast: 60,84,89,93,100,104,105,113,118,127,131,133,139,140,146,150,152,155,156,188,193,194,214,226,231,243,245,247,249,274,332,342,383,395,406,488,543,593,605 |
| `tests/fixtures/review/M1-S1/tools/Reemit.java` | whole-file/probe (no `method:` selector) | test/cast: 51,56,70,82,96,100,101,104,108,109,112,113,115,119,126,130,168,189,221,257,268,269,288,289,306,312,319,326,327,353,381,383,390,391,394,409,412,430,446,453,458,459,460,491,507,510,524,548,565,595,603,626,638,648,657,658,789,790,792,816,824,829,830,836,840,848,860,915,917,921,928,951,955,957,958,964,970 |
| `tests/fixtures/review/M1-S1/tools/Relift.java` | whole-file/probe (no `method:` selector) | dispatch: 309; hierarchy/nest: 52,584; test/cast: 65,152,227,228,229,257,264,280,281,282,312,327,366,367,410,424,625,627,631 |
| `tests/fixtures/review/M1-S1/tools/Statics5.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 121,122,123; test/cast: 29,30,77,165,218,296,297,316,317,458,497 |
| `tests/fixtures/review/M1-S1/tools/m4/ObjectsBlocks.java` | whole-file/probe (no `method:` selector) | test/cast: 16,37,74,87,88,96,97,112,123,131 |
| `tests/fixtures/review/M1-S2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 22 |
| `tests/fixtures/review/M1-T1a/Consts.java` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/review/M1-T1a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 36,49,56,58,74 |
| `tests/fixtures/review/M1-T1a/Refuse.java` | `arrays([I[I)I`; `fl(I)I`; `floats(FF)I`; `inst(Lreview/Refuse;)I`; `mixedRefuse([I)D`; `nb(Z)I`; `str(I)Ljava/lang/String;`; `sync(II)I`; `tryDiv(II)I`; `v()V` | test/cast: 10,14,27,31,36,40 |
| `tests/fixtures/review/M1-T1a/expected/Bools.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 15,31,52 |
| `tests/fixtures/review/M1-T1a/expected/Consts.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,17 |
| `tests/fixtures/review/M1-T1a/expected/Fresh.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,24,40,58,74,88,106,125,145,164,182,200,218,238,257,272,289,306,321 |
| `tests/fixtures/review/M1-T1a/expected/Iinc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M1-T1a/expected/Names.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,21,38 |
| `tests/fixtures/review/M1-T1a/expected/Refuse.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 12,22,46,54,63,70 |
| `tests/fixtures/review/M1-T1a/expected/Slots.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,23 |
| `tests/fixtures/review/M1-T1a/expected/Sort.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 25,37,50,63 |
| `tests/fixtures/review/M1-T1a/narrow/ZI.java` | whole-file/probe (no `method:` selector) | test/cast: 4,5,6 |
| `tests/fixtures/review/M1-T1a/narrow/ZZ.java` | whole-file/probe (no `method:` selector) | test/cast: 5,7 |
| `tests/fixtures/review/M1-T1a/narrow/expected.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2 |
| `tests/fixtures/review/M1-T1a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 52,54,55 |
| `tests/fixtures/review/M1-T1a/tools/Canon.java` | whole-file/probe (no `method:` selector) | dispatch: 712,715; test/cast: 42,95,144,151,153,203,205,237,260,294,325,326,351,362,364,365,416,424,425,428,441,442,444,450,454,455,456,457,458,464,466,476,478,481,560,561,562,571,572,586,592,711,730,735,737,738,759,760,762,802,808,829,847,848,855,856,867,870,882,901,915,963,974,975,976,981,992,993,998 |
| `tests/fixtures/review/M1-T1a/tools/Oracle.java` | whole-file/probe (no `method:` selector) | test/cast: 12,14 |
| `tests/fixtures/review/M1-T1a/tools/Patch.java` | whole-file/probe (no `method:` selector) | test/cast: 10 |
| `tests/fixtures/review/M1-T1d/README.md` | whole-file/probe (no `method:` selector) | test/cast: 27,29 |
| `tests/fixtures/review/M1-T1d/expected/Deep.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,22,37,52,69,84,99,116,128,143,161,179,195,212,224 |
| `tests/fixtures/review/M1-T1d/expected/DeepDiv.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,24,41,58,80,100,118,137 |
| `tests/fixtures/review/M1-T1d/reads` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M1-T1d/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/review/M1-T1d/tools/Depth.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 22,29; test/cast: 44,45,46,47,73,74,75,76,77,84,85,86,120,158,161,165,168,172,176,180,184,186,188,192,195,197,202,205,206,208,215,220,231,235,239,246,252,257,263,267,271,282,283,286,328,338,353 |
| `tests/fixtures/review/M1-T2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 28,49,52,61,62 |
| `tests/fixtures/review/M1-T2/expected/Shared.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,22,44 |
| `tests/fixtures/review/M1-T2/tools/Drive.java` | whole-file/probe (no `method:` selector) | test/cast: 165,169,170,172,177,178,179,184,185,186,192,193,194,195,200,201,206,207,208,213,214,215,220,221,222,242,243,244,248,249,250,251,256,257,258,259,260,314,315,342,392,393,523,541,549,552,557,558,561,562,565,566,567,570,572,575,576,578,579,580,582,583,586,587,590,592,594,595,596,602,603,604,605,608,610,611,615,616,617,627,628,631,632,636,639,640,653,659,662,666,668,677,679,680,682,687,692,694,696,701,708,709,710,711,712,713,714,715,716,717,718,719,720,721,722,723,724,725,726,727,728,729,730,731,733,739,748,750,751,752,754,756,757,758,760,762,763,765,767,768,770,776,777,778,779,791,800,802,806,809,815,816,822,841,842,852,894,898,906,916,929,930,952,987,991,992,1026,1037,1039,1040,1044,1045,1049,1050,1051,1052,1059,1060,1061,1062,1063,1064,1065,1066,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079,1080,1081 |
| `tests/fixtures/review/M1-T3/BoolRet.java` | whole-file/probe (no `method:` selector) | test/cast: 14,16,27,28,29,31,32,33,34,35,37,38 |
| `tests/fixtures/review/M1-T3/README.md` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/review/M1-T3/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 17,18 |
| `tests/fixtures/review/M1-T4b/Diff.java` | whole-file/probe (no `method:` selector) | test/cast: 7,101,104,109,172,173,207 |
| `tests/fixtures/review/M1-T4b/Diff.lean` | whole-file/probe (no `method:` selector) | test/cast: 15 |
| `tests/fixtures/review/M1-T4b/Stress.lean` | whole-file/probe (no `method:` selector) | test/cast: 93 |
| `tests/fixtures/review/M1-T4b/Vectors.lean` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/review/M1-T4b/cases.py` | whole-file/probe (no `method:` selector) | test/cast: 16,25,28,31,32,81,100,101,112,113,168,170,175,176,177,201,237,238 |
| `tests/fixtures/review/M1-T4b/cases.tsv` | whole-file/probe (no `method:` selector) | test/cast: 3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63,65,67,69,71,73,75,77,79,81,83,85,87,89,91,93,95,97,99,101,103,105,107,109,111,113,115,117,119,121,123,125,127,129,131,133,135,137,139,141,143,145,147,149,151,153,155,157,159,161,163,165,167,169,171,173,175,177,179,181,183,185,187,189,191,193,195,197,199,201,203,205,207,209,211,213,215,217,219,221,223,225,227,229,231,233,235,237,239,241,243,245,247,249,251,253,255,257,259,261,263,265,267,269,271,273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291,292,293,294,295,296,297,298,299,300,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,316,317,318,319,320,321,322,323,324,325,326,327,328,329,330,331,332,333,334,335,336,337,338,339,340,341,342,343,344,345,346,347,348,349,350,351,352,353,354,355,356,357,358,359,360,361,362,363,364,365,366,367,368,369,370,371,372,373,374,375,376,377,378,379,380,381,382,383,384,385,386,387,388,389,390,391,392,393,394,395,396,397,398,399,400,401,402,403,404,405,406,407,408,409,410,411,412,413,414,415,416,417,418,419,420,421,422,423,424,425,426,427,428,429,430,431,432,433,434,435,436,437,438,439,440,441,442,443,444,445,446,447,448,449,450,451,453,454,456,457,459,460,462,463,465,466,468,469,471,472,474,475,477,478,480,481,483,484,486,487,489,490,492,493,495,496,498,499,501,502,504,505,507,508,510,511,513,514,516,517,519,520,522,523,525,526,528,529,531,532,534,535,537,538,540,541,543,544,546,547,549,550,552,553,555,556,558,559,561,562,564,565,567,568,570,571,573,574,576,577,579,580,582,583,585,586,588,589,591,592,594,595,597,598,600,601,603,604,606,607,609,610,612,613,615,616,618,619,621,622,624,625,627,628,630,631,633,634,636,637,639,640,642,643,645,646,648,649,651,652,654,655,657,658,660,661,663,664,666,667,669,670,672,673,675,676,678,679,681,682,687,688,693,694,699,700,705,706,711,712,717,718,723,724,729,730,735,736,741,742,747,748,753,754,759,760,765,766,771,772,777,778,783,784,789,790,795,796,801,802,807,808,813,814,819,820,825,826,831,832,837,838,843,844,849,850,855,856,861,862,867,868,873,874,879,880,885,886,898,899,907,908,916,917,925,926,934,935,943,944,952,953,961,962,970,971,979,980,988,989,997,998,1006,1007,1015,1016,1024,1025,1033,1034,1042,1043,1051,1052,1060,1061,1069,1070,1078,1079,1087,1088,1096,1097,1105,1106,1114,1115,1123,1124,1132,1133,1141,1142,1150,1151,1159,1160,1168,1169,1177,1178,1186,1187,1195,1196,1204,1205,1213,1214,1222,1223,1231,1232,1240,1241,1249,1250,1258,1259,1267,1268,1276,1277,1285,1286,1294,1295,1303,1304,1312,1313,1321,1322,1330,1331,1339,1340,1348,1349,1357,1358,1366,1367,1375,1376,1384,1385,1393,1394,1402,1403,1411,1412,1420,1421,1429,1430,1438,1439,1447,1448,1456,1457,1465,1466,1474,1475,1483,1484,1492,1493,1501,1502,1510,1511,1519,1520,1528,1529,1537,1538,1546,1547,1555,1556,1564,1565,1573,1574,1582,1583,1591,1592,1600,1601,1609,1610,1618,1619,1627,1628,1636,1637,1645,1646,1654,1655,1663,1664,1672,1673,1681,1682,1690,1691,1699,1700,1708,1709,1717,1718,1726,1727,1735,1736,1744,1745,1753,1754,1762,1763,1771,1772,1780,1781,1789,1790,1798,1799,1807,1808,1816,1817,1825,1826,1834,1835,1843,1844,1852,1853,1861,1862,1870,1871,1879,1880,1888,1889,1897,1898,1906,1907,1915,1916,1924,1925,1933,1934,1942,1943,1951,1952,1960,1961,1969,1970,1978,1979,1987,1988,1996,1997,2005,2006,2014,2015,2023,2024,2032,2033,2041,2042,2050,2051,2059,2060,2068,2069,2077,2078,2086,2087,2095,2096,2104,2105,2113,2114,2122,2123,2131,2132,2140,2141,2149,2150,2158,2159,2167,2168,2176,2177,2185,2186,2194,2195,2203,2204,2212,2213,2221,2222,2230,2231,2239,2240,2248,2249,2257,2258,2266,2267,2275,2276,2284,2285,2293,2294,2302,2303,2311,2312,2320,2321,2329,2330,2338,2339,2347,2348,2356,2357,2365,2366,2374,2375,2383,2384,2392,2393,2401,2402,2410,2411,2419,2420,2428,2429,2437,2438,2446,2447,2455,2456,2464,2465,2473,2474,2482,2483,2491,2492,2500,2501,2509,2510,2518,2519,2527,2528,2536,2537,2545,2546,2554,2555,2563,2564,2572,2573,2581,2582,2590,2591,2599,2600,2608,2609,2617,2618,2626,2627,2635,2636,2644,2645,2653,2654,2662,2663,2671,2672,2680,2681,2689,2690,2698,2699,2707,2708,2716,2717,2725,2726,2734,2735,2743,2744,2752,2753,2761,2762,2770,2771,2779,2780,2788,2789,2797,2798,2806,2807,2815,2816,2824,2825,2833,2834,2842,2843,2851,2852,2860,2861,2869,2870,2878,2879,2887,2888,2896,2897,2898,2899,2900,2901,2902,2903,2904,2905,2906,2907,2908,2909,2910,2911,2912,2913,2914,2915,2916,2924,2925,2926,2927,2928,2929,2930,2931,2932,2933,2934,2935,2936,2937,2938,2939,2940,2941,2942,2943,2944,2945,2946,2947,2948,2949,2950,2951,2952,2953,2954,2963,2964,2965,2966,2967,2968,2969,2970,3027,3028,3029,3030,3031,3032,3033,3034,3035,3036,3037,3038,3039,3040,3041,3042,3043,3044,3045,3046,3047,3048,3049,3050,3051,3052,3053,3054,3055,3056,3057,3058,3059,3060,3061,3063,3064,3065,3067,3068,3069,3071,3072,3073,3075,3076,3077,3079,3080,3081,3083,3084,3085,3087,3088,3089,3091,3092,3093,3095,3096,3097,3099,3100,3101,3103,3104,3105,3107,3108,3109,3111,3112,3113,3115,3116,3117,3119,3120,3121,3123,3124,3125,3127,3128,3129,3131,3132,3133,3135,3136,3137,3139,3140,3141,3143,3144,3145,3147,3148,3149,3151,3152,3153,3155,3156,3157,3159,3160,3161,3163,3164,3165,3167,3168,3169,3171,3172,3173,3175,3176,3177,3179,3180,3181,3183,3184,3185,3187,3188,3189,3191,3192,3193,3195,3196,3197,3199,3200,3201,3203,3204,3205,3207,3208,3209,3451,3452,3453,3454,3455,3456,3457,3458,3459,3460,3461,3462,3463,3464,3465,3466,3467,3468,3469,3470,3471,3472,3473,3474,3475,3476,3477,3478,3479,3480,3481,3482,3483,3484,3485,3486,3487,3488,3489,3490,3491,3492,3493,3494,3495,3496,3497,3498,3499,3500,3501,3502,3503,3504,3505,3506,3507,3508,3509,3510,3511,3512,3513,3514,3515,3516,3517,3518,3519,3520,3521,3522,3523,3524,3525,3526,3527,3528,3529,3530,3531,3532,3533,3534,3535,3536,3537,3538,3539,3540,3541,3542,3543,3544,3545,3546,3547,3548,3549,3550,3551,3552,3553,3554,3555,3556 |
| `tests/fixtures/review/M1-T4b/known-diff.tsv` | whole-file/probe (no `method:` selector) | test/cast: 4,6,7,8,9,12,13,16,19,20,22,23,24,25,26,27,28,29,30,31,32,34,38,39,40,41,42,43,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,122,123,124,126 |
| `tests/fixtures/review/M1-T4b/known_diff.py` | whole-file/probe (no `method:` selector) | test/cast: 20,22,23,24,25,28,29,32,35,36,38,39,40,41,42,43,44,45,46,47,48,50,54,55,56,57,58,59,83,95 |
| `tests/fixtures/review/M1-T6/README.md` | whole-file/probe (no `method:` selector) | test/cast: 24,25,26,28,30,36,47,58,62 |
| `tests/fixtures/review/M1-T6/cases/all-refused/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 17,41 |
| `tests/fixtures/review/M1-T6/cases/bridge-capture/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 2,3 |
| `tests/fixtures/review/M1-T6/cases/bridge-capture/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,53 |
| `tests/fixtures/review/M1-T6/cases/clash/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,45 |
| `tests/fixtures/review/M1-T6/cases/clash2/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,36,67 |
| `tests/fixtures/review/M1-T6/cases/fold/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M1-T6/cases/fold/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,36 |
| `tests/fixtures/review/M1-T6/cases/good/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,57,58 |
| `tests/fixtures/review/M1-T6/cases/good/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,45,85,125,165,227,320,533,685,853,932,981,1330,1421,1486,1534,1772,1886,2061,2158,2235,2247,2287,2327,2391,2471,2536,2609,2715 |
| `tests/fixtures/review/M1-T6/cases/good/protocol` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M1-T6/cases/hyg/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 1,2 |
| `tests/fixtures/review/M1-T6/cases/hyg/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,36 |
| `tests/fixtures/review/M1-T6/cases/java-capture/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 2,3,4,5,6,7 |
| `tests/fixtures/review/M1-T6/cases/java-capture/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,53,101,160 |
| `tests/fixtures/review/M1-T6/cases/main-alone/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 2,3 |
| `tests/fixtures/review/M1-T6/cases/main-alone/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,45 |
| `tests/fixtures/review/M1-T6/cases/names2/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 5,6,7,8,9,10,11,12,13,14,15,16,17,18,19 |
| `tests/fixtures/review/M1-T6/cases/names2/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,53,112,152,192,232,272,312,352,392 |
| `tests/fixtures/review/M1-T6/cases/own-names/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26 |
| `tests/fixtures/review/M1-T6/cases/own-names/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,45,85,125,165,205,245,304,344,384,424,464,504,544,584,624,648,688,728,768,780 |
| `tests/fixtures/review/M1-T6/cases/private/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 4,5,6 |
| `tests/fixtures/review/M1-T6/cases/private/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,45 |
| `tests/fixtures/review/M1-T6/cases/punct/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31 |
| `tests/fixtures/review/M1-T6/cases/punct/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,45,85,125,165,205,245,285,325,337,377,417,457,497,537,577,617,676,716,756,796,836,876,916,956,996 |
| `tests/fixtures/review/M1-T6/cases/registry-reserved/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 7,8,9,10 |
| `tests/fixtures/review/M1-T6/cases/registry-reserved/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,45,85,125 |
| `tests/fixtures/review/M1-T6/cases/reserved/calls.tsv` | whole-file/probe (no `method:` selector) | test/cast: 1,2 |
| `tests/fixtures/review/M1-T6/cases/reserved/doc.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,36 |
| `tests/fixtures/review/M1-T6/tools/Driver.java` | whole-file/probe (no `method:` selector) | test/cast: 103,132,148,225,267 |
| `tests/fixtures/review/M2-S1/EcjShapes.java` | whole-file/probe (no `method:` selector) | test/cast: 39 |
| `tests/fixtures/review/M2-S1/README.md` | whole-file/probe (no `method:` selector) | test/cast: 15 |
| `tests/fixtures/review/M2-S1/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 13,43 |
| `tests/fixtures/review/M2-S1/tools/Live.java` | whole-file/probe (no `method:` selector) | test/cast: 18,19 |
| `tests/fixtures/review/M2-T1a/Calls2.java` | `g(I)I`; `h(I)I`; `lg(J)J`; `isPos(I)Z`; `two(II)I`; `zp(Z)I`; `argOrder(II)I`; `argStore(I)I`; `dropLong(J)I`; `boolCallee(I)I`; `inCondition(I)I`; `asSelector(I)I`; `rec(I)I`; `parity(I)Z`; `coparity(I)Z`; `viaJdk(I)I`; `viaVia(I)I`; `useZ(I)I`; `zArgJdk(I)I`; `fl(I)I`; `callsFloat(I)I`; `cyc1(I)I`; `cyc2(I)I` | test/cast: 8,9,10,11,12,13,14,15,16,17,18,20,21,23,25,27,31,35,39,43,47,51,55,67 |
| `tests/fixtures/review/M2-T1a/Divs.java` | `id(I)I`; `inCond(II)I`; `loopDivisorChanges(III)I`; `inSelector(II)I`; `inArgs(II)I`; `bothArms(II)I`; `guardedAnd(II)I`; `longDiv(JJI)J`; `divInLoopCond(II)I`; `remAfterBreak(II)I` | test/cast: 8,9,10,12,13,14,15,16,17,19 |
| `tests/fixtures/review/M2-T1a/EcjLoop.asm` | `ecjWhile(I)I`; `headerFirst(I)I`; `zHeader(ZI)Z`; `bottomTest(I)I`; `twoBackEdges(I)I` | test/cast: 8,10,12,14,16,23,28,47,55,67,82 |
| `tests/fixtures/review/M2-T1a/Guards.java` | `guards(I)I`; `elseReturn(I)I`; `thenBigger(II)I`; `nestedElseIf(I)I`; `emptyThen(I)I`; `bothEmpty(I)I`; `breakInThen(I)I`; `continueInElse(I)I`; `equalSizes(I)I` | test/cast: 8,9,10,11,12,13,14,16,18 |
| `tests/fixtures/review/M2-T1a/LoadBeforeStore.asm` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/review/M2-T1a/Loops2.java` | `threeExits(I)I`; `labeled(II)I`; `doWhileInFor(I)I`; `whileTrueReturn(I)I`; `bodyIsIf(I)I`; `breakOuterAfterInner(I)I`; `longCounter(J)I`; `switchContinue(I)I`; `continueOuterFromDo(II)I` | test/cast: 8,10,12,14,16,18,20,22,24 |
| `tests/fixtures/review/M2-T1a/Outlines.java` | `deepThen(I)I`; `bothArms(II)I`; `deepLoop(I)I`; `deepSwitch(II)I`; `exactly32(I)I`; `breakThroughOutline(I)I` | test/cast: 8,9,10,12,13,14 |
| `tests/fixtures/review/M2-T1a/Pop2AfterIntCall.asm` | whole-file/probe (no `method:` selector) | test/cast: 11,14,17,23,29,32,37,39,45,47,54,56 |
| `tests/fixtures/review/M2-T1a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 20,65,90,94 |
| `tests/fixtures/review/M2-T1a/Refusals.asm` | `afterReturnTarget(I)I`; `innerIrreducible(I)I`; `lowestBlock(I)I`; `deadAfterGoto(I)I`; `deadNotReported(I)I`; `deadSwitchArm(I)I` | test/cast: 8,9,13,17,21,26,39,41,43,53,74,102,110,121 |
| `tests/fixtures/review/M2-T1a/SharedExit.asm` | `twoLoopsOneExit(II)I`; `defaultIsCase(I)I`; `allToDefault(I)I`; `exitsToTwoLevels(II)I`; `loopInSwitchArm(II)I` | test/cast: 8,10,11,12,14,25,47,61,70,98 |
| `tests/fixtures/review/M2-T1a/StackJoin.asm` | `swapJoin(II)I`; `longUnder(JI)J`; `headerStack(I)I`; `cmpReadsStackVar(II)I`; `dupJoin(I)I`; `twoDeep(III)I`; `permute(II)I` | test/cast: 8,9,10,12,14,15,16,27,39,52,62,73,86,99 |
| `tests/fixtures/review/M2-T1a/Threaded.asm` | `irreducibleBeforeThreading(I)I`; `trivialCycle(I)I`; `branchSame(I)I`; `gotoChain(I)I` | test/cast: 8,10,12,13,24,39,49,59 |
| `tests/fixtures/review/M2-T1a/expected/Calls2.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,18,19,20,25,37,40,45,55,81,93,103,119,122,126,141,153,156,160,163,164,168,176,181,191,203,215,231,248,273,285,300,312,327,339,352,359,362,366,369,373,376,381 |
| `tests/fixtures/review/M2-T1a/expected/Divs.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,43,76,118,130,143,145,150,173,202,231,269 |
| `tests/fixtures/review/M2-T1a/expected/EcjLoop.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,43,76,103,142 |
| `tests/fixtures/review/M2-T1a/expected/Guards.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,24,74,118,140,161,182,221,266 |
| `tests/fixtures/review/M2-T1a/expected/Joins.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,34,74,130,170,197,225,272 |
| `tests/fixtures/review/M2-T1a/expected/LoadBeforeStore.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M2-T1a/expected/Loops2.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,48,118,187,239,351,385,460,523 |
| `tests/fixtures/review/M2-T1a/expected/Outlines.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,366,747,1121,1813,2177 |
| `tests/fixtures/review/M2-T1a/expected/Pop2AfterIntCall.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,15,20,32,43,57,69,77,82,92 |
| `tests/fixtures/review/M2-T1a/expected/Refusals.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,25,32,40,47,54 |
| `tests/fixtures/review/M2-T1a/expected/SharedExit.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,24,58,124,182 |
| `tests/fixtures/review/M2-T1a/expected/StackJoin.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,39,64,97,123,155,184 |
| `tests/fixtures/review/M2-T1a/expected/Switches.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,35,78,111,181,236,260,301,336,381 |
| `tests/fixtures/review/M2-T1a/expected/Threaded.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,23,62,95 |
| `tests/fixtures/review/M2-T1a/invalid/V-BODY-1--after-endless-loop.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,135,315,569 |
| `tests/fixtures/review/M2-T1a/invalid/V-BOOL-1--copy-not-first.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,74,189,310 |
| `tests/fixtures/review/M2-T1a/invalid/V-CALL-1--target-not-an-id.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,54,90,109,135,189,282,381,448,522,527,534,588,681,723,735,740 |
| `tests/fixtures/review/M2-T1a/invalid/V-DIV-1--check-in-enclosing-array.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,127,247,339 |
| `tests/fixtures/review/M2-T1a/invalid/V-LBL-2--break-to-outline-label.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M2-T1a/invalid/V-OUT-1--empty-outline-body.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M2-T1a/invalid/V-SYN-4--call-argument-64.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,36,306,342,361,387,441,534,633,700,774,779,786,840,933,975,987,992 |
| `tests/fixtures/review/M2-T1a/invalid/V-USE-2--assigned-in-one-arm.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,127,247,326 |
| `tests/fixtures/review/M2-T1a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 31,41,86 |
| `tests/fixtures/review/M2-T1a/tools/Deep.java` | whole-file/probe (no `method:` selector) | test/cast: 20,40,41,57,74,78,80,82,90,96 |
| `tests/fixtures/review/M2-T1a/tools/Judge.java` | whole-file/probe (no `method:` selector) | test/cast: 111,126,146,147,233,237,261 |
| `tests/fixtures/review/M2-T1a/tools/M4Scope.java` | whole-file/probe (no `method:` selector) | dispatch: 28,32; test/cast: 13,14,15,28,40,48,49,51,60,64,67,78,80,102,126,129,138,143,147 |
| `tests/fixtures/review/M2-T1a/tools/M5Scope.java` | whole-file/probe (no `method:` selector) | test/cast: 10,12,31,34 |
| `tests/fixtures/review/M2-T1a/tools/Relift2.java` | whole-file/probe (no `method:` selector) | dispatch: 396; hierarchy/nest: 56,421,1413; test/cast: 71,77,108,116,131,210,231,285,320,321,322,324,343,344,345,369,375,399,448,470,471,472,536,537,602,603,604,611,627,661,738,745,771,774,905,948,953,1109,1294,1310,1382,1383,1390,1391,1393,1425 |
| `tests/fixtures/review/M2-T1a/tools/Shapes.java` | whole-file/probe (no `method:` selector) | dispatch: 144; hierarchy/nest: 64,86; test/cast: 24,124,146 |
| `tests/fixtures/review/M2-T1a/tools/Spec2.java` | whole-file/probe (no `method:` selector) | test/cast: 136,137,281,282,283,292,293,316,317,318,330,350,351,352,353,354,355,359,364,366,371,372,377,387,447,462,468,480,492,493,495,517,526,535,548,549,550,562,571,588,591,593,594,640,643,654,660,681,698,699,708,715,720,728,731,735,738,742,746,757,763,770,784,786,788,796,798,802,804,812,816,824,832,850,872,874,881,899,906,912,917,919,928,940,942,944,947,960,964,970,971,992,993,994,1014,1064,1084,1091,1098,1104,1109,1132,1134,1135,1136,1140,1150,1153,1155,1182,1199,1219,1224,1231,1232,1236,1246,1250,1251,1253,1254,1265,1266,1270,1271,1281,1283,1289,1293,1294,1295,1296,1297,1303,1304,1306,1316,1318,1321,1363,1376,1399,1430,1431,1434,1472,1475,1476 |
| `tests/fixtures/review/M2-T1c/NoInit.java` | `f(I)I`; `NoInitIface#f(I)I`; `NoInitEnum#f(I)I`; `NoInitRecord#f(I)I`; `NoInitLambda#f(I)I`; `NoInitNest$Inner#g(I)I`; `NoInitImpl#f(I)I` | test/cast: 8,9,10,11,12,13,14,19,23,28,30 |
| `tests/fixtures/review/M2-T1c/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 37; test/cast: 19,24,27,32,34,36,40,57 |
| `tests/fixtures/review/M2-T1c/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 21,63,64 |
| `tests/fixtures/review/M2-T1c/tools/Drive.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 48,66,68,239,244,338,407,408,410,414; test/cast: 79,141,168,169,178,225,226,227,228,235,237,238,240,243,247,249,250,252,255,258,259,260,268,274,279,280,283,284,285,287,288,289,290,291,292,293,308,312,315,326,328,332,335,336,339,345,347,352,355,358,363,373,376,379,388,389,390,392,393,399,402,404,414,415,420,423,424,437,442,443,470,481,483,484,488,489,492,493,494,495,502,503,504,505,506,507,508,509,510,511,512,513,514,515,516,517,518,519,520,521,522,523,524 |
| `tests/fixtures/review/M2-T1d/Edges.asm` | `deepOperand(I)I`; `deepEntry(I)I`; `selfBranch(I)I` | test/cast: 8,10,12,26,104,183 |
| `tests/fixtures/review/M2-T1d/FlushReaders.asm` | `twoRead(II)I`; `cmpBothRead(I)I`; `selectorReads(I)I` | test/cast: 8,9,11,25,42,59 |
| `tests/fixtures/review/M2-T1d/IincBeforeStore.asm` | whole-file/probe (no `method:` selector) | test/cast: 12,17,28 |
| `tests/fixtures/review/M2-T1d/LongThenInt.asm` | whole-file/probe (no `method:` selector) | test/cast: 10,14 |
| `tests/fixtures/review/M2-T1d/NameOrder.asm` | whole-file/probe (no `method:` selector) | test/cast: 9,13,14,17,33 |
| `tests/fixtures/review/M2-T1d/Names.java` | `stackName(II)I`; `longTernary(JI)J`; `nestedTernary(III)I`; `shortCircuit(II)I`; `flips(ZI)I` | test/cast: 8,9,10,11,12 |
| `tests/fixtures/review/M2-T1d/README.md` | whole-file/probe (no `method:` selector) | test/cast: 9,30,56 |
| `tests/fixtures/review/M2-T1d/Switches2.asm` | whole-file/probe (no `method:` selector) | test/cast: 10,11,17,34,47,54,64 |
| `tests/fixtures/review/M2-T1d/WideSlots.asm` | whole-file/probe (no `method:` selector) | test/cast: 14 |
| `tests/fixtures/review/M2-T1d/expected/Edges.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,23,44 |
| `tests/fixtures/review/M2-T1d/expected/Edges.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,57,107 |
| `tests/fixtures/review/M2-T1d/expected/FlushReaders.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,19,42 |
| `tests/fixtures/review/M2-T1d/expected/FlushReaders.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,48,115 |
| `tests/fixtures/review/M2-T1d/expected/IincBeforeStore.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,14 |
| `tests/fixtures/review/M2-T1d/expected/IincBeforeStore.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,21 |
| `tests/fixtures/review/M2-T1d/expected/LongThenInt.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M2-T1d/expected/LongThenInt.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M2-T1d/expected/NameOrder.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,19 |
| `tests/fixtures/review/M2-T1d/expected/NameOrder.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,30 |
| `tests/fixtures/review/M2-T1d/expected/Names.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,38,53,78,97 |
| `tests/fixtures/review/M2-T1d/expected/Names.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,66,92,139,194 |
| `tests/fixtures/review/M2-T1d/expected/Switches2.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,10,22,41,56 |
| `tests/fixtures/review/M2-T1d/expected/Switches2.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,24,50,87,119 |
| `tests/fixtures/review/M2-T1d/expected/WideSlots.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M2-T1d/expected/WideSlots.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M2-T1d/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 37 |
| `tests/fixtures/review/M2-T1d/tools/Blocks.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 619; test/cast: 38,88,128,167,168,190,217,224,290,291,350,362,363,376,395,410,445,473,513,522,528,529,548,576,594,608,672,697,718,719,720,721,726,755,836,844,895,899,902,903,914,938,946,947,955,957,958,961,963,964,965,966,972,973,974,975,976,977,978,979,980,981,982,983,984,985,986,987,988,989,990,991,992,993,994,1051,1077,1078,1087,1088,1122 |
| `tests/fixtures/review/M2-T1d/tools/Gen.java` | whole-file/probe (no `method:` selector) | test/cast: 82,84,94,95,144,145,146,188,225,227,236,237,241,242,243,244,248,249,250,253,257,261,262,266,267,269,411,412,414,415 |
| `tests/fixtures/review/M2-T1e/AbsentRef.asm` | `plain(I)I`; `absentThrough(I)I`; `absentBoth(I)I`; `absentToInterface(I)I`; `absentJoin(I)I`; `swapAbsent(I)I`; `dupX1Absent(I)I`; `dupX2Absent(I)I`; `absentUnderBranch(I)I`; `absentInCycle(I)I`; `arrayThrough(I)I`; `arrayJoin(I)I`; `arrayToCloneable(I)I`; `arrayOfArrays(I)I` | test/cast: 8,9,13,17,21,25,29,33,37,41,45,49,53,57,78,80,83,85,90,92,97,99,104,108,113,119,127,135,144,157,166,173,175,180,184,188,194,196,201,203,209,215,219,223 |
| `tests/fixtures/review/M2-T1e/CallOrder.asm` | `g(I)I`; `two(II)I`; `lg(J)J`; `isPos(I)Z`; `mix(JI)J`; `spin(I)I`; `dup2Long(J)J`; `wideSlots(I)I`; `switchArms(II)I`; `divThenSpin(II)I`; `storeAcross(I)I`; `swapResult(I)I`; `dupX1Result(I)I`; `resultDivisor(II)I`; `boolArith(I)I`; `pop2TwoResults(I)I`; `iincBetween(I)I`; `mixed(JI)J`; `callInCall(I)I`; `deepArg(I)I`; `shallowArg(I)I`; `twoDeepArgs(II)I`; `zChain(I)Z`; `flushResult(I)I` | test/cast: 8,9,10,11,12,13,15,16,17,18,20,21,22,23,24,25,26,27,28,29,30,31,32,33,43,50,56,62,68,77,84,94,96,101,105,112,117,121,129,134,138,141,147,150,155,158,164,167,171,173,178,180,182,187,190,195,198,203,205,207,208,212,277,280,344,347,476,479,481,484,486 |
| `tests/fixtures/review/M2-T1e/Closure.asm` | `callsH(I)I`; `callsSelfAndH(I)I`; `chain3(I)I`; `goodCycle(I)I`; `callsF(I)I`; `callsAbsent(I)I`; `callsCycle(I)I`; `callsVoid(I)I` | test/cast: 8,9,11,12,14,18,22,26,35,42,44,47,49,52,58,59,65,67,70,72,75,77,80,82,85,91,97,99,102,104,109,115,121,123,125,129,138,141,150,157,163 |
| `tests/fixtures/review/M2-T1e/E2Rows.asm` | whole-file/probe (no `method:` selector) | test/cast: 4,8,112 |
| `tests/fixtures/review/M2-T1e/IrreducibleCaller.asm` | `voidCallee(I)I`; `jdkVoidCallee(I)I`; `intCallee(I)I`; `deadAndVoid(I)I` | test/cast: 9,12,13,16,28,30,36,52,68,77,86 |
| `tests/fixtures/review/M2-T1e/Linking.asm` | `ownPrivate(I)I`; `ownPkg(I)I`; `otherProt(I)I`; `otherPkg(I)I`; `otherPub(I)I`; `farPub(I)I`; `otherPriv(I)I`; `instanceAsStatic(I)I`; `inherited(I)I`; `farPkg(I)I`; `farProt(I)I`; `farPriv(I)I`; `absent(I)I` | test/cast: 8,9,10,11,12,13,14,18,22,26,30,34,38,54,60,66,68,71,73,76,78,81,83,86,88,91,93,96,98,101,103,106,108,111,113,116,118,121,123,126,128,132,138,144,150,156,163,172,178,184,190 |
| `tests/fixtures/review/M2-T1e/Nestmate.java` | `ownPrivate(I)I`; `viaInnerOpen(I)I`; `viaBase(I)I`; `viaInner(I)I`; `viaSub(I)I`; `Nestmate$Inner#viaOuter(I)I` | hierarchy/nest: 27; test/cast: 8,9,10,11,15,19 |
| `tests/fixtures/review/M2-T1e/README.md` | whole-file/probe (no `method:` selector) | test/cast: 22,27,53,66,89,93 |
| `tests/fixtures/review/M2-T1e/RefArgument.java` | `plain(I)I`; `toObject(I)I`; `subToBase(I)I`; `exactType(I)I`; `jdkToObject(I)I` | test/cast: 8,9,13,17,21,35 |
| `tests/fixtures/review/M2-T1e/RefJoin.java` | `plain(I)I`; `joinTwo(I)I`; `joinJdk(I)I`; `joinSame(I)I`; `joinJdkOnly(I)I` | test/cast: 8,9,13,17,21,34 |
| `tests/fixtures/review/M2-T1e/Shape.asm` | `emptyBlockThreads(I)I`; `voidKeepsBlock(I)I`; `doubleDropped(I)I`; `doubleHeld(I)I`; `doubleArg(I)I`; `refDropped(I)I`; `floatToFloat(I)I`; `narrowResult(I)I`; `dup2x2OverRefs(I)I`; `callBeforeCycle(I)I`; `twoVoidCalls(I)I`; `boolParamCaller(ZI)I`; `iincKeepsBlock(I)I`; `intKeepsBlock(I)I`; `refAcrossBlocks(I)I`; `reducibleVoid(I)I` | test/cast: 8,10,15,19,23,27,32,36,41,45,50,55,60,64,68,73,96,99,116,121,124,127,131,145,159,168,175,188,203,220,229,235,250,259,265,275,283,304,319,334,350,369 |
| `tests/fixtures/review/M2-T1e/expected/AbsentRef.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,8,13,17,21,24,25,31,34,39,42,47,58,66,73,80,87,96,105,115,120,136,148,160,172 |
| `tests/fixtures/review/M2-T1e/expected/CallOrder.blocks.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,6,9,14,15,16,19,25,28,34,37,42,45,50,53,58,67,74,81,84,96,103,110,115,118,123,124,127,132,136,141,144,156,161,166,171,174,182,186,192,199,206,209,215,219,224 |
| `tests/fixtures/review/M2-T1e/expected/CallOrder.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,15,20,32,33,34,39,51,56,68,73,83,88,98,103,114,128,140,153,158,178,190,203,214,219,230,231,236,247,253,263,268,295,306,313,323,328,349,356,368,381,396,401,414,420,430 |
| `tests/fixtures/review/M2-T1e/expected/Closure.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,8,12,15,19,22,26,36,41,60,61,66,79,89,94,104,109,119,124,127,131,134,135,139,157,162,165,169,191,209,214,226 |
| `tests/fixtures/review/M2-T1e/expected/Closure.primary.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,8,12,15,19,22,26,29,33,36,37,41,48,51,55,58 |
| `tests/fixtures/review/M2-T1e/expected/E2Rows.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 138 |
| `tests/fixtures/review/M2-T1e/expected/IrreducibleCaller.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,12,19,37 |
| `tests/fixtures/review/M2-T1e/expected/Linking.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,17,29,41,53,65,68,72,75,79,82,86,89,93,103,108,111,115,118,122,132,137,140,144,154,159,169,174,184,189,199,204,216,228,241,253,265,277 |
| `tests/fixtures/review/M2-T1e/expected/Nestmate.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,17,27,32,44,54,59,62,66,76,81,84,88,100,112,115 |
| `tests/fixtures/review/M2-T1e/expected/RefArgument.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,15,21,24,29,41,53,65,75,81 |
| `tests/fixtures/review/M2-T1e/expected/RefJoin.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,8,14,17,18,24,40,44,54,62,74,86 |
| `tests/fixtures/review/M2-T1e/expected/Shape.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,12,24,40,45,49,57,65,73,115,120,124,136,143,150,177,205,212,219,226,233,240 |
| `tests/fixtures/review/M2-T1e/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 6,44,146,148,150,177,179 |
| `tests/fixtures/review/M2-T1e/tools/Linked.java` | whole-file/probe (no `method:` selector) | dispatch: 504; hierarchy/nest: 182,721; test/cast: 98,174,230,238,260,281,283,328,333,341,354,356,359,360,367,371,372,373,382,389,419,442,443,460,514,531,597,601,604,631,648,658,661,707,711,712,713,743,746,747,755,764,766,767,770,772,775,778,781 |
| `tests/fixtures/review/M2-T2a/IfRule.asm` | `nestedSizeTie(II)I`; `nestedSizeWins(II)I`; `bothArmsToLabeled(II)I`; `takenIsHeader(I)I`; `armsMeetInsideLoop(II)I`; `exitBothArmsToJoin(II)I`; `bothArmsBreak(II)I` | test/cast: 8,9,10,11,13,15,17,37,57,84,97,105,123,142 |
| `tests/fixtures/review/M2-T2a/Irreducible.asm` | `afterThreading(I)I`; `trivialCycleTwoEntries(I)I`; `innerEntryFromOuterLoop(I)I`; `switchIntoCycle(I)I` | test/cast: 9,10,11,12,23,43,52,70 |
| `tests/fixtures/review/M2-T2a/IrreducibleCallee.asm` | `twice(I)I`; `flag(Z)I`; `nothing()V`; `callsTwiceInLoop(II)I`; `cycle(I)I`; `callsCycle(II)I`; `callsCaller(I)I`; `cycleCallsTwice(I)I`; `cycleCallsCycle(I)I`; `boolArg(I)I`; `callsAbs(I)I`; `voidInLoop(I)I` | test/cast: 12,13,15,17,21,23,25,27,29,33,35,37,41,46,54,62,66,70,73,88,94,106,111,119,122,125,130,142,147,159,169,174,188,196,199,204,213 |
| `tests/fixtures/review/M2-T2a/LoopShapes.asm` | `headerBlock0(I)I`; `headerIsJoin(I)I`; `siblingsShareExit(II)I`; `exitsAreReturns(II)I`; `nestedSameExit(II)I`; `trivialBlock0Loop(I)I`; `twoBackEdges(II)I`; `guardThenLoop(II)I`; `loopThenSameExitAsBranch(II)I` | test/cast: 8,10,12,14,16,18,20,22,24,42,50,61,84,104,123,133,156,172 |
| `tests/fixtures/review/M2-T2a/Nest.java` | `switchAtLevel31(II)I`; `switchAtLevel30(II)I`; `breakOfBlockInOutline(II)I`; `chainOfOutlines(II)I`; `localFirstAssignedInOutline(II)I`; `loopAtLevel31(II)I`; `exactly32(II)I` | test/cast: 8,9,10,11,12,13,15 |
| `tests/fixtures/review/M2-T2a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 20,51,56,58 |
| `tests/fixtures/review/M2-T2a/SwitchBreaks.java` | `breaksNextToDefault(II)I`; `defaultIsBreak(II)I`; `everyArmBreaks(II)I`; `breaksBeforeAndAfterDefault(II)I`; `continueInSwitch(II)I`; `breakLoopFromSwitch(II)I`; `labeledContinueFromSwitchInInnerLoop(II)I`; `switchFallsIntoDefaultThenBreak(II)I`; `nestedSwitchBreaksOuter(II)I`; `returnsAndContinuesInSwitch(II)I` | test/cast: 8,9,10,11,12,14,16,18,19,20 |
| `tests/fixtures/review/M2-T2a/SwitchThreads.asm` | `casesToDefault(I)I`; `defaultTrivial(I)I`; `chains(I)I`; `allThreadToDefault(I)I`; `defaultThreadsToCase(I)I`; `lookupMerges(I)I`; `switchInLoop(II)I`; `switchBackEdge(I)I`; `twoKeysOneTrivial(I)I` | test/cast: 8,9,10,11,12,13,14,16,18,35,52,66,100,117,131,152,179,191 |
| `tests/fixtures/review/M2-T2a/expected/IfRule.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,43,90,117,167,198,238 |
| `tests/fixtures/review/M2-T2a/expected/Irreducible.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,12,19,26 |
| `tests/fixtures/review/M2-T2a/expected/IrreducibleCallee.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,26,31,53,61,64,68,71,75,107,114,130,137,141,145,152,185,197 |
| `tests/fixtures/review/M2-T2a/expected/LoopShapes.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,63,100,127,162,204,255,320,347 |
| `tests/fixtures/review/M2-T2a/expected/Nest.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,282,1076,1338,1630,1923,2208 |
| `tests/fixtures/review/M2-T2a/expected/SwitchBreaks.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,68,95,128,196,229,250,333,396,477 |
| `tests/fixtures/review/M2-T2a/expected/SwitchThreads.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,24,55,94,121,152,185,230,292 |
| `tests/fixtures/review/M2-T2a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 13,27,33,121 |
| `tests/fixtures/review/M2-T2a/tools/Structure.java` | whole-file/probe (no `method:` selector) | test/cast: 55,206,207,226,231,263,272,295,297,316,356,357,421,422,452,456,488,507,508,509,510,525,531,536,552,564,575,580,591,593,610,615,623,635,641,644,645,652,664,671,700,701,718 |
| `tests/fixtures/review/M2-T2b/NopCallee.asm` | `nopCallee(I)I`; `callsNopCallee(I)I`; `deadNopCallee(I)I`; `callsDeadNopCallee(I)I`; `voidCallee(I)V`; `nopHeadedShape(I)I` | test/cast: 8,9,10,14,18,22,30,32,35,37,46,48,54,60,63,66,69,71 |
| `tests/fixtures/review/M2-T2b/NopCuts.asm` | `g(I)I`; `h(J)J`; `operandsAcrossNops(II)I`; `headerIsBlock0Nop(I)I`; `nopBlock0BeforeHeader(I)I`; `nopGotoSelfLoop(I)I`; `switchArmsStartWithNops(I)I`; `nopsThenSwitchPadding(I)I`; `callThenNopThenPop(I)I`; `longCallThenNopThenPop2(J)J`; `flushAfterNop(II)I`; `nopAfterReturnTargeted(I)I`; `nopOnlyBlockFallsThrough(I)I`; `lcmpAcrossNops(JJ)I`; `nopHeadsCountedLoop(I)I`; `dupAcrossNop(I)I`; `boolParamNopHeader(ZI)I` | test/cast: 8,9,10,11,13,15,17,18,19,20,21,22,23,24,25,27,28,41,53,55,61,67,88,98,110,119,141,157,159,163,169,171,175,180,194,204,217,231,243,254 |
| `tests/fixtures/review/M2-T2b/NopCycles.asm` | `branchArms(II)I`; `switchKeys(II)I`; `switchKeyAndDefault(II)I`; `gotosFromTwoBlocks(II)I`; `threeOverTwoNops(II)I`; `memberAndIrreducibleElsewhere(II)I`; `nopsAndAnInstruction(II)I`; `gotoBeforeNopEntry(II)I`; `reachedOnceNopsInside(II)I`; `groupInCycleEnteredOnce(II)I`; `groupOutsideCycles(II)I`; `groupIntoAnotherCycle(II)I`; `startsWithNops(II)I`; `startsWithNopsIntoCycle(II)I`; `nopBetweenBranchAndTarget(II)I` | test/cast: 2,4,6,8,10,12,13,14,15,17,19,20,22,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,44,48,53,70,87,104,126,146,175,195,215,236,252,266,285,299,309,310 |
| `tests/fixtures/review/M2-T2b/NopDead.asm` | `liveNopsOnly(I)I`; `deadNop(I)I`; `deadConstBeforeNop(I)I`; `liveNopDeadLater(I)I`; `deadNopAfterGoto(I)I`; `nopBesideRefused(I)I` | test/cast: 8,9,13,17,21,25,30,35,36,38,44,51,58,65,72 |
| `tests/fixtures/review/M2-T2b/NopDomain.asm` | whole-file/probe (no `method:` selector) | test/cast: 3,15 |
| `tests/fixtures/review/M2-T2b/NopIrreducible.asm` | `nopHeadsTheNamedBlock(I)I`; `throughNopTrivialBlocks(I)I` | test/cast: 9,10,16,18,35 |
| `tests/fixtures/review/M2-T2b/NopOutside.asm` | whole-file/probe (no `method:` selector) | test/cast: 2,3,4,5,6,7,8,9,10,11,13,14,21,29,58,87,105,120,141,157,169,186,201,225,228,243,249 |
| `tests/fixtures/review/M2-T2b/Nops.kt` | `whileTrueFirst(I)I`; `whileTrueInLong(JZ)J`; `whenNoSubject(II)I`; `whenMixedInLoop(II)I`; `whenBreakOuter(II)I`; `half(I)I`; `triple(I)I`; `ifExpressionWithCalls(II)I`; `repeatReturnAt(I)I`; `runLabeled(I)I`; `nestedInline(I)I`; `continueInDoWhile(I)I`; `emptyThen(I)I`; `tailrecWithLoop(IIZ)I`; `untilEmpty(II)I`; `downToNegative(I)I`; `closedRangeEnds(I)I`; `ifThenBlankLines(I)I`; `callThenIgnore(I)I`; `sq(I)I`; `usesInline(I)I`; `usesMaxOf(II)I` | library/default arm: 92,110; test/cast: 8,10,12,13,15,17,18,19,20,22,23,25,27,29,31,33,35,37,38,39,40,42 |
| `tests/fixtures/review/M2-T2b/README.md` | whole-file/probe (no `method:` selector) | dispatch: 209; test/cast: 6,30,60,62,64,101,143,144,145,146,147,239,249 |
| `tests/fixtures/review/M2-T2b/expected/NopCallee.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,8,12,22,27,34,46,53 |
| `tests/fixtures/review/M2-T2b/expected/NopCuts.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,36,46,47,52,64,91,103,115,142,163,173,174,179,199,233,257,287,314,346,367 |
| `tests/fixtures/review/M2-T2b/expected/NopCycles.bare.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,36,43,78,103,134,154,161,180,187,218,246,263,295,332 |
| `tests/fixtures/review/M2-T2b/expected/NopCycles.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,12,19,26,51,82,102,109,128,135,166,194,211,218,225 |
| `tests/fixtures/review/M2-T2b/expected/NopDead.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,12,19,26,33,45 |
| `tests/fixtures/review/M2-T2b/expected/NopIrreducible.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,12 |
| `tests/fixtures/review/M2-T2b/expected/NopOutside.bare.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,14,32,39,54,64,70,82,121,128,160,185,203,208 |
| `tests/fixtures/review/M2-T2b/expected/NopOutside.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,15,33,40,55,66,72,84,120,180,187,212,230,235 |
| `tests/fixtures/review/M2-T2b/expected/Nops.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,13,14,19,67,110,144,192,205,223,227,237,261,321,368,397,414,501,513,548,588,608,613,694,806,844,875 |
| `tests/fixtures/review/M2-T2b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 12,34,110,143,162,164,165,178,179,180,184,185,187,188,203 |
| `tests/fixtures/review/M2-T2b/tools/Cycles.java` | whole-file/probe (no `method:` selector) | test/cast: 33,117,142,148 |
| `tests/fixtures/review/M2-T2b/tools/Klass.java` | whole-file/probe (no `method:` selector) | dispatch: 48,238; test/cast: 38,55,180,260,333,336,343,361,376,428,431,471,472,484,485,507,521,535,536,540,542,566,613,630,634,680,709,710,713,714,724,728,730,735,736,759,761 |
| `tests/fixtures/review/M2-T2b/tools/Nop.java` | whole-file/probe (no `method:` selector) | dispatch: 314; test/cast: 49,144,185,246,250,327,330,334,341,370,376,388,391,453,457,459,466,476,485,491,493,494,564,566,567,569,572,575,576,577,579,582,584,587,590,592,593,596,597,598,600,601,602,603,606,608,609,610,613,616,618,621,623,624,625,643,644,646,647,648,650,652,655,659,660,663,664,665,666,667,692,726,739,749,750,751,752,766,773,779,799,803,824,838 |
| `tests/fixtures/review/M2-T2b/tools/runtime-classpath.gradle` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/review/M2-T3a/CmpOracle.java` | whole-file/probe (no `method:` selector) | test/cast: 43,45,52,54,56,57 |
| `tests/fixtures/review/M2-T3a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 17,27 |
| `tests/fixtures/review/M2-T3a/RandCmp.java` | whole-file/probe (no `method:` selector) | test/cast: 10,22,50,52,64,66,68,69 |
| `tests/fixtures/review/M2-T3a/RandCmp.lean` | whole-file/probe (no `method:` selector) | test/cast: 10 |
| `tests/fixtures/review/M2-T3a/lean/ReviewM2T3a/CheckStrays.lean` | whole-file/probe (no `method:` selector) | test/cast: 81,89,91 |
| `tests/fixtures/review/M2-T3a/lean/ReviewM2T3a/Funs.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 19 |
| `tests/fixtures/review/M2-T3a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 16,129 |
| `tests/fixtures/review/M2-T3b/Calls.java` | `ping(II)I`; `pong(II)I`; `zeroDiv()I`; `seven()I`; `viaConst()I`; `throwsViaConst(I)I`; `countTo()I`; `justSwitch(I)I`; `constSwitch()I`; `even(I)Z`; `useEven(I)I`; `helper(I)I`; `cyc(I)I`; `selCall(I)I`; `divArg(II)I`; `lrec(JJ)J`; `viaLoop(I)I`; `back(I)I`; `fuel(II)I`; `withFuel(I)I`; `dropped(II)I` | test/cast: 8,10,15,18,21,23,25,27,29,31,33,35,37,39,41,43 |
| `tests/fixtures/review/M2-T3b/Exits.java` | `contOuter(II)I`; `breakTwo(II)I`; `blockThenLoop(I)I`; `onePath(I)I`; `onlyReturn(I)I`; `longs(JI)Z`; `switchInLoops(II)I`; `three(III)I`; `doWhile(I)I`; `bothContinue(I)I`; `through(II)I`; `blockInLoop(I)I` | test/cast: 8,10,12,14,16,18,20,22,24,26,28,30 |
| `tests/fixtures/review/M2-T3b/FuelPkg.java` | `f(I)I`; `loopy(I)I` | test/cast: 8,10 |
| `tests/fixtures/review/M2-T3b/Joins.java` | `diamonds(II)I`; `deep(II)I`; `oneArm(II)I`; `noop(I)I`; `unitJoin(I)I`; `chain(II)I`; `fromExit(II)I` | test/cast: 8,10,12,14,16,18,20 |
| `tests/fixtures/review/M2-T3b/Jp1Pkg.java` | `f(II)I`; `g(I)I` | test/cast: 8,10 |
| `tests/fixtures/review/M2-T3b/Long.java` | `inLoop(II)I`; `straight(I)I` | test/cast: 8,10 |
| `tests/fixtures/review/M2-T3b/Names.java` | `f(IIIIIIIII)I`; `g(I)Z`; `h(I)I`; `join1(III)I`; `ret1(II)I` | test/cast: 8,10,12,14,16 |
| `tests/fixtures/review/M2-T3b/Overloads.java` | `f(I)I`; `f(J)J`; `f(II)I`; `zloop(ZIZ)I`; `zret(I)Z` | test/cast: 8,10,12,14,16 |
| `tests/fixtures/review/M2-T3b/P.java` | `f(III)I`; `loop0(I)I`; `g(I)I` | test/cast: 8,10,12 |
| `tests/fixtures/review/M2-T3b/Switches.java` | `fall(I)I`; `selDiv(II)I`; `reassign(I)I`; `nested(II)I`; `allReturn(I)I`; `sparse(I)I`; `dense(I)I`; `inLongLoop(J)J`; `ladder(II)I` | test/cast: 8,10,12,14,16,18,20,22,24 |
| `tests/fixtures/review/M2-T3b/Tags.java` | `exits(II)I` | test/cast: 8 |
| `tests/fixtures/review/M2-T3b/d2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M2-T3b/ir/ContOuter.json` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M2-T3b/ir/Odd.json` | whole-file/probe (no `method:` selector) | test/cast: 5,378,584,645,676,689,705,772,795 |
| `tests/fixtures/review/M2-T3b/ir/Outlines.json` | whole-file/probe (no `method:` selector) | test/cast: 5,221 |
| `tests/fixtures/review/M2-T3b/ir/Spin.json` | whole-file/probe (no `method:` selector) | test/cast: 23,169,224 |
| `tests/fixtures/review/M2-T3b/ir/Tuples.json` | whole-file/probe (no `method:` selector) | test/cast: 5,304 |
| `tests/fixtures/review/M2-T3b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 3,18,72,106 |
| `tests/fixtures/review/M2-T3b/tools/Emit.java` | whole-file/probe (no `method:` selector) | test/cast: 82,83,204,288,315,383,396,403,457,506,544,551,625 |
| `tests/fixtures/review/M2-T3b/tools/RandJava.java` | whole-file/probe (no `method:` selector) | test/cast: 32,39 |
| `tests/fixtures/review/M2-T3b/tools/m4/BridgeJvm.java` | whole-file/probe (no `method:` selector) | test/cast: 20,21,22,23,55,65,66,68,74,78,81,83 |
| `tests/fixtures/review/M2-T3b/tools/mkir.py` | whole-file/probe (no `method:` selector) | test/cast: 41,43,47,84,90,100,111,124,145,158,167,169,170,171,173,174 |
| `tests/fixtures/review/M2-T6a/EmitShapes.java` | `review(II)I`; `anyOdd(I)Z`; `divOrder(III)I`; `bareRepeat(I)I`; `seven()I`; `useSeven(I)I`; `zLoop(ZI)I`; `switchExits(I)I`; `recUnit(I)I`; `dummyLong(I)J`; `nestedRet(II)I` | test/cast: 8,10,12,14,17,19,21,23,25,27,31,33 |
| `tests/fixtures/review/M2-T6a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 12,18,20,43,50,51,55,90,104,108 |
| `tests/fixtures/review/M2-T6a/reads` | whole-file/probe (no `method:` selector) | exception-record regression: 476,908,1157 |
| `tests/fixtures/review/M2-T6a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 23,34,47,139,141,158,170,200,264,305,307,309,310,312 |
| `tests/fixtures/review/M2-T6a/tools/JdkTemplate.java` | whole-file/probe (no `method:` selector) | test/cast: 13,40,43,72,74,77,80,85,88,98,107 |
| `tests/fixtures/review/M2-T6a/tools/M2Goldens.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 276,298; test/cast: 44,45,99,123,182,237,275,323,324,336,354,355,369,377,386,399,405,416,419,443,456,464,478,480,517 |
| `tests/fixtures/review/M2-T6a/tools/Reemit2.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 119; test/cast: 14,29,36,38,47,119,171,172,173,174,175,257,274,296,298,300,343,398,471,472,547,580,596,636,638,639,640,643,650,701,702,708,731,761,762,763,764,778,779,814,857,900,901,961,965,968,973,1095,1152,1156,1185,1289,1293,1295,1296 |
| `tests/fixtures/review/M2-T6a/tools/l38/Reads6a.java` | whole-file/probe (no `method:` selector) | test/cast: 92,103,113,129,148,164,166,170,186 |
| `tests/fixtures/review/M3-D2spike/D2Shapes.java` | `hashSwitchLoop(II)I`; `negLongShiftLoop(JI)J`; `mutualA(IJ)I`; `calleeDividesLoop(II)I`; `convLoop(II)I`; `boolDivisorLoop(II)I`; `mulConstDivisorLoop(II)I`; `callsALoop(II)I` | hierarchy/nest: 30; test/cast: 8,10,12,14,16,18,20,22 |
| `tests/fixtures/review/M3-D2spike/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 1,3,7,26,27,34,36,52,84,110,114,117,118,123,126,128,133,141,144,145,152,160; test/cast: 6,14,17,31,58,83 |
| `tests/fixtures/review/M3-D2spike/reads` | whole-file/probe (no `method:` selector) | hierarchy/nest: 20; test/cast: 20 |
| `tests/fixtures/review/M3-D2spike/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 2,26,33,81,88,138,149,150,151,152,155,156,157,158,159,162,163,164,165,167,168,169,177,185,235,236,237,238,416,419,420,432,470,471,472,483,486,497,499,500,506,507,508,512,513,514,515,518,521,529,530,531,538; test/cast: 151,156,203,358,360,394,521 |
| `tests/fixtures/review/M3-D2spike/shapes/s15-array-index-by-large-constant.lean` | whole-file/probe (no `method:` selector) | test/cast: 6 |
| `tests/fixtures/review/M3-D2spike/shapes/s18-field-loop-by-large-constant.lean` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M3-D2spike/shapes/s19-jdk-models-in-binds.lean` | whole-file/probe (no `method:` selector) | test/cast: 6 |
| `tests/fixtures/review/M3-D2spike/tools/Compiled.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 4; test/cast: 51,119,166,202 |
| `tests/fixtures/review/M3-D2spike/tools/Library.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 11,13,18,20,22,26,122,151,153,219,233,234; test/cast: 24 |
| `tests/fixtures/review/M3-D2spike/tools/ObjNames.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 15,17 |
| `tests/fixtures/review/M3-R2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 33,35,61,69 |
| `tests/fixtures/review/M3-R2/tools/Canon2.java` | whole-file/probe (no `method:` selector) | test/cast: 68,71,77,82,99,111,140,143,148,153,159,162,166,171,174,188,191,194,197,217,220,232,240,245,253,255,265,344,359 |
| `tests/fixtures/review/M3-R2/tools/Fuzz.java` | whole-file/probe (no `method:` selector) | test/cast: 180,192,203,205,207,209,220,226,307,316,317,361,365,394,395,398,407,408,415,424 |
| `tests/fixtures/review/M3-R2/tools/Json2.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 27; test/cast: 37 |
| `tests/fixtures/review/M3-R2/tools/Probes.java` | whole-file/probe (no `method:` selector) | test/cast: 43,184,186,190,203,204,226,233,234,260,279,281,333,334,335,343,350,353,354,364,367,371,372,373,374,375,377,381,389,391,392,394,395,396,397,398,399,402,404,406,407,418,419,421,422,424,425,427,428,429,430,431,432,442,443,444,445,450,451,478,479,483,484,485,486,488,489,490,491,492,493,494,495,500,501,524,527,528,564,565,567,569,570,571,572,573,574,575,576,577,581,585,590,592,597,639,640,643,644,645,646,647,648,653,655,656,657,676,678,680,692,693,694,695,696,697,699,700,707,708,709,710 |
| `tests/fixtures/review/M3-R2/tools/Review.java` | whole-file/probe (no `method:` selector) | test/cast: 181,268,322,323,333,334,335,336,337,338,339,340,342,343,366,405,419,442,498 |
| `tests/fixtures/review/M3-S1/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 21,167,207 |
| `tests/fixtures/review/M3-T11/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 7,23,25 |
| `tests/fixtures/review/M3-T11/expected/skeleton.txt` | whole-file/probe (no `method:` selector) | test/cast: 29 |
| `tests/fixtures/review/M3-T11/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 3,29,33,130,150,153,154; test/cast: 80 |
| `tests/fixtures/review/M3-T11/tools/Review.java` | whole-file/probe (no `method:` selector) | test/cast: 53,60,97,125 |
| `tests/fixtures/review/M3-T12/README.md` | whole-file/probe (no `method:` selector) | test/cast: 7,18,45,69,112 |
| `tests/fixtures/review/M3-T12/expected/build-files.txt` | whole-file/probe (no `method:` selector) | test/cast: 4,5,6,7,8,9,18,24,25,26,34,40,41,42,50,51,52,58 |
| `tests/fixtures/review/M3-T12/expected/properties.tsv` | whole-file/probe (no `method:` selector) | test/cast: 10 |
| `tests/fixtures/review/M3-T12/expected/test-literals.txt` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M3-T12/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 18,35,45,91,134,255 |
| `tests/fixtures/review/M3-T12/tools/dump.gradle` | whole-file/probe (no `method:` selector) | test/cast: 1,9 |
| `tests/fixtures/review/M3-T12/tools/keys.py` | whole-file/probe (no `method:` selector) | test/cast: 21,149,153,158,187,206,220,295 |
| `tests/fixtures/review/M3-T12/tools/static-lines.sh` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M3-T13a/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 47,56,87,88; test/cast: 28,87 |
| `tests/fixtures/review/M3-T13a/probes/commandMacro.A.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 5 |
| `tests/fixtures/review/M3-T13a/probes/commandMacro.B.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 5 |
| `tests/fixtures/review/M3-T13a/probes/indentedCommand.A.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 5 |
| `tests/fixtures/review/M3-T13a/probes/indentedCommand.B.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 5 |
| `tests/fixtures/review/M3-T13a/probes/sealedReal.A.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 5,6 |
| `tests/fixtures/review/M3-T13a/probes/sealedReal.B.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 5,6 |
| `tests/fixtures/review/M3-T13a/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 20 |
| `tests/fixtures/review/M3-T13a/tools/Keys.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 44 |
| `tests/fixtures/review/M3-T13a/tools/deep-package.sh` | whole-file/probe (no `method:` selector) | test/cast: 27,28,29,44,80,90,94 |
| `tests/fixtures/review/M3-T13a/tools/perimeter.sh` | whole-file/probe (no `method:` selector) | test/cast: 51 |
| `tests/fixtures/review/M3-T16b/Gen3.java` | whole-file/probe (no `method:` selector) | test/cast: 7,131,144,146,148,171,205,215,216,241 |
| `tests/fixtures/review/M3-T16b/pins.py` | whole-file/probe (no `method:` selector) | test/cast: 17,46,47,49,50,51,298,299,300 |
| `tests/fixtures/review/M3-T16b/pins.tsv` | whole-file/probe (no `method:` selector) | test/cast: 3,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63,65,67,69,71,73,75,76,77,78,79,80,81,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,111,113,115,117,119,121,123,125,127,129,131,133,135,137,139,141,143,145,147,149,151,153,154,155,156,157,158,159,160,162,164,166,168,170,172,174,176,178,180,182,184,186,188,189,191,193,195,197,199,201,203,205,207,209,211,213,215,217,219,221,223,225,227,229,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291,292,293,294,295,296,297,853,854,855 |
| `tests/fixtures/review/M3-T18/README.md` | whole-file/probe (no `method:` selector) | test/cast: 44,48,75 |
| `tests/fixtures/review/M3-T18/tools/checkpatches.py` | whole-file/probe (no `method:` selector) | test/cast: 11,146,153,179,183,203,238,246 |
| `tests/fixtures/review/M3-T18/tools/dumps.py` | whole-file/probe (no `method:` selector) | test/cast: 7,183,185,203 |
| `tests/fixtures/review/M3-T18/tools/patches.py` | whole-file/probe (no `method:` selector) | test/cast: 22,23,29,94,110,136,137,138,139,231,254,295 |
| `tests/fixtures/review/M3-T1a/Calls.java` | `fill([II)V`; `mk(I)[I`; `byteArg(B)I`; `flag(Z)I`; `plain(I)I`; `caller5([I)I`; `caller1([I)I`; `caller2(I)I`; `caller3(I)I`; `caller4(I)I`; `caller6([I)I` | test/cast: 9,11,12,13,19,24,28 |
| `tests/fixtures/review/M3-T1a/Fresh.java` | `lenAssign([I[I)I`; `elemAssign([I[II)I`; `storeAssign([I[III)I`; `readStoreRead([II)I`; `twoParams([I[I)I`; `indexAssign([II)I`; `indexInc([II)I`; `postIndex([II)I`; `lenLen([I[I)I`; `chain([J[JIIJ)J`; `chainMixed([I[III)I`; `lenOfNew(I)I`; `drop([II)V` | test/cast: 19 |
| `tests/fixtures/review/M3-T1a/Intrinsics.kt` | `total([I)I`; `size([I)I`; `maybe([I)I`; `bump([BI)V`; `flags([ZI)Z`; `chars([CI)C`; `narrow(BCS)I`; `retByte(I)B`; `varargs([I)I`; `idx([I)I`; `firstOrNull([I)I`; `fill([JJ)V`; `mk(I)[I`; `lit()[I`; `whenNull([I)I`; `letSize([I)I`; `bools([ZI)I`; `shorts([SII)V`; `longs([JI)J`; `twoD([[II)I`; `nested([I[I)I`; `byteParam(B[B)I`; `priv([I)I`; `box([Ljava/lang/Integer;)I`; `callPriv([I)I`; `grid(I)[[I`; `last([I)I`; `sumExt([I)I`; `ub-*([B)I` | library/default arm: 60,121; test/cast: 14,15,20,40 |
| `tests/fixtures/review/M3-T1a/MergeStack.asm` | `nullsJoin(Z)I`; `sameAtJoin(Z[[I[[I)I`; `sameLoopStack(I[[I[[I)I`; `lenAtJoin(Z[[I[[J)I`; `loopStack(I[[I[[J)I`; `storeMerged(Z[[I[[J[[[I)V`; `mergedOrNull(ZZ[[I[[J)I`; `rowOfMerged(Z[[[I[[[J)I`; `mergedDropped(Z[[I[[J)I` | test/cast: 8,55 |
| `tests/fixtures/review/M3-T1a/Multi.java` | `cube(III)[[[I`; `cell3([[[IIII)I`; `set3([[[IIIII)V`; `sumRows([[I)I`; `bools(I)[[Z`; `rowsOf([JI)[[J` | test/cast: 8,13 |
| `tests/fixtures/review/M3-T1a/Narrow.java` | `inc(B)B`; `plus(B)B`; `charLoop(CI)I`; `cmp(SS)S`; `noCast(B)B`; `fromArr([II)B`; `upper(C)C`; `byteArr([BII)I`; `charArr([CII)I`; `shortArr([SII)I`; `boolArr([ZIZ)Z`; `boolArrInt([ZI)I`; `zRet(I)Z`; `mixed(BCSZ)S`; `widenAll(BSC)I`; `longOf(B)J`; `retLong(J)B`; `chained(I)C` | test/cast: 8,9,10,12,13,15,21,22,23,24,25,26 |
| `tests/fixtures/review/M3-T1a/NullShapes.asm` | `swapNull([I)I`; `dupNull(I)I`; `dupTwo(I)I`; `ifnullConst(I)I`; `lenConst()I`; `retNull2()[[J`; `swapFlush([II)I`; `nullSwapFlush([II)I`; `loopNull(I)I`; `loopMerge(I[I)I`; `switchNull(I)I`; `switchTyped(I[I[J)I` | test/cast: 9,10,11,19,25,55,73,82,146,183 |
| `tests/fixtures/review/M3-T1a/Nulls.java` | `joinOne(Z[I)I`; `joinTwoNull(Z)I`; `retNull(ZI)[I`; `loopNull(I)I`; `switchNull(I[I[I)I`; `objNull()I`; `lenNull()I`; `storeNull(I)V`; `paramNull([I)I`; `nullIndex([[II)I`; `twoNull(Z)I`; `reuseName(I)I`; `nullThenArr(I)I`; `mixedSlot(I)I`; `lenJoin(Z[I[I)I`; `elemJoin(Z[I[II)I`; `storeJoin(Z[I[III)V` | test/cast: 12,14,18,28,34,36,38,40 |
| `tests/fixtures/review/M3-T1a/Order.java` | `divIdx([III)I`; `storeDiv([IIII)V`; `neg(II)[[I`; `neg3(III)[[[I`; `nested([I[II)I`; `copy([I[III)I`; `lenDiv([II)I`; `divLen(I[I)I`; `newDiv(II)I`; `two([I[II)I`; `sizeThenNull([II)I`; `inLoop([II)I` | test/cast: 10,12,18 |
| `tests/fixtures/review/M3-T1a/README.md` | whole-file/probe (no `method:` selector) | library/default arm: 52; test/cast: 36,47,54,67,76,78 |
| `tests/fixtures/review/M3-T1a/Refusals.java` | `strArr([Ljava/lang/String;)I`; `objArr(I)I`; `strMulti(I)I`; `floats(I)[F`; `dblMulti(I)I`; `fewer(II)I`; `ident([I[I)I`; `cast(Ljava/lang/Object;)I`; `strRow([Ljava/lang/String;I)I`; `upcastSelf([[I)V`; `identNull([I)I`; `objLocal(Z[I)I`; `objFromNull(Z[I)I`; `objFromNullUnused(Z[I)I`; `upcastRow([[I)I` | test/cast: 10,12,14,16,18,51 |
| `tests/fixtures/review/M3-T1a/Stacks.asm` | `dup2x1Ref(I[II)I`; `dup2x2Form3(J[JI)J`; `dup2x2Form4([JIJJ)J`; `dupx1Ref([I[I)I`; `swapRefs([I[I)I`; `deepByte(I)B`; `aastoreMismatch([[J[I)V`; `aaloadNull(I)I` | test/cast: 13,18,83,157 |
| `tests/fixtures/review/M3-T1a/Stores.asm` | `boolStore(I)I`; `byteStore(I)I`; `charStore(I)I`; `shortStore(I)I`; `boolParam([ZII)I`; `byteRet(I)B`; `shortRet(I)S`; `charRet(I)C`; `boolRet(I)Z`; `narrowIstore(B)I`; `narrowIinc(B)I`; `narrowSlotReuse(BI)I`; `alenAssign([I[I)I`; `alenPop([I)I`; `readPop([II)I`; `newPop(I)I`; `multiOne(I)[I`; `multiThree(III)[[[J`; `multiFewer(I)[[I`; `multiFloat(I)I`; `multiClass(II)I`; `multiClassFewer(I)I`; `newFloat(I)I` | test/cast: 8,9,10,11,13,14,15,16,17,18,19,23,25,27,29,33,37,41,45,58,69,80,91,112,116,120,124,128,136,141,183,190,195,202,207,213,220,226 |
| `tests/fixtures/review/M3-T1a/expected/assembler/MergeStack.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 36 |
| `tests/fixtures/review/M3-T1a/expected/assembler/NullShapes.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,38,57,150,289 |
| `tests/fixtures/review/M3-T1a/expected/assembler/Stacks.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,19 |
| `tests/fixtures/review/M3-T1a/expected/assembler/Stores.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 59,71,94,106,129,141,164,171,179,186,194,210,230,246,262,292,299,333,345 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Alias.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 45 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Calls.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,27,30,34,37,41,62,110,137,153 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Fresh.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 176 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Multi.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,59 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Narrow.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 95,129,166,214,230,245,281,296,312,346,361,382 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Nulls.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 82,160,219,291,381,412,481,550 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Order.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 122,140,183 |
| `tests/fixtures/review/M3-T1a/expected/ecj/Refusals.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 9,13,20,27,67,173 |
| `tests/fixtures/review/M3-T1a/expected/javac/Alias.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 45 |
| `tests/fixtures/review/M3-T1a/expected/javac/Calls.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,27,30,34,37,41,62,110,137,153 |
| `tests/fixtures/review/M3-T1a/expected/javac/Fresh.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 180 |
| `tests/fixtures/review/M3-T1a/expected/javac/Multi.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,59 |
| `tests/fixtures/review/M3-T1a/expected/javac/Narrow.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 95,129,166,214,230,245,281,296,312,346,361,382 |
| `tests/fixtures/review/M3-T1a/expected/javac/Nulls.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 82,160,219,291,381,412,481,550 |
| `tests/fixtures/review/M3-T1a/expected/javac/Order.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 122,140,183 |
| `tests/fixtures/review/M3-T1a/expected/javac/Refusals.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 9,13,20,27,67,177 |
| `tests/fixtures/review/M3-T1a/expected/kotlinc/Intrinsics.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 251,411,452,559 |
| `tests/fixtures/review/M3-T1a/programs/Aastore.asm` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M3-T1a/programs/Alias.java` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M3-T1a/programs/Intrinsics.asm` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M3-T1a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 14,21,38 |
| `tests/fixtures/review/M3-T1c/Deferred.java` | `lenOfNew(I)I`; `callsLenOfNew(I)I`; `callsCaller(I)I`; `plain(I)I`; `callsPlain(I)I`; `i2bBody(I)I`; `callsI2b(I)I`; `ofChar(C)I`; `retShort(I)S`; `boolOk(Z)I`; `retBool(I)Z`; `callsBoolOk(I)I`; `longOnly(J)J`; `nullLocal(I)I`; `callsNullLocal(I)I`; `arr(I)[I`; `v()V`; `viaTwo(I)I`; `callsViaTwo(I)I`; `callsArr(I)I`; `callsV(I)I`; `callsRetShort(I)I` | test/cast: 8,10,12,14,15,16,17,18,19,20,21,22,26,27,28,29,32,33,34,39,43 |
| `tests/fixtures/review/M3-T1c/Depth.java` | `readIdx([II)I`; `readIdx63([II)I`; `rowIdx([[III)I`; `storeIdx([III)V`; `storeVal([III)V`; `make(I)[I`; `makeLong(I)[J`; `gridFirst(II)[[I`; `gridSecond(II)[[I`; `gridBoth(II)[[I`; `cubeMiddle(III)[[[J`; `narrowB(I)I`; `narrowS(I)I`; `narrowC(I)I`; `retB(I)B`; `retS(I)S`; `retC(I)C`; `retZ(I)Z`; `lenDeep([II)I`; `lenDivisor([II)I`; `callDeep(II)I`; `deep(I)I`; `nullDeepIdx(I)I`; `nullDeepLen(I)I` | test/cast: 17,18,19,21,23,25,27,28,29,30,31,32,33,36,37,38,39,42 |
| `tests/fixtures/review/M3-T1c/Kt.kt` | `first([I)I`; `firstOrNeg([I)I`; `lenOrZero([I)I`; `bang([I)I`; `fill([II)V`; `sumTo([II)I`; `mk(I)[I`; `swap([III)V`; `lastByte([B)I`; `countTrue([Z)I`; `cell([[III)I`; `elvisChain([I[I)I`; `whenNull([I)I`; `copyFirst([I[I)V`; `nothing([I)V` | library/default arm: 29,42; test/cast: 15,29 |
| `tests/fixtures/review/M3-T1c/NullTable.asm` | `ialoadNull(I)I`; `laloadNull(I)J`; `baloadNull(I)I`; `caloadNull(I)I`; `saloadNull(I)I`; `iastoreNull(II)V`; `lastoreNull(IJ)V`; `bastoreNull(II)V`; `castoreNull(II)V`; `sastoreNull(II)V`; `lenNull()I`; `dupNullTwice(I)I`; `swapNullUnder([II)I`; `storeNullOneType(I)[J`; `storeNullNoType(I)I`; `storeNullThenLoadNull(I)[B`; `returnNull()[[S`; `aastoreNull([[JI)V`; `ifnullNull()I`; `ifnonnullNull()I`; `nullUnderDupX2([[II)[I`; `flushNullNoVar(ZI)I`; `flushNullVar(Z[C)I`; `nullArgDeep(I)I`; `aaloadNull(I)I`; `aastoreNullArray(I[I)V`; `storeNullTwoTypes(Z)I`; `flushNullTwoTypes(I)I` | test/cast: 8,9,10,11,12,13,14,15,16,17,19,21,25,26,44,49,50,58,62,81,87,93,99,105,111,118,125,132,139,151,174,186,192,235,260,329,343,361 |
| `tests/fixtures/review/M3-T1c/README.md` | whole-file/probe (no `method:` selector) | library/default arm: 45; test/cast: 44,51 |
| `tests/fixtures/review/M3-T1c/Refusals.asm` | `newFloat(I)I`; `newDouble(I)I`; `anew(I)I`; `multiFewer(I)I`; `multiFloatOne(I)I`; `multiClass(I)I`; `multiClassFewer(I)I`; `ldcAlone(I)I`; `ldcBeforeCheckNotNull([I)I`; `ldcBeforeNop([I)I`; `ldcAtTarget([II)I`; `ldcOtherDescriptor([I)I`; `ldcOtherOwner([I)I`; `checkNotNullTwoArgs([I)I`; `floatParam(F)I`; `floatArrayParam([[F)I`; `classArrayReturn(I)[Ljava/lang/Object;`; `acmp([I[I)I`; `deadAfterReturn([I)I`; `aastoreMismatch([[J[I)V`; `aastoreDepth([[[I[I)V`; `aastoreRow([[I[I)V`; `aastoreCube([[[J[[J)V`; `multiOne(I)[I`; `multiThree(III)[[[J`; `paramNarrow(BSC)I`; `textEntry([I)I`; `checkNotNullBare([I)I`; `expressionValue([I)I` | test/cast: 8,10,12,14,16,18,20,22,39,43,65,69,73,86,87,88,94,95,108,113,119,125,131,137,143,150,156,216,224,274,279,286,318 |
| `tests/fixtures/review/M3-T1c/Shapes.asm` | `arrayResultCycle(I)I`; `intResultCycle(I)I`; `objectStoredCycle(I)I`; `objectStoredReducible(I)I`; `floatPoppedCycle(I)I`; `rowOfObjectsCycle(I)I`; `nullArgCycle(I)I`; `arrayArgReducible([II)I`; `doubleResultCycle(I)I`; `objectAtJoin(I)I`; `arrayStoredCycle(I)I`; `floatPopBlockCycle(I)I` | test/cast: 8,11,13,15,17,19,21,28,30,32,35,50,54,59,63,67,71,75,83,85,102,104,120,124,136,144,148,160,168,172,184,192,194,203,208,221,226,241,266,271,284,286 |
| `tests/fixtures/review/M3-T1c/expected/assembler/NullTable.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,35,54,73,92,111,138,162,200,219,274,293,326,373,392,411,423,449,461 |
| `tests/fixtures/review/M3-T1c/expected/assembler/OrderAnalysis.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M3-T1c/expected/assembler/OrderMergeLen.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M3-T1c/expected/assembler/Refusals.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 81,103,132,139,187,194,202,209,217,233,253,260,267,296 |
| `tests/fixtures/review/M3-T1c/expected/assembler/Shapes.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,37,44,51,60,64,68,71,73,78,82,86,95,102,109,121,128,131,137,140,142,147,150,154,158,162 |
| `tests/fixtures/review/M3-T1c/expected/ecj/Deferred.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,33,60,70,76,98,103,113,118,129,130,135,145,150,160,165,175,180,190,195,208,218,223,235,264,276,301,316,328,349,371,381 |
| `tests/fixtures/review/M3-T1c/expected/ecj/Depth.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,18,23,45,57,79,99,151,169,187,202,217,232,253,309,324,339,354 |
| `tests/fixtures/review/M3-T1c/expected/javac/Deferred.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,33,60,70,76,98,103,113,118,129,130,135,145,150,160,165,175,180,190,195,208,218,223,235,264,276,301,316,328,353,375,385 |
| `tests/fixtures/review/M3-T1c/expected/javac/Depth.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,18,23,45,57,79,99,151,169,187,202,217,232,253,309,324,339,354 |
| `tests/fixtures/review/M3-T1c/expected/kotlinc/Kt.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 288 |
| `tests/fixtures/review/M3-T1c/expected/lean/ecj/Deferred.Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,25,37,44,56,72,77,82,86,92,103,108,112,117,121,131,136,141,146,150,155 |
| `tests/fixtures/review/M3-T1c/expected/lean/javac/Deferred.Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,25,37,44,56,72,77,82,86,92,103,108,112,117,121,131,136,141,146,150,155 |
| `tests/fixtures/review/M3-T1c/programs/OrderAnalysis.asm` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M3-T1c/programs/OrderFails.asm` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M3-T1c/programs/OrderMergeLen.asm` | whole-file/probe (no `method:` selector) | test/cast: 1,3,4,7 |
| `tests/fixtures/review/M3-T1c/programs/OrderRows.asm` | whole-file/probe (no `method:` selector) | test/cast: 5,7 |
| `tests/fixtures/review/M3-T1c/programs/OrderScan.asm` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M3-T1c/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 123 |
| `tests/fixtures/review/M3-T1c/tools/Judge.java` | whole-file/probe (no `method:` selector) | dispatch: 233,235; test/cast: 116,165,196,197,232,233,238,255,260,261,268,281,282,289,331,359,360,442,467,468,482,492,507,550,592,631 |
| `tests/fixtures/review/M3-T2/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 5,6; test/cast: 4,25 |
| `tests/fixtures/review/M3-T2/cases.txt` | whole-file/probe (no `method:` selector) | test/cast: 201 |
| `tests/fixtures/review/M3-T2/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 139; test/cast: 9 |
| `tests/fixtures/review/M3-T2/tools/Probe.java` | whole-file/probe (no `method:` selector) | test/cast: 11,17,35,36,37,38,41,42,43,44,45,46,47,50,51,54,55,59,62,64,67,69,70,71,74,76,77,80,82,83,84,87,89,90,91,94,95,98,99,102,103,106,107,108,111,112,117,118,119,121,122,123,126,128,131,133,137,139,140,142,145,147,150,152,155,157,158,163,165,166,170,171,172,173,174,177,178,179,180,181,182,183,184,187,189,190,191,192,193,196,198,199,200,201,204,206,207,209,250,251,252 |
| `tests/fixtures/review/M3-T2/tools/Runtime.lean` | whole-file/probe (no `method:` selector) | test/cast: 6 |
| `tests/fixtures/review/M3-T3a/AllocAgain.java` | `perIter(I)I`; `moveEach([[II)V`; `rereadRow([[II)V`; `innerFresh(II)I`; `keepFirst([II)I`; `keepNull(I)I`; `copyBefore([II)I`; `outerHold([II)I`; `withContinue([II)I`; `keptAfterBreak([II)I`; `holdFreshOfOther(I)I` | test/cast: 9,15,21,41 |
| `tests/fixtures/review/M3-T3a/Closure.java` | `good(I)I`; `nullArmGood(I)I`; `fact(I)I`; `bad(I)I`; `badRet(I)I`; `cycB(I)I`; `ownAndDead([[II)I`; `twoDead(I)I`; `cycA(I)I`; `nullArmCall(I)I`; `callerOfNullArm(I)I` | test/cast: 9,10,11,13,18,23,34,36,38,40,42,44,46,48,53,104 |
| `tests/fixtures/review/M3-T3a/DeadArm.java` | `nullTest([I)I`; `moveBothArms([[I[I)V`; `deadReturnArm([I[I)I`; `deadArmWrites([I[I)V`; `nullOfNull(I)I`; `moveInDeadArm([[I[I)V`; `nullStoreDead([[I[I)V`; `defensive([I)I`; `nullAfterAssign([II)I`; `deadNullReturn([I)[I` | test/cast: 13,42,43,124 |
| `tests/fixtures/review/M3-T3a/DeadCall.java` | `good(I)I`; `liveCall(I)I`; `afterNpeGood(I)I`; `bad(I)I`; `deadArmCall([II)I`; `afterNpe(I)I`; `callerOfDead(I)I` | test/cast: 9,10,11,12,19,21,23,25,27,38,62,70,85 |
| `tests/fixtures/review/M3-T3a/JoinLen.java` | `twoParams([[I[I[II)V`; `threeWay([[I[I[II)V`; `sameParam([[I[I[II)V`; `lenOfParamInLoop([[I[II)V`; `loopRebind([[I[I[II)V`; `rowArm([[I[II)V`; `usedAfter([[I[I[II)I`; `deadRebind([[I[I[I)V`; `swapBefore([[I[I[II)V`; `freshArm([[I[II)V` | test/cast: 43 |
| `tests/fixtures/review/M3-T3a/LoopPass.java` | `contSame([[II)V`; `stableRebind([[II)V`; `retInLoop([[I[[III)[I`; `storeInLoop([[I[[III)V`; `nested([[I[[III)[I`; `killInLoop([[I[[III)V`; `contRebind([[II)V`; `breakJoin([[II)V` | test/cast: 67,68,82,83 |
| `tests/fixtures/review/M3-T3a/MoveChain.java` | `freshIntoFresh([[[II)V`; `rowFollows([[[I)V`; `retRowOfFresh(I)[I`; `moveIntoFreshThenReturn(I)[[I`; `twoLevels([[[II)V`; `retAfterMove([[I)[I`; `retPartMoved([[[I)[[I`; `partStored([[I)[[I`; `moveTwiceViaCopy([[I)V`; `rowOfParamIntoFresh([[I)[[I` | test/cast: 11,13 |
| `tests/fixtures/review/M3-T3a/NullFlow.java` | `afterSureNpe([[I)V`; `nullThenAssign([II)I`; `nullCopy(I)I`; `retNullDead([I)[I`; `storeNullDead([[II)V`; `nullThenCheck(I)I`; `freshRows(II)I`; `maybeNullTested([II)I`; `loopNull([II)I`; `maybeNullRowStore([[I[II)V`; `nullRowRead([[II)I` | test/cast: 11,14,15,59,70 |
| `tests/fixtures/review/M3-T3a/OuterSend.java` | `breakBlockOk([[III)V`; `contOuterOk([[III)V`; `breakBlock([[I[[III)V`; `breakBlockNested([[I[[III)V`; `contOuter([[I[[III)V`; `preAndLoop([[I[[III)V`; `loopExit([[I[[III)V` | test/cast: 39,45 |
| `tests/fixtures/review/M3-T3a/expected/ecj/AllocAgain.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,3,5,9 |
| `tests/fixtures/review/M3-T3a/expected/ecj/Closure.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,7,8,9,11 |
| `tests/fixtures/review/M3-T3a/expected/ecj/DeadArm.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M3-T3a/expected/ecj/DeadCall.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,7 |
| `tests/fixtures/review/M3-T3a/expected/ecj/MoveChain.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,7 |
| `tests/fixtures/review/M3-T3a/expected/ecj/NullFlow.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,6,9 |
| `tests/fixtures/review/M3-T3a/expected/javac/AllocAgain.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,3,5,9 |
| `tests/fixtures/review/M3-T3a/expected/javac/Closure.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,7,8,9,11 |
| `tests/fixtures/review/M3-T3a/expected/javac/DeadArm.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M3-T3a/expected/javac/DeadCall.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,7 |
| `tests/fixtures/review/M3-T3a/expected/javac/MoveChain.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,7 |
| `tests/fixtures/review/M3-T3a/expected/javac/NullFlow.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,6,9 |
| `tests/fixtures/review/M3-T3a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 45 |
| `tests/fixtures/review/M3-T3a/tools/Probe.java` | whole-file/probe (no `method:` selector) | test/cast: 128,145,398,407,474,477,478,491,494,521,580,595 |
| `tests/fixtures/review/M3-T3b/Assigned.java` | `viaSwitch([[II)V`; `viaLoopBreak([[II)V`; `viaBothArms([[II)V`; `viaLoopReturn([[II)I`; `assignedAfterNpe([[I)V`; `assignedInDeadArm([I[[I)V`; `loopVarOnlyInLoop([[II)V` | test/cast: 95 |
| `tests/fixtures/review/M3-T3b/Callees.java` | `callerOk(I)I`; `callee(JI)J`; `callerInLoop([II)I`; `caller(I)I`; `rejectedCallee(I)I`; `callerOfCaller(I)I` | test/cast: 9,10,13,15,17,22,24,32,46 |
| `tests/fixtures/review/M3-T3b/Lengths.java` | `lenThenReassign([[I[I[I)V`; `rowOfFresh(I)[I`; `movedIntoFreshThenReturned(I)[I`; `deadArmWrite([I[I)V`; `onlyTested([II)I`; `copy([I)[I`; `moveOnly([[III)V`; `lenReassignedDead([[I[I[I)V`; `ownLenRebound([[I[[I)V`; `moveSlotLen([[I)V`; `nullThenFill([[I)V`; `retNull(I)[I`; `aliasStore([[I[I)V` | test/cast: 10,12,35 |
| `tests/fixtures/review/M3-T3b/OverloadScalar.java` | `f(I)I`; `f(IJ)I`; `f(Z)I`; `g(I)I`; `g(II)I`; `h(I)I` | test/cast: 9,10,11,12,13,15,18,27 |
| `tests/fixtures/review/M3-T3b/README.md` | whole-file/probe (no `method:` selector) | test/cast: 42,57,59 |
| `tests/fixtures/review/M3-T3b/Shapes.kt` | `whenRows([[II)V`; `contOuterOk([[III)V`; `loopMove([[II)V`; `whenTwo([[II)V`; `contOuter([[III)V`; `doWhileMove([[II)V` | library/default arm: 34,44 |
| `tests/fixtures/review/M3-T3b/Switches.java` | `sameInEveryArm([[II)V`; `fallThroughMove([[II)V`; `switchInLoop([[II)V`; `lenSelector([[I[I)I`; `freshFromArms(I)[I`; `onlyDefaultLeaves([[II)V`; `twoArms([[II)V`; `fallThroughTwo([[II)V`; `switchInLoopStale([[II)V`; `maybeNullArm([II)I` | test/cast: 14 |
| `tests/fixtures/review/M3-T3b/expected/ecj/Callees.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6 |
| `tests/fixtures/review/M3-T3b/expected/ecj/Hazards.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M3-T3b/expected/ecj/Lengths.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 8,12,13 |
| `tests/fixtures/review/M3-T3b/expected/ecj/LimitNest.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M3-T3b/expected/ecj/Overload.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M3-T3b/expected/ecj/OverloadScalar.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6 |
| `tests/fixtures/review/M3-T3b/expected/ecj/Switches.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M3-T3b/expected/javac/Callees.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6 |
| `tests/fixtures/review/M3-T3b/expected/javac/Hazards.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M3-T3b/expected/javac/Lengths.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 8,12,13 |
| `tests/fixtures/review/M3-T3b/expected/javac/LimitNest.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M3-T3b/expected/javac/Overload.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M3-T3b/expected/javac/OverloadScalar.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6 |
| `tests/fixtures/review/M3-T3b/expected/javac/Switches.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M3-T3b/tools/Judge.java` | whole-file/probe (no `method:` selector) | test/cast: 151,162,211,238,337,347,360,362,407,410,435,455,458,460,461,514,519,521,523,544,559,562,565,589,608,613,617,625,629,637,805,814,881,884,885,898,901,928,978,993 |
| `tests/fixtures/review/M3-T3c/README.md` | whole-file/probe (no `method:` selector) | test/cast: 15,23,51 |
| `tests/fixtures/review/M3-T3c/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 26,61,156,164,170,171,200,203,208,209,212,216,217,218,226,230,281,307,308,322 |
| `tests/fixtures/review/M3-T3c/tools/Manifests3c.java` | whole-file/probe (no `method:` selector) | test/cast: 119,137,152,165,168,183,184,185,186,187,188,192,200,201,206,221,222,224,255,260,267,297,324,396,398,400,416,425,427,434,463,468,471,474,488,495,499,502,520,523,540,541,542,543,544,545,546,547,548,558,562,567,571,583,596 |
| `tests/fixtures/review/M3-T3c/tools/headers.py` | whole-file/probe (no `method:` selector) | test/cast: 7,59,105,127,134,223 |
| `tests/fixtures/review/M3-T3c/tools/pick.py` | whole-file/probe (no `method:` selector) | test/cast: 22 |
| `tests/fixtures/review/M3-T4a/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 9,14; test/cast: 4,7,63,71,76 |
| `tests/fixtures/review/M3-T4a/documents/Mixed1.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,24,29,51,56,66 |
| `tests/fixtures/review/M3-T4a/documents/Mixed2.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,23,32,54,59,93,108,129,140,145,156,157 |
| `tests/fixtures/review/M3-T4a/documents/Mixed3.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,23,32,77 |
| `tests/fixtures/review/M3-T4a/reads` | whole-file/probe (no `method:` selector) | test/cast: 3,4 |
| `tests/fixtures/review/M3-T4a/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 26,166,177,178; test/cast: 2,5,9,175 |
| `tests/fixtures/review/M3-T4a/tools/BuilderDocs.java` | whole-file/probe (no `method:` selector) | test/cast: 29 |
| `tests/fixtures/review/M3-T4a/tools/CheckerFacts.java` | whole-file/probe (no `method:` selector) | test/cast: 20,24,46,47,85,90,93,106,109,151,157,158 |
| `tests/fixtures/review/M3-T4a/tools/Flow.java` | whole-file/probe (no `method:` selector) | test/cast: 64,86,89,108,144,160,167,195,207,208,216,452,465,492 |
| `tests/fixtures/review/M3-T4a/tools/Reemit3.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 166; test/cast: 17,23,43,53,58,65,67,76,166,216,217,218,219,220,302,326,348,350,352,393,454,519,520,575,579,580,626,662,678,722,724,725,726,729,736,796,797,803,826,857,858,862,863,877,878,913,956,1076,1080,1083,1088,1344,1414,1418,1420,1421 |
| `tests/fixtures/review/M3-T4b/Arrs.kt` | `fillTwo([I[II)V`; `rows([[II)I`; `sizeOrNeg([I)I`; `whenElem([II)I`; `early([II)I`; `bytes([BI)I`; `unitWrite([II)V`; `fresh(I)[I`; `swapRows([[I)V` | library/default arm: 35; test/cast: 17 |
| `tests/fixtures/review/M3-T4b/Checks.java` | `deadRead(I)I`; `deadStore(I)I`; `deadRowStore(I)V`; `deadAllocUse(I)I`; `deadArm([I)I`; `deadArmStore([II)V`; `newsize(I)I`; `newsizeTwo(II)I`; `idxThenDiv([III)I`; `divThenIdx([III)I`; `idxOfIdx([I[II)I`; `sizeFromElem([II)I`; `nestedChecks([[III)I`; `storeChecks([[IIII)V`; `lenOfNullDead(I)I` | test/cast: 9,10,11,15,18,20,29,40 |
| `tests/fixtures/review/M3-T4b/Moves.java` | `freshReturnedAfterWrites(I)[I`; `freshGridReturned(I)[[I`; `moveIntoFreshThenRow(I)I`; `threeDeep([[[III)V`; `longFresh(I)[J`; `moveInBothArms([[III)I`; `moveThenReadOldLocal([[II)I`; `freshCopiedThenMoved([[I)I`; `returnRowOfParam([[II)[I` | test/cast: 9,11,13,16 |
| `tests/fixtures/review/M3-T4b/Names.java` | `globals([I[IIII)I`; `temporaries(IIIIII)[I`; `lenTaken([I)I`; `rowArrTaken([[II)I`; `fuel([II)I` | test/cast: 9 |
| `tests/fixtures/review/M3-T4b/Narrow.java` | `byteOps([BII)I`; `shortOps([SII)I`; `charOps([CI)I`; `boolOps([ZI)Z`; `mixed(SCB)S`; `charRet(CI)C`; `byteRet(BI)B`; `longArr([JIJ)J`; `longGrid(II)[[J`; `cube(III)I`; `byteGrid(I)[[B`; `sumBytes([B)I`; `countTrue([Z)I`; `charGrid([[CII)I`; `shortVoid([SS)V` | test/cast: 13,14,15,17,19,21 |
| `tests/fixtures/review/M3-T4b/Snapshots.java` | `copyLenAfterWrite([I)I`; `rowLenAfterWrite([[I)I`; `lenInIndex([[I[I)I`; `aliasTwoLocals([[I)I`; `nullLocalTested([II)I`; `paramNullTest([II)I`; `checkOrder([III)I`; `lenOfFreshAfterMove([[I)I`; `moveThenWriteViaSlot([[II)I`; `rowOfFreshRead(I)I`; `copyOfCopy([[II)I`; `rebindLenJoin([I[II)I`; `maybeNullUse([II)I`; `storeNullRow([[I)V`; `snapshotOfMovedRow([[I)I` | test/cast: 18 |
| `tests/fixtures/review/M3-T4b/round2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 28,29 |
| `tests/fixtures/review/M3-T4b/round2/cmp3b.py` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/review/M3-T4b/round2/run-all.sh` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M3-T6/README.md` | whole-file/probe (no `method:` selector) | test/cast: 28,44,84 |
| `tests/fixtures/review/M3-T6/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 25,26,30,149,156 |
| `tests/fixtures/review/M3-T6/tools/attribution.txt` | whole-file/probe (no `method:` selector) | test/cast: 14,15,26,35,36,37,42,47,49,50,54,55,56,64,70,71,72,73,74,75,76,77 |
| `tests/fixtures/review/M3-T6/tools/expected/Right.evidence.json` | whole-file/probe (no `method:` selector) | test/cast: 6,7,8,9,10 |
| `tests/fixtures/review/M3-T6/tools/probes/Old.java` | `half(D)D`; `full(D)D`; `tryCatch(II)I`; `tryCatch2(II)I`; `syncInt(I)I` | test/cast: 9,11,13,15,16,17,22,24 |
| `tests/fixtures/review/M3-T6/tools/probes/Right.java` | `half(D)D`; `full(D)D`; `tryCatch(II)I`; `tryCatch2(II)I`; `syncInt(I)I` | test/cast: 9,11,13,15,16,17,24 |
| `tests/fixtures/review/M3-T6/tools/probes/Wrong.java` | `plain(II)I`; `wrongCode(II)I`; `partial(II)I`; `missing(D)D`; `invented(D)D`; `detailOnBare(II)I`; `wrongDetail(II)I` | test/cast: 9,11,13,15,17,19,21,22,31 |
| `tests/fixtures/review/M3-T6/tools/results.py` | whole-file/probe (no `method:` selector) | dispatch: 49; test/cast: 16,64,104,111,149,270,276,286,381,390,392,437 |
| `tests/fixtures/review/M4-F2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 36 |
| `tests/fixtures/review/M4-F2/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 35 |
| `tests/fixtures/review/M4-F2/tools/Refusals2.java` | whole-file/probe (no `method:` selector) | dispatch: 758,814,971,1162,1166,1173; hierarchy/nest: 364,405,965,1159; test/cast: 109,281,304,307,308,309,530,565,566,567,568,569,573,575,588,596,598,606,638,640,655,661,662,667,683,690,691,698,699,720,771,870,899,925,926,927,928,931,936,949,962,972,974,983,984,988,1023,1035,1036,1037,1040,1055,1197,1218,1222,1231,1235,1274,1275,1276,1283,1285,1286,1319,1322 |
| `tests/fixtures/review/M4-F4/README.md` | whole-file/probe (no `method:` selector) | test/cast: 7,33 |
| `tests/fixtures/review/M4-F4/expected/emit-inputs.tsv` | whole-file/probe (no `method:` selector) | test/cast: 3,4,5,6,7,9,10,11,15,16,17,18,19,21,22 |
| `tests/fixtures/review/M4-F4/expected/emit-run.tsv` | whole-file/probe (no `method:` selector) | test/cast: 2,3,4,5,6,8,9,10,14,15,16,17,18,20,21 |
| `tests/fixtures/review/M4-F4/expected/own.tsv` | whole-file/probe (no `method:` selector) | test/cast: 7,37 |
| `tests/fixtures/review/M4-F4/expected/stat.tsv` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M4-F4/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 48 |
| `tests/fixtures/review/M4-F4/tools/F4Emit.java` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-F4/tools/Plant4.java` | whole-file/probe (no `method:` selector) | test/cast: 60,63,67 |
| `tests/fixtures/review/M4-F4/tools/Statics4.java` | whole-file/probe (no `method:` selector) | test/cast: 4,9,66,71 |
| `tests/fixtures/review/M4-F4/tools/dumps4.py` | whole-file/probe (no `method:` selector) | test/cast: 80,95,226 |
| `tests/fixtures/review/M4-F4/tools/patches4.py` | whole-file/probe (no `method:` selector) | test/cast: 37,38,39,128,144,145,176 |
| `tests/fixtures/review/M4-F4/tools/power4.py` | whole-file/probe (no `method:` selector) | test/cast: 95 |
| `tests/fixtures/review/M4-F4/tools/probes4.py` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M4-T15a/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 12; test/cast: 49 |
| `tests/fixtures/review/M4-T15a/expected/pins.txt` | whole-file/probe (no `method:` selector) | test/cast: 976,977,978,979,980,981,982,983,984,985,986,987,988,989,990,991,992,993,994,995,996,997,998,999,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1046,1047,1048,1049,1050,1051,1052,1053,1054,1055,1056,1057,1058,1059,1060,1061,1062,1063,1064,1065,1066,1067,1068,1069,1070,1071 |
| `tests/fixtures/review/M4-T15a/probes.jsonl` | whole-file/probe (no `method:` selector) | test/cast: 2,6,11,33,38,39,40,42 |
| `tests/fixtures/review/M4-T15a/reads` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T15a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 28,130,148 |
| `tests/fixtures/review/M4-T15a/tools/CodecJudge.java` | whole-file/probe (no `method:` selector) | test/cast: 17,47,48,50,51,52,54,61,62,94 |
| `tests/fixtures/review/M4-T15a/tools/Review15a.java` | whole-file/probe (no `method:` selector) | test/cast: 42,114,140,151,187,200,201,202,244,266,268,269,298 |
| `tests/fixtures/review/M4-T15a/tools/codec2.py` | whole-file/probe (no `method:` selector) | test/cast: 38,80,336,373,398,470,477,488,490,505,507,517,521 |
| `tests/fixtures/review/M4-T15b/README.md` | whole-file/probe (no `method:` selector) | test/cast: 21,30,32,43,46,58,60,76 |
| `tests/fixtures/review/M4-T15b/java/rb/Big.java` | whole-file/probe (no `method:` selector) | test/cast: 7 |
| `tests/fixtures/review/M4-T15b/java/rb/BigRefs.java` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M4-T15b/java/rb/Rows.java` | whole-file/probe (no `method:` selector) | test/cast: 7 |
| `tests/fixtures/review/M4-T15b/java/rb/RowsArg.java` | whole-file/probe (no `method:` selector) | test/cast: 9 |
| `tests/fixtures/review/M4-T15b/java/rg/GH.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/review/M4-T15b/java/rg/GSame.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/review/M4-T15b/java/rg/GShare.java` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T15b/java/rv/Q.java` | whole-file/probe (no `method:` selector) | test/cast: 10 |
| `tests/fixtures/review/M4-T15b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 16,32 |
| `tests/fixtures/review/M4-T15b/tools/Probe15b.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 530; test/cast: 188,276,278,279,281,282,283,288,313,399,402,403,407,455,488,489,495,497,504,506,509,556,557,564,565,566,567,568,570,572,574,575,576,577,578,583,584,593,594,606,607,613,614,617,621,623,637,638,639,650,652,658,660,662,663,668,691,728,744 |
| `tests/fixtures/review/M4-T15b/tools/classsets.py` | whole-file/probe (no `method:` selector) | test/cast: 20,21,23,26 |
| `tests/fixtures/review/M4-T16b/README.md` | whole-file/probe (no `method:` selector) | dispatch: 22; test/cast: 24 |
| `tests/fixtures/review/M4-T16b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 25 |
| `tests/fixtures/review/M4-T16b/tools/ClassSet16.java` | whole-file/probe (no `method:` selector) | dispatch: 238,264; test/cast: 34,85,336 |
| `tests/fixtures/review/M4-T16b/tools/Probes16.java` | whole-file/probe (no `method:` selector) | dispatch: 181,184,185,186,211,212; test/cast: 19,181,188,189,191,192,199,200,202,214,215 |
| `tests/fixtures/review/M4-T16b/tools/Review16.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 165; test/cast: 40,46,112,121,211,213,215,230,240,241,242,243,255,307,320,424,455,485,523 |
| `tests/fixtures/review/M4-T16c/KLeafRoutes.kt` | `useKCtr`; `tickK`; `frameK`; `KCtr#<init>(I)V`; `KCtr#next()I`; `KFrame#<init>(I)V`; `KFrame#k2()I`; `useKOpen`; `useKSub` | dispatch: 8; test/cast: 12,14 |
| `tests/fixtures/review/M4-T16c/LeafOpenShapes.java` | `useExt(Lreview/Ext;)I`; `useExtSub(Lreview/ExtSub;)I`; `useTail(Lreview/Tail;)I`; `useMid(Lreview/Mid;)I`; `useAbs(Lreview/Abs;)I`; `useShape(Lreview/Shape;)I`; `useAnon(Lreview/Anon;)I`; `mkAnon()V`; `useLoc(Lreview/Loc;)I`; `mkLoc()V`; `useBase2(Lreview/Base2;)I`; `tickExt(Lreview/Ext;)I`; `Ext#<init>()V`; `Ext#get()I` | emitted form: 1 |
| `tests/fixtures/review/M4-T16c/LeafRecordSuper.asm` | `useQ(Lreview/Q;)I`; `Q#<init>(I)V`; `useR(Lreview/R;)I`; `R#<init>(I)V` | test/cast: 10,15,41,68 |
| `tests/fixtures/review/M4-T16c/LeafRoutes.java` | `useCtr(Lreview/Ctr;)I`; `setCtr(Lreview/Ctr;I)V`; `tick(Lreview/Ctr;)I`; `frameK(Lreview/Frame;)I`; `outerZ(Lreview/Outer;)I`; `segX(Lreview/Seg;)I`; `holdK(Lreview/Hold;)I`; `ctrSumNew(I)I`; `callsInside(I)I`; `callsDeep(I)I`; `mutA(I)I`; `mutB(I)I`; `sumLPt(Lreview/LPt;)I`; `retLPt(Lreview/LPt;)Lreview/LPt;`; `scalar(I)I`; `copyCtr(Lreview/Ctr;Lreview/Ctr;)V`; `Ctr#<init>(I)V`; `Ctr#next()I`; `Ctr#plus(II)I`; `LPt#<init>(II)V`; `Frame#<init>(I)V`; `Frame#getK()I`; `Outer#<init>(I)V`; `Seg#<init>(Lreview/LPt;)V`; `Box#<init>(I)V`; `Hold#<init>(I)V` | dispatch: 8; emitted form: 1; test/cast: 16,17,18,19,21,25,27,29,30,31,33,35,36,43,46,50 |
| `tests/fixtures/review/M4-T16c/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 27 |
| `tests/fixtures/review/M4-T16c/expected/cases.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,3,5,8,10,11,13,20,21,38,39,41,44,45,49,56,58,59,60,61,62,64,71,72,73 |
| `tests/fixtures/review/M4-T16c/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 25; test/cast: 28,138 |
| `tests/fixtures/review/M4-T16c/tools/Facts16.java` | whole-file/probe (no `method:` selector) | test/cast: 20,25,42 |
| `tests/fixtures/review/M4-T16c/tools/Kinds.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 2,23 |
| `tests/fixtures/review/M4-T16c/tools/cases16.py` | whole-file/probe (no `method:` selector) | dispatch: 62,105,138,140; test/cast: 67,68,69,71,73,83,85,88,119,124,126,140,141,142 |
| `tests/fixtures/review/M4-T16c/tools/judge16.py` | whole-file/probe (no `method:` selector) | test/cast: 60,86,129,196 |
| `tests/fixtures/review/M4-T16c/tools/leaf16.py` | whole-file/probe (no `method:` selector) | dispatch: 119,120; test/cast: 107 |
| `tests/fixtures/review/M4-T16c/tools/shapes/KShapes.kt` | whole-file/probe (no `method:` selector) | hierarchy/nest: 8 |
| `tests/fixtures/review/M4-T16c/tools/shapes/Shapes.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 21; test/cast: 8 |
| `tests/fixtures/review/M4-T16d/expected/cases.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,7,8,9,10,11,12,18,21,22,23,24,25,26,27,31,32,33,34,35,36,37,38,39,40,46,47,48,49,50,51,52,67,68,69,70,71,72,91,92,98,99,100,101,102,109,110,111,112,113,114,121,142,143,144,145,149,150,151,152,153,154,155,156,157,158,160,161,162,163,174,175,176,177,178,179,180,181,182,183,184 |
| `tests/fixtures/review/M4-T16d/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 22,25,26,27,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,78,79,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,136,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,165,166,167,168,169,170,175,176,177,178,179,180,181,182,183 |
| `tests/fixtures/review/M4-T16d/tools/judge16d.py` | whole-file/probe (no `method:` selector) | dispatch: 152,153; test/cast: 26,224,241,260,271,276 |
| `tests/fixtures/review/M4-T16d/tools/plants16d.py` | whole-file/probe (no `method:` selector) | test/cast: 3,79,83 |
| `tests/fixtures/review/M4-T16d/tools/probes16d.py` | whole-file/probe (no `method:` selector) | dispatch: 258; test/cast: 39,41,42,43,44,45,47,48,49,59,60,149,152,153,155,156,157,158,159,160,162,167,170,172,174,176,180,183,185,187,189,191,193,195,212,215,222,242,243,249,258,263,267,268,269,281,290,308,309,314,315,316,317,318,319,321,322,323,324,325,327,330,331,354 |
| `tests/fixtures/review/M4-T1a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 3,4,21,73,79,81,82 |
| `tests/fixtures/review/M4-T1a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 2,3,20 |
| `tests/fixtures/review/M4-T1a/tools/Probes4.java` | whole-file/probe (no `method:` selector) | dispatch: 342,433,440; library/default arm: 302; test/cast: 43,124,125,126,130,202,203,221,222,223,224,225,226,227,228,229,230,231,232,233,246,249,251,253,254,256,257,258,259,260,261,262,263,267,268,270,271,272,273,280,281,282,283,284,285,286,291,292,293,326,327,330,336,337,338,339,340,341,342,343,344,346,347,348,349,350,351,352,353,354,355,356,357,358,359,360,362,363,364,365,366,369,370,371,372,373,383,385,387,388,389,414,419,425,427,442,449,451,464,481,486,492,493,494,495,496,498,499 |
| `tests/fixtures/review/M4-T1a/tools/Review4.java` | whole-file/probe (no `method:` selector) | test/cast: 101,116,121,129,130,131,132,133,135,142,143,144,150,170,189,190,191,195,257,305,306,308,309,315,319,330,338,343,371,410,441,442 |
| `tests/fixtures/review/M4-T1c/AbstractExn.asm` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/review/M4-T1c/Casts.java` | `up(I)I`; `iface(I)I`; `rows([[I)I`; `nul()I`; `down(Lreview/Base;)I`; `other(I)I`; `arr(I)I` | emitted form: 1; test/cast: 8,10,20,21,22,23,24,30,36,42,47,53,58,64 |
| `tests/fixtures/review/M4-T1c/ExnCtorLink.asm` | whole-file/probe (no `method:` selector) | test/cast: 10,13 |
| `tests/fixtures/review/M4-T1c/ExnMembers.java` | `thrown()V`; `make()I`; `def()V`; `m()I`; `inner()V`; `cov()V` | test/cast: 29,31 |
| `tests/fixtures/review/M4-T1c/ExnShapes.java` | `twoArms(Z)V`; `statement()V`; `nested()V`; `ternary(Z)V`; `message(Z)V`; `stored()V`; `error()V`; `io()V` | exception-record regression: 3,42; test/cast: 8,11,15 |
| `tests/fixtures/review/M4-T1c/FieldRules.java` | `both(Lreview/Shadow;)I`; `finalInCtor()I`; `readInner(Lreview/FieldRules$Inner;)I`; `writeInner(Lreview/FieldRules$Inner;I)V`; `viaStatic()I` | test/cast: 28,40 |
| `tests/fixtures/review/M4-T1c/FillIn.java` | `ok()V`; `f()V`; `mid()V` | test/cast: 26 |
| `tests/fixtures/review/M4-T1c/NullMessage.java` | whole-file/probe (no `method:` selector) | test/cast: 12,13,14,16,20 |
| `tests/fixtures/review/M4-T1c/README.md` | whole-file/probe (no `method:` selector) | dispatch: 34; exception-record regression: 30,85; hierarchy/nest: 36; test/cast: 10,22,24,26,28,29,31,32,34,36,39,70,75,82,90,91,94 |
| `tests/fixtures/review/M4-T1c/Statics.java` | `notDerived(Lreview/Cell;)V`; `writes(ZLreview/Cell;)V`; `viaCast(Z)V` | test/cast: 14,23,37 |
| `tests/fixtures/review/M4-T1c/expected/assembler/IfaceCast.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 32,84,91 |
| `tests/fixtures/review/M4-T1c/expected/ecj/Casts.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 17,20,27,31,59,62,79 |
| `tests/fixtures/review/M4-T1c/expected/ecj/ExnShapes.ir.json` | whole-file/probe (no `method:` selector) | exception-record regression: 5,13,21,29,39,49,58,67; test/cast: 21,58,67 |
| `tests/fixtures/review/M4-T1c/expected/ecj/FieldRules.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 35,64 |
| `tests/fixtures/review/M4-T1c/expected/ecj/Statics.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 24 |
| `tests/fixtures/review/M4-T1c/expected/javac/CastAccess.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/review/M4-T1c/expected/javac/Casts.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 17,20,27,31,61,64,84 |
| `tests/fixtures/review/M4-T1c/expected/javac/ExnShapes.ir.json` | whole-file/probe (no `method:` selector) | exception-record regression: 5,13,21,29,39,49,58,67; test/cast: 21,58,67 |
| `tests/fixtures/review/M4-T1c/expected/javac/FieldAccess.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 19,47,50 |
| `tests/fixtures/review/M4-T1c/expected/javac/FieldRules.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 35,64 |
| `tests/fixtures/review/M4-T1c/expected/javac/Statics.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 24 |
| `tests/fixtures/review/M4-T1c/programs/CastAccess/review/CastAccess.java` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M4-T1c/programs/FieldAccess/review/Sub.java` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M4-T1c/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 34 |
| `tests/fixtures/review/M4-T1c/tools/Review1c.java` | whole-file/probe (no `method:` selector) | dispatch: 1269; exception-record regression: 1394,1402,1405,1407,1409; hierarchy/nest: 620,621,763,772,776,777,778,779,804,879,880,986,1178,1182; test/cast: 73,96,99,241,284,289,290,308,313,314,329,330,336,341,343,349,351,352,359,360,361,367,369,375,376,386,404,425,445,478,479,480,486,499,523,529,531,532,535,536,537,609,636,641,646,647,648,649,654,655,656,657,661,664,668,670,671,672,673,698,699,708,709,717,760,829,856,857,890,898,900,901,902,908,910,914,915,916,920,922,924,929,930,931,935,950,951,973,989,999,1000,1027,1036,1045,1088,1090,1095,1096,1098,1099,1120,1122,1130,1132,1134,1138,1190,1193,1195,1197,1200,1206,1208,1209,1226,1227,1237,1240,1245,1249,1250,1258,1267,1270,1275,1277,1280,1282,1351,1353,1354,1355,1367,1370,1406,1454,1473,1479,1486,1488,1491,1502,1508,1525,1542,1582,1584,1600,1610,1612,1614,1616,1618,1620,1622,1624,1626,1631,1633,1635,1663 |
| `tests/fixtures/review/M4-T1d/expected/notes.txt` | whole-file/probe (no `method:` selector) | test/cast: 7 |
| `tests/fixtures/review/M4-T1d/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,67,68,69,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,187,201,202,203,234,235,236,237,429,430,431,432,433,434,435,436,437,438,551,552,553,554,555,556,557,558,559,560,561,562,648,649,650,711,783,784,785,790,791,792,793,794,795,796,797,865,866,867,868,869,870,871,872,873,874,875,876,877,878,879,880,938,939,940,941,942,943,986,987,988,989,990,991,1035,1036,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079,1080 |
| `tests/fixtures/review/M4-T1d/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/review/M4-T1d/tools/Judge1d.java` | whole-file/probe (no `method:` selector) | test/cast: 26,74,77,134,146 |
| `tests/fixtures/review/M4-T1d/tools/compare1d.py` | whole-file/probe (no `method:` selector) | test/cast: 1,25 |
| `tests/fixtures/review/M4-T1d/tools/judge1d.py` | whole-file/probe (no `method:` selector) | test/cast: 17,31,103,191,219,228,240 |
| `tests/fixtures/review/M4-T1d/tools/plants1d.py` | whole-file/probe (no `method:` selector) | test/cast: 15,17,31,34,37,38,49 |
| `tests/fixtures/review/M4-T1d/tools/probes1d.py` | whole-file/probe (no `method:` selector) | test/cast: 6,37,38,39,40,43,45,46,47,54,55,56,57,58,61,62,63,64,167,196,199,201,204,205,207,208,210,214,224,232,236,238,242,245,248,251,253,267,270,271,287,288,291,294,297,298,300,307,317,324,327,328,330,331,333,334,337,340,343,345,346,348,351,352,354,355,357,358,360,363,367,369,375,376,378,379,381,382,385,389,390,392,393,394,395,397,398,400,401,406,409,412,415,418,419,422,424,427,430,431,433,434,436,440,442,443,446,447,451,452,454,457,459,461,465,466,468,471,472,473,475,476,478,480,481,482,483,485,488,489,491,494,495,497,498,500,503,504,506,509,510,519,522,523,524,525,527,528,529,530,531,532,535,536,538,539,540,543,544,546,549,552,553,555,561,563,564,565,566,568,569,571,572,573,574,576,577,582,585,588,589,591,592,603,605,607,608,609,611,613,614,615,616,617,618,619,621,627,630,631,633,634,636,637,641,642,643,644,645,646,647,648,649,650,651,652,653,654,655,656,657,658,659,660,664,669,672,674,680,683,685,687,689,691,693,696,700,701,703,718,720,722,726,738,740,744,746,748,750,752,763,766,768,770,780,781,800 |
| `tests/fixtures/review/M4-T1e/FieldOps.asm` | `byteRt(I)I`; `shortRt(I)I`; `charRt(I)I`; `boolRt(I)I`; `intRt(I)I`; `longRt(I)I`; `frame(I)I`; `twice(II)I`; `fresh()I`; `getNull()I`; `putNull(I)I`; `putOrder(I)I`; `arrField(I)I`; `throwIt(I)I`; `throwAnon(I)I` | test/cast: 8,10,12,14,16,17,18,20,24,25,27,28,30,34,43,47,66,78,90,102,114,126,149,181,237,244,253,273,284 |
| `tests/fixtures/review/M4-T1e/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 3,6; test/cast: 22,23,26 |
| `tests/fixtures/review/M4-T1e/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 122,124; test/cast: 10 |
| `tests/fixtures/review/M4-T1e/tools/Probe.java` | whole-file/probe (no `method:` selector) | test/cast: 13,38,41,45,53,56,59,61,63,64,65,74,77,82,84,87,90,91,93,94,95,98,102,106,109,110,111,114,115,116,119,121,122,123,128,131,133,136,141,144,149,152,154,247,248,249 |
| `tests/fixtures/review/M4-T1e/tools/Runtime.lean` | whole-file/probe (no `method:` selector) | test/cast: 6 |
| `tests/fixtures/review/M4-T2a/README.md` | whole-file/probe (no `method:` selector) | dispatch: 16,17,112,132; test/cast: 62,63,78,80,90,92,94,107,113,115,116,119,120,123,129,132,136,138,152,153 |
| `tests/fixtures/review/M4-T2a/expected/E1-exception-names.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,13,34 |
| `tests/fixtures/review/M4-T2a/expected/N-narrow.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,21,37,52,67,82,85,89,92,96,109,114,117,121,132,133,153,161,180,185,197,202,205,209,224,229,239,244,247,251,261,266,269,273,283,288,291,308,316,323,339,344,347,351,354,358,369,374,384,389,392,396,406,411,414,418,439,444,447,451,472,477,489,501 |
| `tests/fixtures/review/M4-T2a/run.sh` | whole-file/probe (no `method:` selector) | dispatch: 19; test/cast: 2,15,29,42 |
| `tests/fixtures/review/M4-T2a/tools/Build2a.java` | whole-file/probe (no `method:` selector) | dispatch: 129,134; hierarchy/nest: 126; test/cast: 107,119,135,164,166 |
| `tests/fixtures/review/M4-T2a/tools/Checker2a.java` | whole-file/probe (no `method:` selector) | test/cast: 55,83,86,87 |
| `tests/fixtures/review/M4-T2a/tools/Fuzz2a.java` | whole-file/probe (no `method:` selector) | test/cast: 20,35,38,41,43,44,45,52,57,61,66,71,83,84,85,86,87,97,103,104,119,120,121,122,125,172,176,181 |
| `tests/fixtures/review/M4-T2a/tools/Index2a.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 212 |
| `tests/fixtures/review/M4-T2a/tools/Range2a.java` | whole-file/probe (no `method:` selector) | test/cast: 44,45,52,67,74,81,107,129,131,146,162,166,170,180,185,220,223 |
| `tests/fixtures/review/M4-T2a/tools/Review2a.java` | whole-file/probe (no `method:` selector) | dispatch: 51; test/cast: 49,116,144,145,172,175,177,179,199,200,201,229,303,367 |
| `tests/fixtures/review/M4-T2a/tools/Scenarios.java` | whole-file/probe (no `method:` selector) | dispatch: 418,421,452,454,489,492,498,501,507,509,511,512,513,535,538,542,619,620; hierarchy/nest: 446; test/cast: 42,47,52,57,62,69,71,77,78,84,89,92,98,105,109,115,124,140,145,161,167,191,193,201,209,220,226,228,231,235,240,245,259,268,277,288,304,306,312,323,336,344,346,351,358,367,375,405,406,436,442,464,468,476,485,509,512,514,521,529,534,535,540,560,569,572,573,575,577,578,579,581,582,583,584,586,587,588,590,591,592,593,594,595,597,598,600,601,602,603,604,605,607,608,610,611,613,614,616,617,618,619,620,621,622,623,624,628,629,632,634,641,642,683,692,699,702,709,710,714,721,725,733,738,745,748,754 |
| `tests/fixtures/review/M4-T2a/tools/goldens4.py` | whole-file/probe (no `method:` selector) | test/cast: 72,87,143,206 |
| `tests/fixtures/review/M4-T2a/tools/own5.py` | whole-file/probe (no `method:` selector) | test/cast: 6,7,9,10 |
| `tests/fixtures/review/M4-T2b/README.md` | whole-file/probe (no `method:` selector) | test/cast: 42 |
| `tests/fixtures/review/M4-T2b/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 163,174,175,176,177,178,179,187,188,189,190,191,320,321,322,323,324,325,327,416,453,454,455,456,464,465,466,467,468,469,470,471,472,474,475,476,478,488,489,490,491,492,493,494,495,496,497,498,499,500,501,502,504,505,506,507,508,509,510,511,519,520,521,522,523,524,525,526,527,528,529,530,531,532,533,534,535,536,544,545,546,547,548,549,550,551,552,553,554,555,556,557,558,559,560,561,562,563,564,565,566,572,573,574,575,576,577,578,579,580,581,582,583,584,585,586,587,588,593,594,595,596,597,598,600,601,602,603,604,605,606,613,614,615,616,617,618,619,620,621,622,623,624,625,626,627,628,629,630,637,638,639,640,641,642,649,650,651,652,653,654,655,656,657,658,659,660,661,662,663,664,665,666,667,668,669,670,671,672,673,674,678,679,680,681,682,683,684,688,693,694,695,696,697,698,699,717,721,722,723,724,725,726,727,728,729,730,731,732,733,734,735,736,737,738,739,754,758,759,760,761,762,763,764,765,766,767,768,769,770,771,772,773,774,775,776,777,778,779,780,781,782,783,784,785,786,787,937,938,939,940,959,960,961,962,1015,1016,1017,1018,1088,1089,1090,1091,1092,1093,1094,1095,1097,1098,1099,1100,1101,1102 |
| `tests/fixtures/review/M4-T2b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 25 |
| `tests/fixtures/review/M4-T2b/tools/Judge2b.java` | whole-file/probe (no `method:` selector) | test/cast: 33,143,175,187,227,252,256,261 |
| `tests/fixtures/review/M4-T2b/tools/compare2b.py` | whole-file/probe (no `method:` selector) | test/cast: 50 |
| `tests/fixtures/review/M4-T2b/tools/docs2b.py` | whole-file/probe (no `method:` selector) | test/cast: 18,210 |
| `tests/fixtures/review/M4-T2b/tools/judge2b.py` | whole-file/probe (no `method:` selector) | test/cast: 137,143,183,216 |
| `tests/fixtures/review/M4-T2b/tools/plants2b.py` | whole-file/probe (no `method:` selector) | test/cast: 21,28,30,32,36,37,49 |
| `tests/fixtures/review/M4-T2b/tools/probes2b.py` | whole-file/probe (no `method:` selector) | dispatch: 609,613,622,624,627; test/cast: 33,34,35,36,41,42,126,171,181,183,185,189,196,198,199,200,201,203,211,216,217,218,219,222,223,229,234,235,236,239,241,244,247,249,255,257,261,263,265,266,267,268,279,280,292,296,298,300,301,304,305,311,329,336,339,341,344,348,350,355,357,358,359,360,373,375,376,378,379,384,386,387,388,396,399,400,401,405,406,407,410,418,420,422,423,424,426,435,441,446,448,450,452,454,459,463,465,469,471,472,474,478,480,482,484,485,490,492,493,494,495,496,503,510,521,537,545,552,560,566,568,570,571,572,573,574,580,588,593,601,603,605,608,609,611,612,613,615,618,622,623,624,626,665,673,676,681,690,693,694,697,741,743 |
| `tests/fixtures/review/M4-T3a/Calls.java` | `writeX(Lreview/Box;[I)V`; `writeBoth(Lreview/Box;[I)V`; `interiorWriteX(Lreview/Box;)V`; `evenPair([I[II)V`; `oddPair([I[II)V`; `fillRec([II)V`; `interiorWriteBoth(Lreview/Box;)V`; `callEvenSame([I)V`; `tri1([I[II)V`; `tri2([I[II)V`; `tri3([I[II)V`; `callTri1Same([I)V`; `callTri2Same([I)V`; `callTri3Same([I)V` | test/cast: 56,58 |
| `tests/fixtures/review/M4-T3a/CtorChainBefore.asm` | `boxBefore(I)I`; `ptBefore(Lreview/Wrap;I)I`; `Box#<init>(I)V`; `Box#<init>(J)V`; `Pt#<init>(ILreview/Wrap;B)V`; `Pt#<init>(JLreview/Wrap;)V` | test/cast: 9,12,14,32,37,66,75,82,111 |
| `tests/fixtures/review/M4-T3a/CtorFields.java` | `Box#helper()I`; `Box#<init>(II)V`; `Box#<init>(B)V`; `Box#<init>(I)V`; `Box#<init>(J)V`; `Box#<init>(Z)V`; `Box#<init>(CI)V`; `set(Lreview/Box;I)V` | test/cast: 10,12,13,17,21,25 |
| `tests/fixtures/review/M4-T3a/CtorReceiver.java` | `useAfter(I)I`; `moveAfter(Lreview/Cell;I)V`; `chainThenWrite(I)I`; `Box#<init>(II)V`; `Box#<init>(I)V`; `Box#<init>(Lreview/Cell;I)V`; `leakStore(Lreview/Cell;I)V` | test/cast: 9,13,15,17,40 |
| `tests/fixtures/review/M4-T3a/Paths.java` | `moveThenWrite([[I)V`; `retRow([[I)[I`; `moveTwice([[I)V`; `may([IZ)I`; `lenRow([[I[[I)V` | test/cast: 38 |
| `tests/fixtures/review/M4-T3a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 49,52,55 |
| `tests/fixtures/review/M4-T3a/StoreReads.java` | `setLen([I[I)V`; `setLenIdx([I[II)V`; `callTwo([I[I)V`; `callSame([I)V` | test/cast: 24 |
| `tests/fixtures/review/M4-T3a/ValueCtorOther.asm` | `shared(Lreview/Wrap;Lreview/Pt;)I`; `g(Lreview/Wrap;Lreview/Pt;)I`; `h(Lreview/Wrap;)I`; `Pt#<init>(Lreview/Pt;)V`; `Pt#<init>(Lreview/Wrap;)V` | test/cast: 28,78,111,115 |
| `tests/fixtures/review/M4-T3a/ValueFinalWrites.asm` | `chainOk(Lreview/Wrap;I)I`; `Pt#<init>(I)V`; `Pt#<init>(ILreview/Wrap;B)V`; `Seg#<init>(Lreview/Pt;Lreview/Pt;)V`; `Pt#<init>(ILreview/Wrap;)V`; `Pt#<init>(ILreview/Wrap;S)V`; `Pt#<init>(ILreview/Wrap;C)V`; `Seg#<init>(Lreview/Pt;Lreview/Seg;)V`; `chainLeak(Lreview/Wrap;I)I`; `freshShared(Lreview/Wrap;I)I`; `loopWrite(Lreview/Wrap;I)I`; `otherSeg(Lreview/Hold;Lreview/Seg;Lreview/Pt;)I` | test/cast: 10,137,173,207,211,242,246,250 |
| `tests/fixtures/review/M4-T3a/ValueInitOrder.kt` | `Pt#<init>(I)V`; `Pt#<init>(Lreview/Wrap;)V`; `Late#<init>(Lreview/Wrap;)V` | test/cast: 9 |
| `tests/fixtures/review/M4-T3a/ValueLeaveRoutes.java` | `segAfter(Lreview/Hold;I)I`; `holderAfter(Lreview/Hold;I)I`; `peekLate(Lreview/Wrap;I)I`; `Pt#peek()I`; `Pt#<init>(Lreview/Hold;J)V`; `Pt#<init>(Lreview/Hold;B)V`; `Pt#<init>(Lreview/Wrap;Z)V`; `Pt#<init>(Lreview/Wrap;IS)V`; `Pt#<init>(Lreview/Wrap;II)V`; `Pt#<init>(Lreview/Wrap;JI)V`; `Pt#<init>(Lreview/Wrap;I)V`; `Pt#<init>(IS)V`; `Seg#<init>(Lreview/Pt;Lreview/Pt;)V`; `Pt#<init>(Lreview/Hold;I)V`; `Pt#<init>(Lreview/Hold;S)V`; `Pt#<init>(Lreview/Wrap;C)V`; `Pt#<init>(Lreview/Wrap;IB)V`; `Pt#<init>(Lreview/Wrap;IC)V`; `segLeak(Lreview/Hold;I)I`; `holderLeak(Lreview/Hold;I)I` | test/cast: 21 |
| `tests/fixtures/review/M4-T3a/WriteBackIndex.java` | `fill9([I)I`; `viaIndexLocal([[II)V`; `moveThenCall([[II)V`; `twoLevels([[[III)V`; `resetRow([[I)V`; `usedAfter([[II)I`; `callKills([[I)V` | test/cast: 38 |
| `tests/fixtures/review/M4-T3a/expected/CtorChainBefore.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3 |
| `tests/fixtures/review/M4-T3a/expected/CtorFields.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6 |
| `tests/fixtures/review/M4-T3a/expected/CtorReceiver.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,4,6,7 |
| `tests/fixtures/review/M4-T3a/expected/ValueCtorOther.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M4-T3a/expected/ValueFinalWrites.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 1 |
| `tests/fixtures/review/M4-T3a/expected/ValueInitOrder.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,3 |
| `tests/fixtures/review/M4-T3a/expected/ValueLeaveRoutes.own.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,8,13,22 |
| `tests/fixtures/review/M4-T3a/tools/Fact.java` | whole-file/probe (no `method:` selector) | test/cast: 4,10,12,16,17,21,23,24,31,38,39,42,43 |
| `tests/fixtures/review/M4-T3a/tools/judge.py` | whole-file/probe (no `method:` selector) | test/cast: 26,97,189 |
| `tests/fixtures/review/M4-T3a/tools/review_cases.py` | whole-file/probe (no `method:` selector) | test/cast: 5,110,114,116,118,228,232,236,259,276,284,297 |
| `tests/fixtures/review/M4-T3b/README.md` | whole-file/probe (no `method:` selector) | dispatch: 57; test/cast: 61,62 |
| `tests/fixtures/review/M4-T3b/tools/constructs.py` | whole-file/probe (no `method:` selector) | dispatch: 270; test/cast: 118,260 |
| `tests/fixtures/review/M4-T3b/tools/index3b.py` | whole-file/probe (no `method:` selector) | test/cast: 85,86,175,314,321,401,427,431,451,478,535,540,630,713,744,748,750,751,756 |
| `tests/fixtures/review/M4-T4a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 3,17,71,72 |
| `tests/fixtures/review/M4-T4a/documents/All.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,161,216,412,784,823,878,936,975,1030,1069,1124,1182,1328,2280,2338,2505,2625,2940,3104,3546,4292,4331,4418,4479,4523,4953,4978,5017,5107,5184,5374,5896,5964,6215,6283,6310,6341,6368,6399,6457,6490,6609,6667,6803,6851,6909,6991,7088 |
| `tests/fixtures/review/M4-T4a/documents/CallShapes.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 659,698,785,846,890 |
| `tests/fixtures/review/M4-T4a/documents/CopyOrder.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 187,226,281,339,378,433,472 |
| `tests/fixtures/review/M4-T4a/documents/CtorShapes.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 24,49,88,178,255,445 |
| `tests/fixtures/review/M4-T4a/documents/DropCall.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 29 |
| `tests/fixtures/review/M4-T4a/documents/LeafFinal.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,63,96 |
| `tests/fixtures/review/M4-T4a/documents/LeafKind.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,63,96 |
| `tests/fixtures/review/M4-T4a/documents/LoopRoot.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,63,230,350,665 |
| `tests/fixtures/review/M4-T4a/documents/Narrow.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 302,370,621,689,716,747,774 |
| `tests/fixtures/review/M4-T4a/documents/NewUnkept.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 29 |
| `tests/fixtures/review/M4-T4a/documents/Overloads.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 29,87,223,271,329 |
| `tests/fixtures/review/M4-T4a/documents/RegionRoot.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,63,209 |
| `tests/fixtures/review/M4-T4a/documents/ThrowShapes.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,447 |
| `tests/fixtures/review/M4-T4a/documents/WriteBack.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 5,161,216,412 |
| `tests/fixtures/review/M4-T4a/expected/All/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 186,194,202,210,214,218,222,226,230,234,270,274,278,286,290,302,318,322,330,346,350,362,382,386,390,394,398,402,406,418,422,438,446,450,458,466 |
| `tests/fixtures/review/M4-T4a/expected/All/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/All/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 16,34,63,112,120,132,144,156,164,175,181,200,272,280,294,301,305,353,368,374,430,439,525,529,541,576,587,614,680,685,713,718,724,730,738,758,766,782,790,798,811,833 |
| `tests/fixtures/review/M4-T4a/expected/All/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,9,11,13,14,15,16,17,18,19,28,29,30,32,33,36,40,41,43,47,48,51,56,57,58,59,60,61,62,65,66,70,72,73,75,77 |
| `tests/fixtures/review/M4-T4a/expected/CallShapes/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 18,22,30 |
| `tests/fixtures/review/M4-T4a/expected/CallShapes/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/CallShapes/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 90,94,106 |
| `tests/fixtures/review/M4-T4a/expected/CallShapes/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,11,13 |
| `tests/fixtures/review/M4-T4a/expected/CopyOrder/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 34,38,42,46 |
| `tests/fixtures/review/M4-T4a/expected/CopyOrder/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/CopyOrder/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 33,41,53,65 |
| `tests/fixtures/review/M4-T4a/expected/CopyOrder/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 8,9,10,11 |
| `tests/fixtures/review/M4-T4a/expected/CtorShapes/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 28,32,44 |
| `tests/fixtures/review/M4-T4a/expected/CtorShapes/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/CtorShapes/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 12,23,50 |
| `tests/fixtures/review/M4-T4a/expected/CtorShapes/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 8,9,12 |
| `tests/fixtures/review/M4-T4a/expected/DropCall/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/review/M4-T4a/expected/DropCall/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/DropCall/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/review/M4-T4a/expected/DropCall/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M4-T4a/expected/LeafFinal/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 12,16 |
| `tests/fixtures/review/M4-T4a/expected/LeafFinal/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/LeafFinal/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,18 |
| `tests/fixtures/review/M4-T4a/expected/LeafFinal/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,8 |
| `tests/fixtures/review/M4-T4a/expected/LeafKind/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 12,16 |
| `tests/fixtures/review/M4-T4a/expected/LeafKind/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/LeafKind/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,18 |
| `tests/fixtures/review/M4-T4a/expected/LeafKind/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,8 |
| `tests/fixtures/review/M4-T4a/expected/LoopRoot/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 12,16,20,28 |
| `tests/fixtures/review/M4-T4a/expected/LoopRoot/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/LoopRoot/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,18,32,39,43,91,106 |
| `tests/fixtures/review/M4-T4a/expected/LoopRoot/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,8,9,11 |
| `tests/fixtures/review/M4-T4a/expected/Narrow/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 24,28,32,36,40 |
| `tests/fixtures/review/M4-T4a/expected/Narrow/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/Narrow/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 37,42,70,75,81 |
| `tests/fixtures/review/M4-T4a/expected/Narrow/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 9,10,11,12,13 |
| `tests/fixtures/review/M4-T4a/expected/NewUnkept/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/review/M4-T4a/expected/NewUnkept/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/NewUnkept/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 15 |
| `tests/fixtures/review/M4-T4a/expected/NewUnkept/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M4-T4a/expected/Overloads/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 28,32,48,56,60 |
| `tests/fixtures/review/M4-T4a/expected/Overloads/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/Overloads/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 15,23,39,47,55 |
| `tests/fixtures/review/M4-T4a/expected/Overloads/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 8,9,13,15,16 |
| `tests/fixtures/review/M4-T4a/expected/RegionRoot/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 12,16,20 |
| `tests/fixtures/review/M4-T4a/expected/RegionRoot/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/RegionRoot/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,18,29,35,54 |
| `tests/fixtures/review/M4-T4a/expected/RegionRoot/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,8,9 |
| `tests/fixtures/review/M4-T4a/expected/ThrowShapes/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 12,24 |
| `tests/fixtures/review/M4-T4a/expected/ThrowShapes/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/ThrowShapes/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,66,75 |
| `tests/fixtures/review/M4-T4a/expected/ThrowShapes/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,10 |
| `tests/fixtures/review/M4-T4a/expected/TypesOrder/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/TypesOrderArr/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/TypesOrderArr2/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/WriteBack/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 20,28,36 |
| `tests/fixtures/review/M4-T4a/expected/WriteBack/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/WriteBack/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,28,57 |
| `tests/fixtures/review/M4-T4a/expected/WriteBack/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,9,11 |
| `tests/fixtures/review/M4-T4a/expected/m4-args/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,14,18,22,26,30 |
| `tests/fixtures/review/M4-T4a/expected/m4-args/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/m4-args/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 32,44,52,57,62,74 |
| `tests/fixtures/review/M4-T4a/expected/m4-args/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 8,9,10,11,12,13 |
| `tests/fixtures/review/M4-T4a/expected/m4-dispatch/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 20,24 |
| `tests/fixtures/review/M4-T4a/expected/m4-dispatch/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/m4-dispatch/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 33,41 |
| `tests/fixtures/review/M4-T4a/expected/m4-dispatch/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 9,10 |
| `tests/fixtures/review/M4-T4a/expected/m4-objects/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 15,19,31,35,39,43 |
| `tests/fixtures/review/M4-T4a/expected/m4-objects/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/m4-objects/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,25,50,67,89,93 |
| `tests/fixtures/review/M4-T4a/expected/m4-objects/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,8,11,12,13,14 |
| `tests/fixtures/review/M4-T4a/expected/m4-throw/Bridge.lean` | whole-file/probe (no `method:` selector) | test/cast: 6,10,14 |
| `tests/fixtures/review/M4-T4a/expected/m4-throw/Consts.lean` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M4-T4a/expected/m4-throw/Funs.lean` | whole-file/probe (no `method:` selector) | test/cast: 10,19,26 |
| `tests/fixtures/review/M4-T4a/expected/m4-throw/Main.lean` | whole-file/probe (no `method:` selector) | test/cast: 7,8,9 |
| `tests/fixtures/review/M4-T4a/lean/CallShapes.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/CopyOrder.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/CtorShapes.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/DropCall.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/LeafKind.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/LoopRoot.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/Narrow.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/Overloads.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/RegionRoot.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/ThrowShapes.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/lean/WriteBack.lean` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4a/reads` | whole-file/probe (no `method:` selector) | test/cast: 2,4 |
| `tests/fixtures/review/M4-T4a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 2,19,20,21,120,204 |
| `tests/fixtures/review/M4-T4a/tools/Facts4.java` | whole-file/probe (no `method:` selector) | test/cast: 12,40,41,55,56,57,102,126,127,143,156,158,162,199,202,203,208,218,225,282,290,311,331,332,342,368,384,435,442,444,449 |
| `tests/fixtures/review/M4-T4a/tools/Objects4.java` | whole-file/probe (no `method:` selector) | test/cast: 12,42,56 |
| `tests/fixtures/review/M4-T4a/tools/Reemit4.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 288; test/cast: 17,25,29,43,75,92,93,110,113,133,135,143,228,288,339,341,342,343,344,352,360,367,401,475,495,531,565,648,676,678,680,722,788,850,851,860,885,964,993,1049,1061,1136,1172,1232,1248,1256,1258,1261,1271,1273,1282,1290,1296,1313,1337,1344,1369,1393,1450,1470,1471,1475,1476,1490,1504,1534,1684,1685,1688,1694,1831,1847,1856,1868,1877,1888,1889,1895,1908,1951,1955,1965 |
| `tests/fixtures/review/M4-T4a/tools/lean/B2.lean` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M4-T4a/tools/mkdocs.py` | whole-file/probe (no `method:` selector) | test/cast: 41,81,87,88,93,107,108,109,110,111,112,113,134,135,154,161,165,172,177,197,198,208,209,211,234,239,240,242,246,248,255,272,274,275,277,284,286,295,297,301,302,303,310,336,348,349,354,370,384,385,399 |
| `tests/fixtures/review/M4-T4b/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 80; test/cast: 48 |
| `tests/fixtures/review/M4-T4b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T4b/tools/JvmLines.java` | whole-file/probe (no `method:` selector) | test/cast: 64,99,100,101,102,103,104,120,167 |
| `tests/fixtures/review/M4-T4b/tools/objlines.py` | whole-file/probe (no `method:` selector) | test/cast: 57 |
| `tests/fixtures/review/M4-T6/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 26,56,124 |
| `tests/fixtures/review/M4-T6/tools/Judge6.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 146; test/cast: 11,116,139,165,199 |
| `tests/fixtures/review/M4-T6/tools/attribution.txt` | whole-file/probe (no `method:` selector) | test/cast: 7,10,11,13,15,16,20,21,25,26,30,33,35,37,38,44,45,46,57,62,72,86,91,93 |
| `tests/fixtures/review/M4-T6/tools/objects.txt` | whole-file/probe (no `method:` selector) | test/cast: 27,77,91 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Catch.asm` | whole-file/probe (no `method:` selector) | test/cast: 35 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Copy.asm` | whole-file/probe (no `method:` selector) | test/cast: 31 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Keep.asm` | whole-file/probe (no `method:` selector) | test/cast: 3,29 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Local0.asm` | whole-file/probe (no `method:` selector) | test/cast: 9 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Old.asm` | whole-file/probe (no `method:` selector) | test/cast: 24 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Old0.asm` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Reorder.asm` | whole-file/probe (no `method:` selector) | test/cast: 41,57 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/SwallowPre.asm` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/Switch.asm` | whole-file/probe (no `method:` selector) | test/cast: 30 |
| `tests/fixtures/review/M4-T6/tools/objects/asm6/VerifyCatch.asm` | whole-file/probe (no `method:` selector) | test/cast: 16,40 |
| `tests/fixtures/review/M4-T6/tools/probes/PairSwallow.asm` | `m([I[I)I` | test/cast: 40 |
| `tests/fixtures/review/M4-T6/tools/probes/PairVerify.asm` | `m([I[I)I` | test/cast: 13,24,41,59 |
| `tests/fixtures/review/M4-T6/tools/probes/StaticOrder.java` | `two()V`; `three()V` | test/cast: 20,22 |
| `tests/fixtures/review/M4-T6/tools/probes/StaticShapes.java` | `restore()V`; `outside()V`; `field()V`; `helper()V`; `sameText()V`; `share()V`; `deep(I)V`; `throwing()V`; `clinitOnly()I`; `inst()V`; `superField()V`; `<init>(I)V` | test/cast: 32,52 |
| `tests/fixtures/review/M4-T6/tools/probes/SwallowPre.asm` | `m([[I[I)V` | test/cast: 13 |
| `tests/fixtures/review/M4-T6/tools/probes/VerifyCatch.asm` | `m([[I[I)V` | test/cast: 23,46 |
| `tests/fixtures/review/M4-T8e/README.md` | whole-file/probe (no `method:` selector) | test/cast: 32,36,85,86,99 |
| `tests/fixtures/review/M4-T8e/cases.py` | whole-file/probe (no `method:` selector) | test/cast: 82,86,322,339,448,502,503,504,505,531,537 |
| `tests/fixtures/review/M4-T8e/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/review/M4-T8e/texts/pin/README.md` | whole-file/probe (no `method:` selector) | test/cast: 34,51 |
| `tests/fixtures/review/M4-T8e/texts/pin/header.txt` | whole-file/probe (no `method:` selector) | test/cast: 9 |
| `tests/fixtures/review/M4-T8e/tools/Adapt8d.java` | whole-file/probe (no `method:` selector) | test/cast: 19,61,62,72,75,78,85 |
| `tests/fixtures/review/M4-T8e/tools/pin8d.py` | whole-file/probe (no `method:` selector) | test/cast: 133 |
| `tests/fixtures/review/M4-T8e/tools/readings8e.py` | whole-file/probe (no `method:` selector) | test/cast: 55,114,127,129 |
| `tests/fixtures/review/M4-T8e/tools/review8d.py` | whole-file/probe (no `method:` selector) | test/cast: 11,111,125,138,153,308,549,554,579 |
| `tests/fixtures/review/M4/Accepts.java` | `incIdx(Lreview/VCell;I)V`; `partOfFresh()Lreview/VBox;`; `freshRowKept(Lreview/VCell;)[I`; `selfFillOnly(Lreview/VBox;)V`; `selfRead(Lreview/VBox;)I`; `rowsDiffer(Lreview/VCell;)V`; `bothTrees(Lreview/VCell;)V`; `keepAfterCall(Lreview/VBox;)I`; `loopMove(Lreview/VCell;I)V`; `loopKeep(Lreview/VCell;I)I`; `loopCopy(Lreview/VHold;Lreview/VPt;I)V`; `rowsViaCall(Lreview/VCell;I)I`; `chainCtor(I)I`; `deepWrite(Lreview/VOuter;I)I`; `deepCall(Lreview/VOuter;I)V`; `twoLevels(Lreview/VOuter;Lreview/VOuter;)V`; `freshDeep(Lreview/VOuter;)V`; `afterMove(Lreview/VOuter;)I`; `throwAfterMove(Lreview/VOuter;I)I`; `leafViaIface(Lreview/VSq;)I`; `leafFinalMethods(Lreview/VLeaf;)I`; `leafCopyCtor(Lreview/VLeaf;)I`; `leafStatics(I)I`; `valueTwice(Lreview/VWrap;Lreview/VWrap;Lreview/VPt;)Lreview/VPt;`; `recordLeaksAfter(Lreview/VHoldR;)I`; `interiorWriteX(Lreview/VBox;)V`; `VBox#<init>(IZ)V`; `VBox#<init>(IB)V`; `VPt#<init>(ILreview/VWrap;J)V`; `VRec#<init>(ILreview/VHoldR;)V`; `VCtr#next()I`; `VLeaf#<init>(Lreview/VLeaf;)V` | emitted form: 1; test/cast: 23,34,38,40 |
| `tests/fixtures/review/M4/KAccepts.kt` | `tick(Lreview/KACtr;)I`; `tickTwice(Lreview/KACtr;)I`; `sumInto(Lreview/KACtr;Lreview/KACtr;)I`; `frameK(Lreview/KAFrame;)I`; `copyInto(Lreview/KAHold;Lreview/KAPt;)V`; `shifted(Lreview/KAPt;)I`; `components(Lreview/KAPt;)I`; `withHolder(Lreview/KAHold;Lreview/KAPt;)I`; `safeCall(Lreview/KABox;)I`; `bang(Lreview/KABox;)I`; `alsoFresh([I)Lreview/KABox;`; `defaultArg(Lreview/KABox;)I`; `fillLoop(Lreview/KABox;I)I`; `KACtr#<init>()V`; `KACtr#next()I`; `KAPt#<init>(ILreview/KAHold;J)V`; `KAFrame#<init>()V` | emitted form: 1 |
| `tests/fixtures/review/M4/KRejects.kt` | `KRPt#<init>(ILreview/KRHold;)V`; `KRHold#<init>()V`; `KRLate#<init>()V`; `tickOpen(Lreview/KROpen;)I`; `useOpen(Lreview/KROpen;)I`; `useSealed(Lreview/KRSeal;)I`; `anon()I`; `copyDefault(Lreview/KRPair;)I`; `elvis(Lreview/KRBox;)I`; `swap(Lreview/KRBox;Lreview/KRBox;)V` | dispatch: 15,33; hierarchy/nest: 33,42 |
| `tests/fixtures/review/M4/KShare.kt` | `shareField(Lreview/KSBox;Lreview/KSBox;)V`; `alsoStore(Lreview/KSBox;[I)Lreview/KSBox;`; `KSBox#setW2([I)V`; `KSCell#<init>(Lreview/KSBox;)V`; `KSCtr#setW([I)V`; `KSBox#getV()[I`; `KSCtr#getW()[I`; `KSCell#getB()Lreview/KSBox;`; `applyBuilder(Lreview/KSBox;)Lreview/KSBox;`; `selfFill(Lreview/KSBox;)V`; `tickSame(Lreview/KSCtr;)I` | emitted form: 1; test/cast: 38,40 |
| `tests/fixtures/review/M4/README.md` | whole-file/probe (no `method:` selector) | dispatch: 36; hierarchy/nest: 39; test/cast: 3,40,41,45 |
| `tests/fixtures/review/M4/Rejects.java` | `argAssign2(Lreview/JBox;)V`; `condStore2(Lreview/JBox;Z)V`; `staleAfterCall(Lreview/JBox;)I`; `loopKill(Lreview/JCell;I)I`; `loopMoveTwice(Lreview/JCell;I)V`; `loopVal(Lreview/JHold;I)Lreview/JPt;`; `retLoop([[II)[I`; `retLoopNull(Lreview/JCell;I)Lreview/JBox;`; `rowsViaCall(Lreview/JCell;I)I`; `idxField(Lreview/JCell;I)V`; `lenIdx(Lreview/JCell;)V`; `viaLocal(Lreview/JCell;)V`; `JPt#<init>(ILreview/JHold;J)V`; `JPt#<init>(ILreview/JHold;B)V`; `JPt#<init>(IS)V`; `JRec#<init>(II)V`; `JRec#<init>(I)V`; `viaDefault(Lreview/JSq;)I`; `viaIface(Lreview/JSq;)I`; `tickAnon(Lreview/JOpen;)I`; `mkAnon(I)I`; `useNested(Lreview/JExt;)I`; `useAbs(Lreview/JAbsBase;)I`; `builder(I)Lreview/JBox;` | dispatch: 45,47,68; test/cast: 36,38,40,48,54,67,68,70,71 |
| `tests/fixtures/review/M4/ShareReturns.java` | `tempThenRet(Lreview/RBox;)[I`; `retAssign(Lreview/RBox;I)[I`; `retAssignObj(Lreview/RCell;)Lreview/RBox;`; `condStore(Lreview/RBox;Z)[I`; `moveThenPart(Lreview/RCell;)Lreview/RBox;`; `freshRowsMoved(Lreview/RCell;)[[I`; `RBox#self()Lreview/RBox;`; `RBox#setX(I)Lreview/RBox;`; `RCtr#getW()[I`; `leafField(Lreview/RFrame;)Lreview/RCtr;` | test/cast: 19 |
| `tests/fixtures/review/M4/expected/Accepts.ecj.txt` | whole-file/probe (no `method:` selector) | test/cast: 4,17,32,33,34,45,48,50,62,64,68,74 |
| `tests/fixtures/review/M4/expected/Accepts.javac.txt` | whole-file/probe (no `method:` selector) | test/cast: 4,17,32,33,34,45,48,50,62,64,68,74 |
| `tests/fixtures/review/M4/expected/KAccepts.kotlinc.txt` | whole-file/probe (no `method:` selector) | test/cast: 8,11,13,18,19,20,23,24,28 |
| `tests/fixtures/review/M4/expected/KRejects.kotlinc.txt` | whole-file/probe (no `method:` selector) | dispatch: 40; library/default arm: 10; test/cast: 5,12,15,18,22,23,26,34 |
| `tests/fixtures/review/M4/expected/Rejects.ecj.txt` | whole-file/probe (no `method:` selector) | dispatch: 29,49,53; test/cast: 4,17,20,22,23,35,43 |
| `tests/fixtures/review/M4/expected/Rejects.javac.txt` | whole-file/probe (no `method:` selector) | dispatch: 29,49,53; test/cast: 4,17,20,22,23,35,43 |
| `tests/fixtures/review/M4/expected/ShareReturns.ecj.txt` | whole-file/probe (no `method:` selector) | test/cast: 3,17 |
| `tests/fixtures/review/M4/expected/ShareReturns.javac.txt` | whole-file/probe (no `method:` selector) | test/cast: 3,17 |
| `tests/fixtures/review/M4/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 7,29 |
| `tests/fixtures/review/M4/tools/Judge.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 192; test/cast: 182 |
| `tests/fixtures/review/M5-F3a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 26,38,47,65,72,73,82,85 |
| `tests/fixtures/review/M5-F3a/expected/changed-lines.sha256` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M5-F3a/expected/plant.tsv` | whole-file/probe (no `method:` selector) | test/cast: 4,8,19,32,40,60,63,73,86,93,94,95,96,97,105,106,107,108,109,110,111,112,117,118,121,122,125,126,127,152,156,157,178 |
| `tests/fixtures/review/M5-F3a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 22,84,89 |
| `tests/fixtures/review/M5-F3a/tools/Plant5.java` | whole-file/probe (no `method:` selector) | test/cast: 81,136,177,182,183,187 |
| `tests/fixtures/review/M5-F3a/tools/Statics5.java` | whole-file/probe (no `method:` selector) | test/cast: 5,6,7,8,45,46,48,50,62 |
| `tests/fixtures/review/M5-F3a/tools/dumps5.py` | whole-file/probe (no `method:` selector) | test/cast: 15,16,17,24,104,105,131,148,150,254,311,323,328,330 |
| `tests/fixtures/review/M5-F3a/tools/patches5.py` | whole-file/probe (no `method:` selector) | test/cast: 52,62,65,80,81,155,194,195,198,224 |
| `tests/fixtures/review/M5-F3a/tools/power5.py` | whole-file/probe (no `method:` selector) | test/cast: 126 |
| `tests/fixtures/review/M5-F3a/tools/sawplants5.py` | whole-file/probe (no `method:` selector) | test/cast: 3,4,16,18,19,122,126,144 |
| `tests/fixtures/review/M5-F3b-f1/tools/Derive.java` | whole-file/probe (no `method:` selector) | test/cast: 22,30,53,54,60,64 |
| `tests/fixtures/review/M5-F3b-f1/tools/Tables.java` | whole-file/probe (no `method:` selector) | test/cast: 4 |
| `tests/fixtures/review/M5-F3b-f2/README.md` | whole-file/probe (no `method:` selector) | test/cast: 3,4,12,35,43,49,51,55,93,105 |
| `tests/fixtures/review/M5-F3b-f2/expected/plants.txt` | whole-file/probe (no `method:` selector) | test/cast: 13,14,27,30,31,32,33,34,37,38,39,40,41,42,43,45,46,126,127,128,129,134,135,136,137,138,139,140,141,142,159,160,178,179,180,181,182,187,188,197,198,199,202,203,206,208,209,210,211,212,213,215,216,217,232,233,236,237,240,256,257,264,265,267,268,271,281,291,292 |
| `tests/fixtures/review/M5-F3b-f2/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 100,104 |
| `tests/fixtures/review/M5-F3b-f2/probe/catalog-real.toml` | whole-file/probe (no `method:` selector) | test/cast: 28 |
| `tests/fixtures/review/M5-F3b-f2/probe/farm.py` | whole-file/probe (no `method:` selector) | test/cast: 41 |
| `tests/fixtures/review/M5-F3b-f2/probe/plants.sh` | whole-file/probe (no `method:` selector) | test/cast: 87,98,100,101 |
| `tests/fixtures/review/M5-F3b-f2/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 11,28 |
| `tests/fixtures/review/M5-F3b-f2/tools/Cause7.java` | whole-file/probe (no `method:` selector) | test/cast: 59,67,70,77,106,122,125,134,135,167,168,169,170,171,172,173,174,176,177,195,198,201,204,209,267,276,283 |
| `tests/fixtures/review/M5-F3b-f2/tools/Plant7.java` | whole-file/probe (no `method:` selector) | test/cast: 13,133 |
| `tests/fixtures/review/M5-F3b-f2/tools/standin.py` | whole-file/probe (no `method:` selector) | test/cast: 3,11,13,15,73,99,100,108,132,141,144,146,148,149,155,156,157,160,183,313 |
| `tests/fixtures/review/M5-F3b-f3/README.md` | whole-file/probe (no `method:` selector) | test/cast: 51,59,73,82 |
| `tests/fixtures/review/M5-F3b-f3/expected/caught.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89 |
| `tests/fixtures/review/M5-F3b-f3/expected/checks.txt` | whole-file/probe (no `method:` selector) | hierarchy/nest: 66 |
| `tests/fixtures/review/M5-F3b-f3/expected/g0-caught.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3 |
| `tests/fixtures/review/M5-F3b-f3/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 14,29,30,34 |
| `tests/fixtures/review/M5-F3b-f3/tools/emit/ReviewF3.java` | whole-file/probe (no `method:` selector) | test/cast: 25,29,34,38,53 |
| `tests/fixtures/review/M5-F3b-f3/tools/lift/ReviewF3.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 587,588; test/cast: 92,121,122,124,127,152,153,157,161,163,176,206,241,252,330,335,350,351,352,353,362,384,418,424,449,452,511,558,569,589,590,668,718,727,734,736,737,739,740,746,747,748,749,761,762,773,775,779,782,794,801,814,824,828,829,839,844,858,859,860,861,865,870,871,872,873,876,885 |
| `tests/fixtures/review/M5-F3b-f3/tools/own/ReviewF3.java` | whole-file/probe (no `method:` selector) | test/cast: 24,28,41,59 |
| `tests/fixtures/review/M5-F3b-f3/tools/plants.txt` | whole-file/probe (no `method:` selector) | test/cast: 27,86,246,251,254,367,484,640,668,669,703,705,708,710,730,733,764,767,789,792 |
| `tests/fixtures/review/M5-F3b-f3/tools/review/Census.java` | whole-file/probe (no `method:` selector) | test/cast: 20,146,174 |
| `tests/fixtures/review/M5-F3b-f3/tools/review/Child.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 110; test/cast: 82 |
| `tests/fixtures/review/M5-F3b-f3/tools/review/Hooks.java` | whole-file/probe (no `method:` selector) | test/cast: 24,34,67 |
| `tests/fixtures/review/M5-F3b-f3/tools/review/Judge.java` | whole-file/probe (no `method:` selector) | test/cast: 29,119,199 |
| `tests/fixtures/review/M5-F3b-f3/tools/review/Plants.java` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/review/M5-F3b-f3/tools/structure/ReviewF3.java` | whole-file/probe (no `method:` selector) | test/cast: 52,56,65,97,118,122,138,142,143,147,148,151 |
| `tests/fixtures/review/M5-F3b/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 21; test/cast: 24 |
| `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M5-F3b/expected/plant.tsv` | whole-file/probe (no `method:` selector) | hierarchy/nest: 151,152,244,246,250,252,253,258,260; test/cast: 9,10,13,16,17,18,19,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,41,45,46,47,48,49,52,53,54,72,73,74,80,81,89,90,99,104,117,122,126,127,130,224,226,264,265,266,268,270,276,277,279,281,282,285,289,291,294,296,305,309,310,311,312,313,314,321,322,323,327,328,329,330,331,343,344,345,347,354,356,387,388,389,418,427 |
| `tests/fixtures/review/M5-F3b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 11 |
| `tests/fixtures/review/M5-F3b/tools/Gen6.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 28,29,30,152,158; test/cast: 19,20,22,25,85,101,107,130,131,169,171,174,177,178 |
| `tests/fixtures/review/M5-F3b/tools/Plant6.java` | whole-file/probe (no `method:` selector) | test/cast: 32,148,205,222,223 |
| `tests/fixtures/review/M5-F3b/tools/Probes6.java` | whole-file/probe (no `method:` selector) | test/cast: 32,73,142,311,313,315 |
| `tests/fixtures/review/M5-F3b/tools/Statics6.java` | whole-file/probe (no `method:` selector) | test/cast: 5,68,70 |
| `tests/fixtures/review/M5-F3b/tools/probes6.asm` | whole-file/probe (no `method:` selector) | test/cast: 8,9,141 |
| `tests/fixtures/review/M5-F3b/tools/probes6.py` | whole-file/probe (no `method:` selector) | test/cast: 86,111,153,165,205 |
| `tests/fixtures/review/M5-F3b/tools/runs.txt` | whole-file/probe (no `method:` selector) | test/cast: 12,16 |
| `tests/fixtures/review/M5-F4/README.md` | whole-file/probe (no `method:` selector) | dispatch: 85,86; test/cast: 46,61 |
| `tests/fixtures/review/M5-F4/probes/Comments.asm` | whole-file/probe (no `method:` selector) | test/cast: 5,6,8,40,44 |
| `tests/fixtures/review/M5-F4/probes/SelectReads.asm` | whole-file/probe (no `method:` selector) | dispatch: 2,9,10,21,31,41,51,61,71,81,91,96,101; test/cast: 8,14,18,24,28,34,38,44,48,54,58,64,68,74,78,84,88,119,146,177,215,252,276,287,325,350,378 |
| `tests/fixtures/review/M5-F4/run.sh` | whole-file/probe (no `method:` selector) | dispatch: 148; test/cast: 52,123,170,181,183,189,204 |
| `tests/fixtures/review/M5-F4/tools/Refusals5.java` | whole-file/probe (no `method:` selector) | dispatch: 996,1063,1116,1270,1463,1467,1470,1477; hierarchy/nest: 468,523,1264,1460,1711; test/cast: 82,121,385,408,411,412,413,674,709,710,711,712,713,717,719,732,740,742,750,782,784,799,805,806,811,827,834,835,842,843,864,878,880,947,948,970,982,983,995,997,1001,1036,1076,1165,1194,1224,1225,1226,1227,1230,1235,1248,1261,1271,1273,1280,1315,1327,1328,1329,1332,1347,1348,1501,1522,1526,1535,1539,1578,1579,1580,1587,1589,1590,1623,1626,1655,1686 |
| `tests/fixtures/review/M5-F4/tools/headers5.py` | whole-file/probe (no `method:` selector) | test/cast: 33,102,111,132,184 |
| `tests/fixtures/review/M5-F4/tools/leancomments.py` | whole-file/probe (no `method:` selector) | test/cast: 11,12,44,90,124,138,148,175,214,219,225 |
| `tests/fixtures/review/M5-T1-f1/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 96,97; test/cast: 7,13,14,16,17,18,19,20,26,46,70,77,88,102,121,123,129,145,151,152,159,164,168,178,204 |
| `tests/fixtures/review/M5-T1-f1/expected/form.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,6,11,16,21,26,31,36,41,46,51,56 |
| `tests/fixtures/review/M5-T1-f1/expected/form2.txt` | whole-file/probe (no `method:` selector) | hierarchy/nest: 128,131,138; test/cast: 4,9,14,19,24,29,34,39,44,49,54,59,64,69,74,79,84,129,134,139,144,214,219,224,229,231,233,234 |
| `tests/fixtures/review/M5-T1-f1/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,19,24,25,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,90,91,100,104,105,106,107,108,109,110,111,112,113,114,115,116,118,119,120,121,122,124,125,126,127,128,129,130,131,135,136,137,138,147,153,154,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,183,184,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,215,217,219,220,221,222,224,226,227,228,229,231,232,233,234,235,236,238,240,241,242,243,245,246,247,248,249,250,252,254,255,256,257,259,261,262,263,264,266,268,269,270,271,273,275,276,277,278,280,282,283,284,285,287,289,290,291,292,294,296,297,298,299,301,303,304,305,306,308,310,311,312,313,315,316,317,318,319,320,322,324,325,326,327,329,331,332,333,334,336,338,339,340,341,343,345,346,347,348,350,352,353,354,355,357 |
| `tests/fixtures/review/M5-T1-f1/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 6,7,8,26,34,116,128,175,180,184,203,204,205,207,211,213,215,217,219,221,222,223,224,225,226,227,228,229,232,234,235,238,240,241,242,244,248,274,276,277,279,280,282,283,285,287,289,291,293,296,298,300,303,305,307,310,312,313,330,339,341,353,360,371,375,379,382,384,393,395,397,399,403,405,459,460 |
| `tests/fixtures/review/M5-T1-f1/tools/Form1f1.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 200; test/cast: 20,23,24,27,40,75,94,96,166,189,210,211,220,225,238,239,240,247,253,255,300,309,327,328,344 |
| `tests/fixtures/review/M5-T1-f1/tools/Form2f1.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 189,190,196,286; test/cast: 20,27,83,102,179,205,230,237,244,248,261,276,298,299,301,312,324,325,372,379,401 |
| `tests/fixtures/review/M5-T1-f1/tools/Plant2f1.java` | whole-file/probe (no `method:` selector) | test/cast: 54,55,62,88 |
| `tests/fixtures/review/M5-T1-f1/tools/Probe1f1.java` | whole-file/probe (no `method:` selector) | dispatch: 746,1193; hierarchy/nest: 897,920,922,1178,1248,1259,2844,2928,2941,3038,3174,3245,3293,3303,3312,3323; test/cast: 49,50,52,53,115,125,173,233,253,303,311,336,339,346,360,379,381,397,399,404,406,445,453,462,494,499,505,511,512,515,516,518,519,530,539,541,544,545,546,554,556,563,565,567,568,570,572,593,600,606,644,645,647,664,674,676,677,683,693,696,697,706,712,724,725,736,747,750,751,761,762,764,767,768,781,789,790,803,805,806,820,823,826,844,849,857,867,873,874,877,882,883,886,887,902,908,909,919,930,935,936,940,941,942,943,951,956,958,959,964,965,977,983,986,988,989,991,993,1034,1101,1123,1141,1142,1144,1176,1183,1189,1255,1278,1285,1286,1287,1288,1289,1290,1291,1292,1293,1294,1295,1296,1297,1300,1306,1338,1344,1368,1386,1431,1433,1461,1466,1473,1478,1484,1492,1493,1563,1580,1586,1613,1647,1696,1697,1702,1703,1772,1794,1822,1837,1843,1906,1986,1999,2059,2067,2068,2102,2153,2157,2215,2244,2270,2271,2277,2278,2402,2406,2409,2415,2425,2449,2454,2461,2505,2604,2622,2687,2697,2698,2732,2750,2777,2792,2798,2843,2857,2864,2872,2873,2882,2891,2906,2911,2912,2917,2918,2925,2931,2932,2944,2945,2954,2959,2960,2970,2975,2977,3042,3060,3075,3081,3090,3097,3099,3101,3112,3118,3133,3140,3142,3144,3145,3155,3160,3162,3163,3164,3178,3181,3182,3211,3219,3221,3224,3229,3230,3233,3234,3244,3250,3253,3255,3265,3266,3273,3278,3298,3311,3333,3348,3355,3361,3383,3416 |
| `tests/fixtures/review/M5-T1-f2/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 26,28; test/cast: 4,13,14,25,30 |
| `tests/fixtures/review/M5-T1-f2/expected/summary-deep.txt` | whole-file/probe (no `method:` selector) | test/cast: 5,6 |
| `tests/fixtures/review/M5-T1-f2/expected/summary.txt` | whole-file/probe (no `method:` selector) | test/cast: 5,6 |
| `tests/fixtures/review/M5-T1-f2/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 9,25,69,84 |
| `tests/fixtures/review/M5-T1-f2/tools/Probe1f2.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 55,399,402,511,759,966; test/cast: 103,302,306,329,401,548,678,689,744,762,769,910,918,939,941 |
| `tests/fixtures/review/M5-T1-f2/tools/Reader2.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 55,56,58; test/cast: 17 |
| `tests/fixtures/review/M5-T1-f2/tools/plants.py` | whole-file/probe (no `method:` selector) | hierarchy/nest: 21 |
| `tests/fixtures/review/M5-T10a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 18,44 |
| `tests/fixtures/review/M5-T10a/tools/keys.sh` | whole-file/probe (no `method:` selector) | test/cast: 6,7 |
| `tests/fixtures/review/M5-T10a/tools/polls.sh` | whole-file/probe (no `method:` selector) | test/cast: 7 |
| `tests/fixtures/review/M5-T10a/tools/rows.sh` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M5-T10b-port/README.md` | whole-file/probe (no `method:` selector) | test/cast: 76 |
| `tests/fixtures/review/M5-T10b-port/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M5-T10b-port/tools/form.sh` | whole-file/probe (no `method:` selector) | test/cast: 9 |
| `tests/fixtures/review/M5-T10b/README.md` | whole-file/probe (no `method:` selector) | test/cast: 65,83,119 |
| `tests/fixtures/review/M5-T10b/tools/Collect.java` | whole-file/probe (no `method:` selector) | test/cast: 29,35,139,140 |
| `tests/fixtures/review/M5-T10b/tools/plant.sh` | whole-file/probe (no `method:` selector) | test/cast: 13,61 |
| `tests/fixtures/review/M5-T10b/tools/t3cut.py` | whole-file/probe (no `method:` selector) | test/cast: 6,55 |
| `tests/fixtures/review/M5-T10b/tools/utf8.sh` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M5-T1a/ClinitNotStatic.asm` | whole-file/probe (no `method:` selector) | hierarchy/nest: 4; test/cast: 9,14,40 |
| `tests/fixtures/review/M5-T1a/Clinits2.asm` | whole-file/probe (no `method:` selector) | test/cast: 5,7,9,12,30,54,75 |
| `tests/fixtures/review/M5-T1a/Floats.java` | whole-file/probe (no `method:` selector) | test/cast: 4,5 |
| `tests/fixtures/review/M5-T1a/Loader3.asm` | whole-file/probe (no `method:` selector) | test/cast: 6,8,11 |
| `tests/fixtures/review/M5-T1a/MissingType.asm` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M5-T1a/NullShare.java` | whole-file/probe (no `method:` selector) | test/cast: 6,7 |
| `tests/fixtures/review/M5-T1a/PrivateRead.asm` | whole-file/probe (no `method:` selector) | test/cast: 9 |
| `tests/fixtures/review/M5-T1a/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 39,142,178,181,190,193,213; test/cast: 31,38,41,42,43,83,137,144,165,166,181,189,190,195,196,210,279,280 |
| `tests/fixtures/review/M5-T1a/ResolveOrder.asm` | whole-file/probe (no `method:` selector) | test/cast: 6 |
| `tests/fixtures/review/M5-T1a/Writes2.asm` | whole-file/probe (no `method:` selector) | test/cast: 111,115,163,167 |
| `tests/fixtures/review/M5-T1a/expected/probes.txt` | whole-file/probe (no `method:` selector) | hierarchy/nest: 660,661,668,670,677,679,686,739,747,750,758,761,769,812,817,820; test/cast: 101,110,256,259,557,572,582,612 |
| `tests/fixtures/review/M5-T1a/expected/text1.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,7,8,10,11,14,15,18,26,30,31,42,47,49,50,51,52,57,63,64,69,72,73,77,82 |
| `tests/fixtures/review/M5-T1a/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 183,225,229,255,256,258,259; test/cast: 175,176,266,268,313,353 |
| `tests/fixtures/review/M5-T1a/tools/Probe5.java` | whole-file/probe (no `method:` selector) | dispatch: 1579; hierarchy/nest: 69,500,503,504,518,709,710,712,1422,1518,1605,1614,1709,1711,1787,1793,1794,1798,1799,1809,1814,1824,1829,1830,1835,1836,1846,1852,1853,1854,1867,1868,1874,1951,1952,1953,1954,1966,1974,1980,1991,2396; test/cast: 68,210,224,283,499,509,515,543,566,567,614,617,866,908,910,913,930,933,936,939,983,984,987,991,995,999,1020,1032,1033,1182,1199,1283,1300,1330,1411,1434,1437,1444,1543,1545,1546,1547,1548,1550,1560,1561,1562,1573,1575,1576,1578,1580,1640,1649,1655,1665,1674,1676,1677,1679,1682,1754,1756,1757,1759,1761,1775,1800,1874,1894,1900,1905,1907,1908,1910,1912,1915,1920,1921,1924,1925,1951,2053,2058,2204,2210,2218,2220,2226,2232,2238,2241,2260,2284,2288,2290,2291,2292,2293,2295,2302,2309,2310,2311,2332,2335,2340,2342,2343,2356,2359,2367,2374,2376,2377,2381,2383,2393,2398,2400,2401,2403,2405,2419,2482,2483,2603,2605,2606 |
| `tests/fixtures/review/M5-T1a/tools/Text1.java` | whole-file/probe (no `method:` selector) | test/cast: 83,105,108,109,118,120,123,124,129,145,183,187,189,195,244,315,335,425,468,502,504,507,522,523,524,530,546,559,578,579,580,583,587,591,595,671,686,698,699,712,713,787,790,842,936,1179,1266,1273,1274,1275,1278,1328,1331,1332,1336,1338,1339,1340,1341,1343,1348,1352,1362,1365,1377,1378,1379,1414 |
| `tests/fixtures/review/M5-T1a/tools/attrs.py` | whole-file/probe (no `method:` selector) | hierarchy/nest: 13 |
| `tests/fixtures/review/M5-T1b/README.md` | whole-file/probe (no `method:` selector) | test/cast: 22,41 |
| `tests/fixtures/review/M5-T1b/mutation-rebase/own-off-alias-store-fresh-allocations.patch` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/review/M5-T1b/mutation-rebase/own-off-alias-store-params-borrowed.patch` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/review/M5-T1b/tools/Own5.java` | whole-file/probe (no `method:` selector) | test/cast: 24,26,90,121,123,125,126,128,136,155,157,159,164,204,206,207,209,214,217,227,228,229,230,231,232,257,264 |
| `tests/fixtures/review/M5-T1b/tools/Plants5.java` | whole-file/probe (no `method:` selector) | test/cast: 41,46,49,50,75,76,78,79 |
| `tests/fixtures/review/M5-T1b/tools/Probes5.java` | whole-file/probe (no `method:` selector) | test/cast: 245,247,248,296,306,323,325,338,341 |
| `tests/fixtures/review/M5-T1b/tools/Review5.java` | whole-file/probe (no `method:` selector) | test/cast: 28,116,117,140,141,168,186,187,189,190,191,193,194,218,221,226,236 |
| `tests/fixtures/review/M5-T1c/README.md` | whole-file/probe (no `method:` selector) | test/cast: 4,43,44 |
| `tests/fixtures/review/M5-T1c/expected/verdicts.txt` | whole-file/probe (no `method:` selector) | test/cast: 5,6,9,22,23,24,25,26,27,28,29 |
| `tests/fixtures/review/M5-T1c/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 3,18,141 |
| `tests/fixtures/review/M5-T1c/tools/consts5c.py` | whole-file/probe (no `method:` selector) | test/cast: 12,20,77,81,83,103,106,109,113,120,134 |
| `tests/fixtures/review/M5-T1c/tools/gen5c.py` | whole-file/probe (no `method:` selector) | test/cast: 80,160,165,283,370 |
| `tests/fixtures/review/M5-T1d-d3/README.md` | whole-file/probe (no `method:` selector) | test/cast: 35 |
| `tests/fixtures/review/M5-T1d-d3/expected/probes.txt` | whole-file/probe (no `method:` selector) | library/default arm: 193; test/cast: 50,57,141,295,428,540 |
| `tests/fixtures/review/M5-T1d-d3/probes/KReaders.kt` | `KReadersKt#readTop()I`; `KReadersKt#readVol()I`; `KReadersKt#getCounter()I`; `KReadersKt#setCounter(I)V`; `KReadersKt#readTable()I`; `Comp#inClass()I`; `Comp$Companion#inComp()I`; `Comp$Companion#stat()I`; `Comp#stat()I`; `Obj#inObj()I`; `KReadersKt#readLate()I` | test/cast: 12 |
| `tests/fixtures/review/M5-T1d-d3/probes/Offsets.asm` | `t0()I`; `t1()I`; `t2()I`; `t3()I`; `l0()I`; `l1()I`; `l2()I`; `l3()I`; `wides()I`; `skip()I`; `bFirst()I`; `aFirst()I`; `kOnly()I`; `ov()I`; `ov(I)I`; `OffsetsI#iread()I` | test/cast: 23,31,156 |
| `tests/fixtures/review/M5-T1d-d3/probes/Readers.java` | `Readers#inc()I`; `Readers#same()I`; `Readers#read()I`; `Readers#two()I`; `Readers#readCallee()I`; `Readers#bumpThenRead()I`; `Readers#arr()I`; `Readers#viaFinal()I`; `Readers#own()I`; `Readers#ctorRead()I`; `Readers#asserts(I)I`; `Readers#enumRead()I`; `Readers#enumSwitch(Lreview/Color;)I`; `Readers#nestRead()I`; `Holder#<init>()V`; `Readers$In#peek()I` | test/cast: 22 |
| `tests/fixtures/review/M5-T1d-d3/probes/Supers.asm` | `Supers#sub()I`; `Supers#iface()I`; `Supers#viaImpl()I`; `Supers#ifaceWritten()I` | test/cast: 16 |
| `tests/fixtures/review/M5-T1d-d3/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 76 |
| `tests/fixtures/review/M5-T1d-d3/tools/ReadForm.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 540; test/cast: 103,104,107,138,139,149,156,163,169,209,215,293,363,384,533 |
| `tests/fixtures/review/M5-T1d-d3/tools/Statics5.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 121,122,123; test/cast: 31,32,78,165,218,296,297,316,317,458,497 |
| `tests/fixtures/review/M5-T1d-d3/tools/readers.txt` | whole-file/probe (no `method:` selector) | test/cast: 6,7,8,9,14,15,21,24 |
| `tests/fixtures/review/M5-T1d/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 86; test/cast: 4,5,15,20,33,74,90 |
| `tests/fixtures/review/M5-T1d/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 79,121 |
| `tests/fixtures/review/M5-T1d/tools/Cf1d.java` | whole-file/probe (no `method:` selector) | test/cast: 128 |
| `tests/fixtures/review/M5-T1d/tools/Enc1d.java` | whole-file/probe (no `method:` selector) | test/cast: 21,199,211,220 |
| `tests/fixtures/review/M5-T1d/tools/Review1d.java` | whole-file/probe (no `method:` selector) | hierarchy/nest: 582,597,608,609,611,906; test/cast: 41,109,120,139,250,279,403,417,452,464,474,476,487,488,489,491,501,502,504,523,586,588,590,601,622,623,624,625,626,635,637,638,646,651,683,684,687,688,690,692,693,703,705,712,714,723,724,725,726,727,728,736,737,739,748,759,771,778,804,805,807,808,810,811,824,825,827,832,835,838,844,851,853,856,862,865,872,893,896,908,911,918,925,926,927,928,929,930,932,933,934,937,938,964,970,1012,1017,1065 |
| `tests/fixtures/review/M5-T1d/tools/plants1d.py` | whole-file/probe (no `method:` selector) | test/cast: 17,20,26,29,33,39,40,41,54,55 |
| `tests/fixtures/review/M5-T2-f1/README.md` | whole-file/probe (no `method:` selector) | test/cast: 1,26 |
| `tests/fixtures/review/M5-T2-f1/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 7 |
| `tests/fixtures/review/M5-T2-f1/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 3,7,19,91,100,126 |
| `tests/fixtures/review/M5-T2-f1/tools/Bound2f1.java` | whole-file/probe (no `method:` selector) | test/cast: 23,35,127,129,133,134,135,136,139,143,144,145,146,151,152,167,234,248,249 |
| `tests/fixtures/review/M5-T2-f1/tools/Probe2f1.java` | whole-file/probe (no `method:` selector) | test/cast: 34,40,111,144,186,192,204,221,222,244,256,258,259,338,347,357,359,361,397,399,407,408,445,450,452,473,481,483,528,546 |
| `tests/fixtures/review/M5-T2a/Escapes.asm` | whole-file/probe (no `method:` selector) | test/cast: 3,10,11,16,18,21,23,25,28,31,35,37,40,42,45,47,50,52,55,57,59,67 |
| `tests/fixtures/review/M5-T2a/FakeMath.asm` | whole-file/probe (no `method:` selector) | test/cast: 5,8,13,19,21 |
| `tests/fixtures/review/M5-T2a/JavaPkg.asm` | whole-file/probe (no `method:` selector) | test/cast: 8,14,22,30,38,46,48,51,53,56,58,61,63 |
| `tests/fixtures/review/M5-T2a/README.md` | whole-file/probe (no `method:` selector) | test/cast: 7,9,42,51,73,76,92,109,111,112,121,130,131,137,142,143,190 |
| `tests/fixtures/review/M5-T2a/Receiver.asm` | whole-file/probe (no `method:` selector) | test/cast: 3,4,12,13,14,15,16,21,30,40,49 |
| `tests/fixtures/review/M5-T2a/Recorded.asm` | whole-file/probe (no `method:` selector) | test/cast: 11,12,13,14,15,18,20,24,27,29,32,36,38,40,68,70,72,76 |
| `tests/fixtures/review/M5-T2a/Rows.java` | whole-file/probe (no `method:` selector) | test/cast: 18,19,25,26,59,62,65,69,70,77,80,83,87,88,95,98,104,105,110,111,332,333,334,335,336,342,343 |
| `tests/fixtures/review/M5-T2a/Template.asm` | whole-file/probe (no `method:` selector) | test/cast: 4,9,18,21,26 |
| `tests/fixtures/review/M5-T2a/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 7,9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,54,56,58,59,61,63,65,67,69,71,79,80,81,84,86,94,95,96,99,101,109,110,111,114,116,124,125,126,129,131,139,140,141,144,146,154,155,156,159,161,164,165,167,168,169,170,174,175,178,181,184,187,198,221,222,239,242,247,248,249,252,253,255,256,258,259,261,262,264,265,267,268,270,271,273,276,279,280,281,283,285,286,287,291,292,298,300,305,307,312,314,319,321,326,328,335,342,349,351,352,354,356,363,367,369,371,372,373,374,378,380,382,384,386,388,390,392,393,394 |
| `tests/fixtures/review/M5-T2a/expected/rows.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291,292,293,294,295,296,297,298,299,300,301,302,303,304,305,306,307,308,309,310,311,312 |
| `tests/fixtures/review/M5-T2a/expected/text.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16 |
| `tests/fixtures/review/M5-T2a/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 23,24,28,52,106,111,119,128,139,140,160,161,169,170,176,185,189,191,193,210,213,237,239,242,247,249,250,262,264,268,271,274,284,289,291,294,319,325,376,380,386,387,397,407,410,412,414,419,422,424,425,427,444,446,451,452,454,456,458,459,462,463,464,466,467,490,494,496,497,509,515,517,530 |
| `tests/fixtures/review/M5-T2a/tools/Form2a.py` | whole-file/probe (no `method:` selector) | test/cast: 21,22,80,84,110,128,129,138,140 |
| `tests/fixtures/review/M5-T2a/tools/Probe2a.java` | whole-file/probe (no `method:` selector) | dispatch: 400,481,649,1217; hierarchy/nest: 226,228,319,1118,1159,1168; test/cast: 45,52,59,76,79,82,100,101,135,139,400,479,504,528,586,588,595,597,656,932,933,940,942,944,946,951,957,981,993,1087,1089,1093,1094,1095,1097,1101,1102,1104,1107,1108,1109,1115,1119,1121,1126,1128,1129,1135,1139,1141,1146,1148,1149,1155,1160,1162,1163,1169,1171,1172,1182,1187,1197,1201,1203,1204,1218,1219,1222,1223,1227,1228,1229,1230,1231,1234,1235,1236,1238,1240,1241,1242,1243,1244,1250,1255,1256,1257,1258,1259,1261,1263,1268,1270,1271,1375,1379,1382,1383 |
| `tests/fixtures/review/M5-T2a/tools/Template2a.py` | whole-file/probe (no `method:` selector) | test/cast: 37,63,71 |
| `tests/fixtures/review/M5-T2a/tools/Text2a.java` | whole-file/probe (no `method:` selector) | test/cast: 45,46,47,195,196,197,198,199,200,201,202,203,242,457 |
| `tests/fixtures/review/M5-T2a/tools/Words2a.java` | whole-file/probe (no `method:` selector) | test/cast: 15,25,81 |
| `tests/fixtures/review/M5-T2b/README.md` | whole-file/probe (no `method:` selector) | hierarchy/nest: 20,43; test/cast: 7,39 |
| `tests/fixtures/review/M5-T2b/run.sh` | whole-file/probe (no `method:` selector) | hierarchy/nest: 2,107; test/cast: 3,64 |
| `tests/fixtures/review/M5-T2b/tools/Jdk2b.java` | whole-file/probe (no `method:` selector) | test/cast: 15,144,145,328 |
| `tests/fixtures/review/M5-T2b/tools/Run2b.lean` | whole-file/probe (no `method:` selector) | hierarchy/nest: 4 |
| `tests/fixtures/review/M5-T2b/tools/plants2b.py` | whole-file/probe (no `method:` selector) | hierarchy/nest: 9,17,18,20,21,23,24,27,28,63,64 |
| `tests/fixtures/review/M5-T2b/tools/types2b.py` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M5-T2c/JdkObjects.java` | `freshSelf(I)[I`; `loopShift([II)V`; `recShift([II)V`; `replaceRow([[I[II)V`; `copyChain([I)[I`; `inSwitch([II)I`; `JHolder#shiftW(I)V`; `JHolder#fillThenRead(I)I`; `JHolder#copyVToNew(I)V`; `JHolder#crossFields(I)V` | test/cast: 9,18,19,20,22 |
| `tests/fixtures/review/M5-T2c/JdkPaths.java` | `shiftUp([II)V`; `shiftDown([II)V`; `viaAlias([II)I`; `rowSelf([[II)V`; `rowsDistinct([[JI)V`; `fillRowThenRead([[II)I`; `copyThenWrite([I)I`; `copyIntoCopy([II)[I`; `fillNarrow([BI)V`; `fillBool([ZZ)V`; `fillChar([CI)V`; `fillShortConst([S)V`; `boolTernaryFill([ZI)I`; `nullFillDead(I)I`; `divBeforeNull(II)I`; `readBeforeNull([II)I`; `copyOfNull(I)I`; `copyOfLen([II)[I`; `copyRowToParam([[I[II)V` | test/cast: 22,23,25 |
| `tests/fixtures/review/M5-T2c/JdkRefusedRaw.asm` | `deadAfter([I[II)I`; `deadAfterAbs(II)I` | test/cast: 11,33,35 |
| `tests/fixtures/review/M5-T2c/JdkRefusedUnverified.asm` | `lenAfterCopy([I[I)V`; `underflowAfterCopy([I[IF)V`; `lenAfterAbs(I)I` | test/cast: 13,25,50,52 |
| `tests/fixtures/review/M5-T2c/README.md` | whole-file/probe (no `method:` selector) | dispatch: 133; test/cast: 7,8,44,81,84,87,98,105,132,146,152 |
| `tests/fixtures/review/M5-T2c/expected/probes.txt` | whole-file/probe (no `method:` selector) | test/cast: 1,4,7,11,12,20,21 |
| `tests/fixtures/review/M5-T2c/expected/rows.txt` | whole-file/probe (no `method:` selector) | dispatch: 13; test/cast: 4,15,18,19,20,22,23,24,27,29,33,34,35,36,37 |
| `tests/fixtures/review/M5-T2c/expected/validator/V-CALL-2--unlisted.ir.json` | whole-file/probe (no `method:` selector) | test/cast: 46 |
| `tests/fixtures/review/M5-T2c/expected/verdicts.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,8,9,10,11,12,13,14,17,19,20,21,23,24,30,38,44,45,46,47,48,49,50,53,55,56,57,59,60,66 |
| `tests/fixtures/review/M5-T2c/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 31,35,40,41,42,104,110,111,113,131,141,142,143,154,155,157,158,164,166,180,217,242 |
| `tests/fixtures/review/M5-T2c/tools/Resources2c.java` | whole-file/probe (no `method:` selector) | test/cast: 33,34,130 |
| `tests/fixtures/review/M5-T2c/tools/Review2c.java` | whole-file/probe (no `method:` selector) | test/cast: 98,107,114,121,122,124,127,143,146,152,222,244,251,260,273,277,287,289 |
| `tests/fixtures/review/M5-T2c/tools/rows.sh` | whole-file/probe (no `method:` selector) | dispatch: 10; test/cast: 7,9,10,11,13 |
| `tests/fixtures/review/M5-T2c/tools/rows/R1.java` | whole-file/probe (no `method:` selector) | test/cast: 24,25,27,30,36,45 |
| `tests/fixtures/review/M5-T2c/tools/rows/R3.java` | whole-file/probe (no `method:` selector) | dispatch: 16; test/cast: 7,10 |
| `tests/fixtures/review/M5-T2c/tools/rows/R3Raw.asm` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M5-T2c/tools/rows/RBase.asm` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M5-T2c/tools/rows/RK.java` | whole-file/probe (no `method:` selector) | test/cast: 41 |
| `tests/fixtures/review/M5-T2c/tools/sites2c.py` | whole-file/probe (no `method:` selector) | test/cast: 39 |
| `tests/fixtures/review/M5-T2d/README.md` | whole-file/probe (no `method:` selector) | dispatch: 26; test/cast: 26 |
| `tests/fixtures/review/M5-T2d/probes/review2d/Debuggee.java` | whole-file/probe (no `method:` selector) | test/cast: 6,7 |
| `tests/fixtures/review/M5-T2d/reads` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M5-T2d/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/review/M5-T2d/tools/Probe2d.java` | whole-file/probe (no `method:` selector) | dispatch: 487,497,615,619,620,658,662,664; hierarchy/nest: 276,346,354,801,906,913,935,942,946,947,976,988; test/cast: 58,90,91,92,93,94,95,104,105,106,108,109,124,148,153,175,185,208,253,279,292,299,301,330,332,342,347,349,362,366,368,370,371,372,374,387,392,393,394,395,396,397,398,399,400,401,402,405,406,407,408,409,410,411,412,413,414,415,416,417,419,420,421,422,423,424,425,426,427,428,429,430,431,432,446,450,455,464,469,472,479,483,488,489,493,494,498,499,503,504,505,507,508,510,513,514,516,517,519,521,523,525,526,528,532,533,534,537,542,543,544,550,551,581,583,585,587,588,590,592,594,595,596,597,598,599,604,607,609,611,613,615,616,618,620,622,623,624,625,626,628,631,633,634,635,637,638,639,640,641,642,648,650,652,653,657,659,662,664,665,667,668,674,675,691,727,728,737,738,752,754,758,761,762,774,776,812,833,848,849,850,852,853,859,860,861,865,867,916,938,952,993,997,1044,1055,1057,1058,1064,1067,1068,1114,1120,1133,1135,1136,1139,1144,1150,1162,1164,1165,1168,1232,1233,1266,1278,1282,1286,1289,1293,1300,1304,1316 |
| `tests/fixtures/review/M5-T2d/tools/Raw2d.java` | whole-file/probe (no `method:` selector) | dispatch: 298,349,445; hierarchy/nest: 49,140,142,482; test/cast: 38,63,64,299,347,381,418,420,451,546 |
| `tests/fixtures/review/M5-T2d/tools/plants.py` | whole-file/probe (no `method:` selector) | hierarchy/nest: 61,62; test/cast: 22,25,26,27,37,39,70 |
| `tests/fixtures/review/M5-T7b/README.md` | whole-file/probe (no `method:` selector) | test/cast: 28,30 |
| `tests/fixtures/review/M5-T7b/expected/trial/achates-trial.txt` | whole-file/probe (no `method:` selector) | test/cast: 71,72,179,180,182,245,246 |
| `tests/fixtures/review/M5-T7b/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M5-T7b/tools/mounts.py` | whole-file/probe (no `method:` selector) | test/cast: 66,73,227 |
| `tests/fixtures/review/M5-T8-f1/README.md` | whole-file/probe (no `method:` selector) | test/cast: 26,27,30,47,75,133 |
| `tests/fixtures/review/M5-T8-f1/consumer/build.gradle.kts` | whole-file/probe (no `method:` selector) | test/cast: 23 |
| `tests/fixtures/review/M5-T8-f1/consumer/src/test/java/p/Discover.java` | whole-file/probe (no `method:` selector) | test/cast: 26 |
| `tests/fixtures/review/M5-T8-f1/consumer/src/test/java/p/Overloads.java` | whole-file/probe (no `method:` selector) | test/cast: 8 |
| `tests/fixtures/review/M5-T8-f1/expected/diff-review-r3.txt` | whole-file/probe (no `method:` selector) | test/cast: 107,135,153,154,156,157,158,167,168 |
| `tests/fixtures/review/M5-T8-f1/expected/round2.txt` | whole-file/probe (no `method:` selector) | test/cast: 137,196,232,254 |
| `tests/fixtures/review/M5-T8-f1/expected/round3-probes3.txt` | whole-file/probe (no `method:` selector) | test/cast: 78,240,262,303,356 |
| `tests/fixtures/review/M5-T8-f1/expected/round3.txt` | whole-file/probe (no `method:` selector) | test/cast: 197 |
| `tests/fixtures/review/M5-T8-f1/expected/step0.txt` | whole-file/probe (no `method:` selector) | test/cast: 14,15,18,66,67,69,70,130,131,139,140 |
| `tests/fixtures/review/M5-T8-f1/probes2.sh` | whole-file/probe (no `method:` selector) | test/cast: 44,49,62,72 |
| `tests/fixtures/review/M5-T8-f1/probes3r.sh` | whole-file/probe (no `method:` selector) | test/cast: 10,79 |
| `tests/fixtures/review/M5-T8-f1/probes4.sh` | whole-file/probe (no `method:` selector) | test/cast: 38 |
| `tests/fixtures/review/M5-T8-f1/probes5.sh` | whole-file/probe (no `method:` selector) | test/cast: 13,44,57 |
| `tests/fixtures/review/M5-T8-f1/r2/build.gradle.kts` | whole-file/probe (no `method:` selector) | test/cast: 38 |
| `tests/fixtures/review/M5-T8-f1/r2/plants/Ids.java` | whole-file/probe (no `method:` selector) | test/cast: 17 |
| `tests/fixtures/review/M5-T8-f1/r2/plants/Nester.java` | whole-file/probe (no `method:` selector) | test/cast: 15 |
| `tests/fixtures/review/M5-T8-f1/r2/recorder/java/achates/deep/Select.java` | whole-file/probe (no `method:` selector) | test/cast: 33 |
| `tests/fixtures/review/M5-T8-f1/r3/plants/SkipInv.java` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/review/M5-T8-f1/r3/standin/NesterDeep.java` | whole-file/probe (no `method:` selector) | test/cast: 16 |
| `tests/fixtures/review/M5-T8-f1/r3/standin/Recorder.java` | whole-file/probe (no `method:` selector) | test/cast: 31,59 |
| `tests/fixtures/review/M5-T8-f1/r3/standin/Select.java` | whole-file/probe (no `method:` selector) | test/cast: 34 |
| `tests/fixtures/review/M5-T8-f1/tools/Drive4.java` | whole-file/probe (no `method:` selector) | test/cast: 148 |
| `tests/fixtures/review/M5-T8-f1/tools/ReviewWorker.java` | whole-file/probe (no `method:` selector) | test/cast: 10 |
| `tests/fixtures/review/M5-T8-f1/tools/cases.py` | whole-file/probe (no `method:` selector) | test/cast: 3 |
| `tests/fixtures/review/M5-T8-f1/tools/judge2.py` | whole-file/probe (no `method:` selector) | test/cast: 7,38 |
| `tests/fixtures/review/M5-T8-f1/tools/repo-selection.init.gradle.kts` | whole-file/probe (no `method:` selector) | test/cast: 6,14 |
| `tests/fixtures/review/M5-cpubudget/README.md` | whole-file/probe (no `method:` selector) | test/cast: 28,39,47,48,49,50,51,65,97,141,150,153,161,162,167,175,176 |
| `tests/fixtures/review/M5-cpubudget/expected/diff-f1-r2.txt` | whole-file/probe (no `method:` selector) | test/cast: 4,8,17,45,46,55,77,86 |
| `tests/fixtures/review/M5-cpubudget/expected/diff-f1-r3.txt` | whole-file/probe (no `method:` selector) | test/cast: 6,15,43,44,53,69,70,76,77,78 |
| `tests/fixtures/review/M5-cpubudget/expected/diff-f1.txt` | whole-file/probe (no `method:` selector) | test/cast: 3,6,15,43,44,47,72,73,76,118,119,122 |
| `tests/fixtures/review/M5-cpubudget/expected/diff-r1.txt` | whole-file/probe (no `method:` selector) | test/cast: 7,26,39,46 |
| `tests/fixtures/review/M5-cpubudget/expected/diff-r2.txt` | whole-file/probe (no `method:` selector) | test/cast: 8,15,35,42,59 |
| `tests/fixtures/review/M5-cpubudget/expected/diff-r3.txt` | whole-file/probe (no `method:` selector) | test/cast: 9,16,39,46 |
| `tests/fixtures/review/M5-cpubudget/expected/normal-main.txt` | whole-file/probe (no `method:` selector) | test/cast: 25 |
| `tests/fixtures/review/M5-cpubudget/expected/session-readings-r2.txt` | whole-file/probe (no `method:` selector) | test/cast: 7 |
| `tests/fixtures/review/M5-cpubudget/expected/step0-r2.txt` | whole-file/probe (no `method:` selector) | test/cast: 80,81,83,84,86,87,88,89,90,91,92,96,159,160,162,163,165,166,167,168,169,170,171,175 |
| `tests/fixtures/review/M5-cpubudget/expected/step0-r3.txt` | whole-file/probe (no `method:` selector) | test/cast: 6,10,11,12,13,14,15,48 |
| `tests/fixtures/review/M5-cpubudget/expected/step0.txt` | whole-file/probe (no `method:` selector) | test/cast: 59,60,61,62,63,77,78,79,80,81 |
| `tests/fixtures/review/M5-cpubudget/probes.sh` | whole-file/probe (no `method:` selector) | test/cast: 125 |
| `tests/fixtures/review/M5-cpubudget/probes2.sh` | whole-file/probe (no `method:` selector) | test/cast: 32 |
| `tests/fixtures/review/M5-cpubudget/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 12,18,48,50,51,56,58,182,195,326,356,404 |
| `tests/fixtures/review/M5-cpubudget/tools/fixed.py` | whole-file/probe (no `method:` selector) | test/cast: 66 |
| `tests/fixtures/review/M5-cpubudget/tools/leader.py` | whole-file/probe (no `method:` selector) | test/cast: 20 |
| `tests/fixtures/review/M5-cpubudget/tools/limit.sh` | whole-file/probe (no `method:` selector) | test/cast: 13,23 |
| `tests/fixtures/review/M5-cpubudget/tools/orphans-tier.sh` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M5-cpubudget/tools/probe-b7.sh` | whole-file/probe (no `method:` selector) | test/cast: 2 |
| `tests/fixtures/review/M5-cpubudget/tools/reap.py` | whole-file/probe (no `method:` selector) | test/cast: 144 |
| `tests/fixtures/review/M5-cpubudget/tools/rule.py` | whole-file/probe (no `method:` selector) | test/cast: 32,33,42,102,103,106 |
| `tests/fixtures/review/M5-cpubudget/tools/rule2.py` | whole-file/probe (no `method:` selector) | test/cast: 58,68,73,97,101,107,109,113,115,118,119,120,132 |
| `tests/fixtures/review/M5-cpubudget/tools/rule3.py` | whole-file/probe (no `method:` selector) | test/cast: 11,14,37,38,85,90,111,117,120,123,125,127,129,130,131 |
| `tests/fixtures/review/M5-cpubudget/tools/stopreaper.py` | whole-file/probe (no `method:` selector) | test/cast: 67,82 |
| `tests/fixtures/review/M5-cpubudget/tools/tier.sh` | whole-file/probe (no `method:` selector) | test/cast: 73 |
| `tests/fixtures/review/M5-deeprow-f1/README.md` | whole-file/probe (no `method:` selector) | test/cast: 13 |
| `tests/fixtures/review/M5-deeprow-f1/probes/Elems.java` | `ints([I)I`; `grid([[II)I`; `chars([C)I`; `bytes([B)I`; `shorts([[[S)I`; `longs([J)J`; `longFull([J)J`; `longNonNeg([J)J`; `longNeg([J)J`; `afterLong(J[I)I`; `oneOfTwo([I[I)I`; `lenAndElem([II)I`; `withScalar([II)I`; `hull([I)I`; `hull`; `half([I)I`; `half`; `halfLen([I)I`; `halfLen`; `inst([II)I`; `<init>([II)V`; `unbounded([I)I`; `longScalar(J)J`; `both bounded (hull), one unbounded (half), one with `len` only (halfLen); an instance method (inst: the receiver is input 0)` | test/cast: 50 |
| `tests/fixtures/review/M5-deeprow-f1/probes/Wide.java` | `crossZero([J)J`; `negZero([J)J`; `shifted([J)J`; `nearFullLo([J)J`; `nearFullHi([[J)J`; `threeQuarters([[[J)J`; `belowEdge([J)J`; `scalars(JJ)J`; `mixed(J[J)J` | test/cast: 22 |
| `tests/fixtures/review/M5-deeprow-f1/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 13,20 |
| `tests/fixtures/review/M5-deeprow-f1/tools/Rows5.java` | whole-file/probe (no `method:` selector) | test/cast: 38,39,41,42,157,164,165,168,169,198,218,231,245,249,268,297,301,303,305,313,321,324 |
| `tests/fixtures/review/M5-deeprow-f1/tools/checks.txt` | whole-file/probe (no `method:` selector) | test/cast: 2,3,4,7,8,15 |
| `tests/fixtures/review/M5-deeprow-f1/tools/ranges.txt` | whole-file/probe (no `method:` selector) | test/cast: 24,40 |
| `tests/fixtures/review/M5-diffmemo/README.md` | whole-file/probe (no `method:` selector) | test/cast: 8,25,34,55 |
| `tests/fixtures/review/M5-diffmemo/java/rd/V.java` | whole-file/probe (no `method:` selector) | test/cast: 5 |
| `tests/fixtures/review/M5-diffmemo/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 9,13,19,86,95 |
| `tests/fixtures/review/M5-diffmemo/tools/Memo.java` | whole-file/probe (no `method:` selector) | test/cast: 26,43,59,90 |
| `tests/fixtures/review/M5-t0warm/run.sh` | whole-file/probe (no `method:` selector) | test/cast: 46 |
| `tests/fixtures/review/M5-t0warm/tools/check.py` | whole-file/probe (no `method:` selector) | test/cast: 10,59 |
| `tests/fixtures/review/M5-t0warm/tools/declared.gradle` | whole-file/probe (no `method:` selector) | test/cast: 1,14 |
| `tests/fixtures/review/M5-t0warm/tools/demo.sh` | whole-file/probe (no `method:` selector) | test/cast: 12 |
| `tests/fixtures/review/M6-T4a/README.md` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 6,10,11,26,96,97,113,115,121,127,128; library/default arm: 15,120; test/cast: 13,16,50,51,52,54,55,74,94,111,117,118,136,138 |
| `tests/fixtures/review/M6-T4a/expected/probes.txt` | whole-file/probe (no `method:` selector) | dispatch: 303,436,781,782; hierarchy/nest: 1,740,741,743,744,751,753,762,764,768,774,776,787,809,812,836,848,860,876,877,884; library/default arm: 140,141,143,298,315,431,448,939,940,947,948,949,952,957,1019; test/cast: 4,8,24,31,41,49,51,52,54,63,64,68,70,77,79,83,84,109,114,115,116,117,124,128,129,133,134,135,136,137,138,139,140,142,143,144,145,146,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,173,174,175,176,177,198,199,203,204,214,215,217,224,238,252,256,260,276,280,282,288,289,296,297,298,299,300,301,302,304,305,306,307,308,309,310,311,312,313,314,315,316,317,318,319,320,335,339,347,348,350,357,371,385,389,396,409,413,415,421,422,429,430,431,432,433,434,435,437,438,439,440,441,442,443,444,445,446,447,448,449,450,451,452,453,461,462,463,464,465,466,467,468,469,470,471,472,473,474,479,480,481,482,483,484,485,486,487,488,489,490,491,492,497,498,499,500,501,502,503,504,505,506,507,508,509,510,515,516,517,518,519,520,521,522,523,524,525,526,527,528,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,556,578,581,582,614,615,616,617,618,619,620,621,622,623,624,625,626,627,628,629,630,631,632,633,634,635,636,637,638,639,640,641,644,676,677,678,679,680,681,682,683,684,685,686,687,688,689,690,691,692,693,694,695,696,697,698,699,700,701,702,703,706,738,773,774,775,783,784,785,794,795,796,797,798,799,800,801,907,913,914,915,916,917,918,919,920,921,922,923,924,925,926,927,928,929,930,931,932,933,934,939,969,983,984,985,986,987,990,991,992,993,994,995,996,997,998,999,1007,1017,1018,1020,1021,1022,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1046,1047,1048,1049,1050,1051,1052,1053,1058 |
| `tests/fixtures/review/M6-T4a/expected/reading.md` | whole-file/probe (no `method:` selector) | dispatch: 85; hierarchy/nest: 24,56,144,150,154,257; library/default arm: 72,105,112,153,187,188,189,299; test/cast: 4,9,11,15,16,18,20,30,33,36,40,45,46,47,48,49,50,55,72,73,74,75,85,87,88,90,93,96,97,98,111,112,114,115,124,125,126,127,150,151,153,156,159,174,175,177,187,189,193,197,220,222,258,262,264,284,286,287,288,295,297,298 |
| `tests/fixtures/review/M6-T4a/expected/trees.txt` | whole-file/probe (no `method:` selector) | hierarchy/nest: 67; test/cast: 75 |
| `tests/fixtures/review/M6-T4a/expected/trees5.txt` | whole-file/probe (no `method:` selector) | test/cast: 10,12,14,16,18,20,22,24 |
| `tests/fixtures/review/M6-T4a/ir/cycle.json` | whole-file/probe (no `method:` selector) | approved set: 1 |
| `tests/fixtures/review/M6-T4a/java/Seal4j.java` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 3,7,10,13,16,19,20,23,26,29,30,33,37,39,41,46,49,54,56,59,61,63,99,106,108; test/cast: 66,67,69,70,71,72,74,75,76,77,78,79,80,81,82,86,87,89,90,91,92,104,112 |
| `tests/fixtures/review/M6-T4a/kt/Seal4.kt` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 8,11,15,18,22,26,29,32,70,73,75,77,80,82,84,86,108,109,110,111; library/default arm: 37,44,45,47,59,102; test/cast: 37,38,39,40,41,42,43,44,45,46,47,48,49,50,59,60,61,62,63,64,65,66,90,91,92,93,94,95,96,97,98,101,102,103,114,115,116,117,118 |
| `tests/fixtures/review/M6-T4a/kt/Seal4r4.kt` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 5; library/default arm: 16,17,18; test/cast: 15,16,18,19,20 |
| `tests/fixtures/review/M6-T4a/kt/Seal4r5.kt` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 7; library/default arm: 17,18,20,21,24; test/cast: 1,16,19,20,21,23 |
| `tests/fixtures/review/M6-T4a/reads` | whole-file/probe (no `method:` selector) | approved set: 1; test/cast: 4 |
| `tests/fixtures/review/M6-T4a/run.sh` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 15,40; test/cast: 17,27,29,84 |
| `tests/fixtures/review/M6-T4a/tools/Seal4a.java` | whole-file/probe (no `method:` selector) | approved set: 1; dispatch: 225,612,631,644,645,775,780,784,790,1112; hierarchy/nest: 55,63,88,197,450,465,467,477,513,515,556,580,607,609,611,675,676,677,725,743,808,809,810,846,859,873,875,885,888,916,930,945,977,1016,1045,1084; library/default arm: 64,70,112,127,1292,1299; test/cast: 59,62,63,64,65,101,103,112,127,147,224,237,254,258,259,260,261,262,263,264,267,268,269,274,302,345,364,401,423,424,457,579,580,587,599,608,619,622,625,627,628,629,632,647,656,657,664,665,683,706,735,761,768,771,772,773,774,775,777,778,779,780,782,783,784,785,787,788,789,790,791,806,816,847,1007,1013,1019,1042,1043,1046,1047,1052,1054,1055,1061,1082,1086,1099,1111,1112,1117,1119,1120,1123,1124,1127,1128,1131,1132,1135,1136,1139,1140,1143,1144,1147,1148,1152,1153,1157,1158,1161,1162,1163,1166,1167,1169,1170,1171,1194,1201,1203,1208,1209,1262 |
| `tests/fixtures/review/M6-T4a/tools/Trees4.java` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 256; test/cast: 23,221,246,260 |
| `tests/fixtures/review/M6-T4a/tools/Trees5.java` | whole-file/probe (no `method:` selector) | approved set: 1; test/cast: 8,232 |
| `tests/fixtures/review/M6-T4a/tools/text4a.py` | whole-file/probe (no `method:` selector) | approved set: 1; hierarchy/nest: 75,131,132; test/cast: 14,15,17,19,75,223,231,257,259,276,282,362,366,404,421,422,430,436,439,482,483,487,491,495,496,500,501,503,520,521,524,537,547 |
## Expected-form paths without an exact source stem

None. Every selected emitted-form path mapped to a written source.

The reviewer set's `expected/` files are its reading/evidence inputs through `run.sh`, not additional source fixture parts. Its 31 round-4 plants and eight additional round-5 plants are read through the listed tools and those expected tables; the earlier round-4 report's “36 plants” was a wording error (N37), not an input count to increase.
