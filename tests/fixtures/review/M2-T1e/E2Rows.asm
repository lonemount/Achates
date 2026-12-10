; Reviewer listing (M5-T2c step 4d, the activation's gate; no fixture marker: run.sh judges it with Linked doc and Blocks, the fixture
; harness does not). The thirteen array rows that E3 admits (docs/ir-spec.md 7.2: arraycopy, the six whole-array fills, the six copyOf),
; each called in a caller that the scan (step 1) refuses by a row that this M2 reading gives as the text does today: a float parameter
; (FLOAT:F) or `synchronized` (MONITOR). E2 items 1 and 2 decide the link there, and L19 judges a refused caller's calls "by (a) to (c)
; alone": every fill and copyOf links (no UNKNOWN_EXTERNAL; the narrow fills with a raw int too), and an arraycopy does not (item 3: "a
; caller that step 1 or step 2 refuses is not given the analysis"). The second reading (Linked.second, Blocks.e2) must say the same.
; fillThenUnknown is refused by 7.1 alone (Math.floorMod is no row): its fill still links. The last three are links that an M2 reading
; does not decide (Blocks.undecided): a narrow fill and an arraycopy in a caller that the scan lets through.
.class review/E2Rows 52
.method public static fillIFloat ([IIF)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([II)V
  return
.end
.method public static fillJFloat ([JJF)V
  aload_0
  lload_1
  invokestatic java/util/Arrays fill ([JJ)V
  return
.end
.method public static fillZIntFloat ([ZIF)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([ZZ)V
  return
.end
.method public static fillBIntFloat ([BIF)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static fillSIntFloat ([SIF)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([SS)V
  return
.end
.method public static fillCIntFloat ([CIF)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([CC)V
  return
.end
.method public static synchronized fillBIntSync ([BI)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static copyOfZFloat ([ZIF)[Z
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([ZI)[Z
  areturn
.end
.method public static copyOfBFloat ([BIF)[B
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([BI)[B
  areturn
.end
.method public static copyOfSFloat ([SIF)[S
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([SI)[S
  areturn
.end
.method public static copyOfCFloat ([CIF)[C
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([CI)[C
  areturn
.end
.method public static copyOfIFloat ([IIF)[I
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([II)[I
  areturn
.end
.method public static synchronized copyOfJSync ([JI)[J
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([JI)[J
  areturn
.end
.method public static copyFloat ([I[IF)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  return
.end
.method public static synchronized copySync ([I[I)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  return
.end
.method public static fillThenUnknown ([II)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([II)V
  iload_1
  iload_1
  invokestatic java/lang/Math floorMod (II)I
  pop
  return
.end
.method public static fillBInt ([BI)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([BB)V
  return
.end
.method public static copyMixed ([I[J)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  return
.end
.method public static copyInts ([I[I)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  return
.end
