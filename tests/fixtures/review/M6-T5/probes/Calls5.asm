; Reviewer helper program for M6-T5 (no fixture marker: run.sh judges it through `achates extract`). One static method per method
; of the pinned kotlin/jvm/internal/Intrinsics class, by exact descriptor, each with one call of it. A String argument is a
; null entry (aconst_null, L22) so that the call's own reason is the first one; the three calls of L29 and the two-argument
; checkNotNull that M6-T1a's text adopts take an ldc text entry as kotlinc writes it (`*Ldc` methods), and the two-argument
; checkNotNull also once with a null entry (checkNotNull2Null). A double or float argument is dconst_0 / fconst_0 (a FLOAT
; refusal: the row says what the lifter sees first). An Object argument is the method's own int[] parameter.
.class review/Calls5 52
.method public static init_ ([I)V
  new kotlin/jvm/internal/Intrinsics
  dup
  invokespecial kotlin/jvm/internal/Intrinsics <init> ()V
  pop
  return
.end
.method public static stringPlus ([I)V
  aconst_null
  aload 0
  invokestatic kotlin/jvm/internal/Intrinsics stringPlus (Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
  pop
  return
.end
.method public static checkNotNull1 ([I)V
  aload 0
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V
  return
.end
.method public static checkNotNull2Ldc ([I)V
  aload 0
  ldc "m"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static checkNotNull2Null ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static throwNpe0 ()V
  invokestatic kotlin/jvm/internal/Intrinsics throwNpe ()V
  return
.end
.method public static throwNpe1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwNpe (Ljava/lang/String;)V
  return
.end
.method public static throwJavaNpe0 ()V
  invokestatic kotlin/jvm/internal/Intrinsics throwJavaNpe ()V
  return
.end
.method public static throwJavaNpe1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwJavaNpe (Ljava/lang/String;)V
  return
.end
.method public static throwUninitializedProperty ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwUninitializedProperty (Ljava/lang/String;)V
  return
.end
.method public static throwUninitializedPropertyAccessException ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwUninitializedPropertyAccessException (Ljava/lang/String;)V
  return
.end
.method public static throwAssert0 ()V
  invokestatic kotlin/jvm/internal/Intrinsics throwAssert ()V
  return
.end
.method public static throwAssert1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwAssert (Ljava/lang/String;)V
  return
.end
.method public static throwIllegalArgument0 ()V
  invokestatic kotlin/jvm/internal/Intrinsics throwIllegalArgument ()V
  return
.end
.method public static throwIllegalArgument1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwIllegalArgument (Ljava/lang/String;)V
  return
.end
.method public static throwIllegalState0 ()V
  invokestatic kotlin/jvm/internal/Intrinsics throwIllegalState ()V
  return
.end
.method public static throwIllegalState1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwIllegalState (Ljava/lang/String;)V
  return
.end
.method public static checkExpressionValueIsNotNull ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkExpressionValueIsNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static checkNotNullExpressionValueLdc ([I)V
  aload 0
  ldc "f()"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullExpressionValue (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static checkReturnedValueIsNotNull3 ([I)V
  aload 0
  aconst_null
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkReturnedValueIsNotNull (Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
  return
.end
.method public static checkReturnedValueIsNotNull2 ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkReturnedValueIsNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static checkFieldIsNotNull3 ([I)V
  aload 0
  aconst_null
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkFieldIsNotNull (Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
  return
.end
.method public static checkFieldIsNotNull2 ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkFieldIsNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static checkParameterIsNotNull ([I)V
  aload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkParameterIsNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static checkNotNullParameterLdc ([I)V
  aload 0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  return
.end
.method public static throwParameterIsNullIAE ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwParameterIsNullIAE (Ljava/lang/String;)V
  return
.end
.method public static throwParameterIsNullNPE ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwParameterIsNullNPE (Ljava/lang/String;)V
  return
.end
.method public static createParameterIsNullExceptionMessage ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics createParameterIsNullExceptionMessage (Ljava/lang/String;)Ljava/lang/String;
  pop
  return
.end
.method public static compareJJ (JJ)I
  lload 0
  lload 2
  invokestatic kotlin/jvm/internal/Intrinsics compare (JJ)I
  ireturn
.end
.method public static compareII (II)I
  iload 0
  iload 1
  invokestatic kotlin/jvm/internal/Intrinsics compare (II)I
  ireturn
.end
.method public static areEqualOO ([I[I)I
  aload 0
  aload 1
  invokestatic kotlin/jvm/internal/Intrinsics areEqual (Ljava/lang/Object;Ljava/lang/Object;)Z
  ireturn
.end
.method public static areEqualDD ()I
  aconst_null
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics areEqual (Ljava/lang/Double;Ljava/lang/Double;)Z
  ireturn
.end
.method public static areEqualDd ()I
  aconst_null
  dconst_0
  invokestatic kotlin/jvm/internal/Intrinsics areEqual (Ljava/lang/Double;D)Z
  ireturn
.end
.method public static areEqualdD ()I
  dconst_0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics areEqual (DLjava/lang/Double;)Z
  ireturn
.end
.method public static areEqualFF ()I
  aconst_null
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics areEqual (Ljava/lang/Float;Ljava/lang/Float;)Z
  ireturn
.end
.method public static areEqualFf ()I
  aconst_null
  fconst_0
  invokestatic kotlin/jvm/internal/Intrinsics areEqual (Ljava/lang/Float;F)Z
  ireturn
.end
.method public static areEqualfF ()I
  fconst_0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics areEqual (FLjava/lang/Float;)Z
  ireturn
.end
.method public static throwUndefinedForReified0 ()V
  invokestatic kotlin/jvm/internal/Intrinsics throwUndefinedForReified ()V
  return
.end
.method public static throwUndefinedForReified1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics throwUndefinedForReified (Ljava/lang/String;)V
  return
.end
.method public static reifiedOperationMarker2 (I)V
  iload 0
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics reifiedOperationMarker (ILjava/lang/String;)V
  return
.end
.method public static reifiedOperationMarker3 (I)V
  iload 0
  aconst_null
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics reifiedOperationMarker (ILjava/lang/String;Ljava/lang/String;)V
  return
.end
.method public static needClassReification0 ()V
  invokestatic kotlin/jvm/internal/Intrinsics needClassReification ()V
  return
.end
.method public static needClassReification1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics needClassReification (Ljava/lang/String;)V
  return
.end
.method public static checkHasClass1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkHasClass (Ljava/lang/String;)V
  return
.end
.method public static checkHasClass2 ()V
  aconst_null
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics checkHasClass (Ljava/lang/String;Ljava/lang/String;)V
  return
.end
.method public static sanitizeStackTrace1 ()V
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics sanitizeStackTrace (Ljava/lang/Throwable;)Ljava/lang/Throwable;
  pop
  return
.end
.method public static sanitizeStackTrace2 ()V
  aconst_null
  aconst_null
  invokestatic kotlin/jvm/internal/Intrinsics sanitizeStackTrace (Ljava/lang/Throwable;Ljava/lang/String;)Ljava/lang/Throwable;
  pop
  return
.end
