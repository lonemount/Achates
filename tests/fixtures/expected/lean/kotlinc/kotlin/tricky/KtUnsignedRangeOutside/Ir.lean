import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#containsBy-zly0blg(III)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#contains-WZ4Q5Ns(I)Z") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#countOf-feOb9K0(II)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.CollectionsKt#count(Ljava/lang/Iterable;)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#emptyOf-feOb9K0(II)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#isEmpty()Z") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#firstOf-feOb9K0(II)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getFirst-pVg5ArA()I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#forDownStep-feOb9K0(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.UProgressionUtilKt#getProgressionLastElement-Nkh28Cs(III)I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#forRevLt-feOb9K0(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#until-J1ME1BU(II)Lkotlin/ranges/UIntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#reversed(Lkotlin/ranges/UIntProgression;)Lkotlin/ranges/UIntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getFirst-pVg5ArA()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getLast-pVg5ArA()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getStep()I") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#forRevUntil-feOb9K0(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#until-J1ME1BU(II)Lkotlin/ranges/UIntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#reversed(Lkotlin/ranges/UIntProgression;)Lkotlin/ranges/UIntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getFirst-pVg5ArA()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getLast-pVg5ArA()I") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getStep()I") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#forStep-feOb9K0(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.UProgressionUtilKt#getProgressionLastElement-Nkh28Cs(III)I") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#forStored-feOb9K0(II)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getFirst-pVg5ArA()I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getLast-pVg5ArA()I") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#inDown-zly0blg(III)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#downTo-J1ME1BU(II)Lkotlin/ranges/UIntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UInt#box-impl(I)Lkotlin/UInt;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.CollectionsKt#contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#inDownL-nJd8lh8(JJJ)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#downTo-eb3DHEI(JJ)Lkotlin/ranges/ULongProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ULong#box-impl(J)Lkotlin/ULong;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.CollectionsKt#contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#inRev-zly0blg(III)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#reversed(Lkotlin/ranges/UIntProgression;)Lkotlin/ranges/UIntProgression;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UInt#box-impl(I)Lkotlin/UInt;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.CollectionsKt#contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z") }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#inRevUntil-zly0blg(III)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#until-J1ME1BU(II)Lkotlin/ranges/UIntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#reversed(Lkotlin/ranges/UIntProgression;)Lkotlin/ranges/UIntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UInt#box-impl(I)Lkotlin/UInt;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.CollectionsKt#contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#lastOf-feOb9K0(II)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getLast-pVg5ArA()I") }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#notInDown-zly0blg(III)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#downTo-J1ME1BU(II)Lkotlin/ranges/UIntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UInt#box-impl(I)Lkotlin/UInt;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.CollectionsKt#contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z") }])

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#passed-qim9Vi0(ILkotlin/ranges/UIntRange;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/ranges/UIntRange;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getFirst-pVg5ArA()I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getLast-pVg5ArA()I") }])

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#returned-feOb9K0(II)Lkotlin/ranges/UIntRange;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/ranges/UIntRange;") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }])

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#stored-zly0blg(III)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntRange#<init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getFirst-pVg5ArA()I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.UIntProgression#getLast-pVg5ArA()I") }])

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedRangeOutsideKt#whenDown-WZ4Q5Ns(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.ranges.URangesKt#downTo-J1ME1BU(II)Lkotlin/ranges/UIntProgression;") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UInt#box-impl(I)Lkotlin/UInt;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.CollectionsKt#contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8ff4b27caa17687fd87b7e46dfc1c2b011599dba3368736cfcbe073d024b29e0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
