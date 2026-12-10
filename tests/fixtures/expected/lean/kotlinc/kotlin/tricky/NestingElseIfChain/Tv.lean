import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_active_leaf "active:tricky.NestingElseIfChainKt#equalities(II)I:0" ["tricky.NestingElseIfChainKt#equalities(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0") "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I" (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I" (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0") "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#equalities(II)I:0") "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_words _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_active_leaf "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0" ["tricky.NestingElseIfChainKt#mixedTests(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0") "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J" (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J" (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0") "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#mixedTests(IJ)J:0") "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_words _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_active_leaf "active:tricky.NestingElseIfChainKt#thresholds(I)I:0" ["tricky.NestingElseIfChainKt#thresholds(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0") "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I" (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I" (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0") "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingElseIfChainKt#thresholds(I)I:0") "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I" _root_.tricky.NestingElseIfChainKt.equalities

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J" _root_.tricky.NestingElseIfChainKt.mixedTests

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I" _root_.tricky.NestingElseIfChainKt.thresholds

-- tv-method: "tricky.NestingElseIfChainKt#equalities(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.ixor,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.NestingElseIfChainKt.equalities.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestingElseIfChainKt#equalities(II)I" _root_.tricky.NestingElseIfChainKt.equalities [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestingElseIfChainKt#mixedTests(IJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.icmple,op.icmpne,op.ladd,op.lcmp,op.lmul,op.lsub,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.NestingElseIfChainKt.mixedTests.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestingElseIfChainKt#mixedTests(IJ)J" _root_.tricky.NestingElseIfChainKt.mixedTests [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestingElseIfChainKt#thresholds(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestingElseIfChainKt.thresholds.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestingElseIfChainKt#thresholds(I)I" _root_.tricky.NestingElseIfChainKt.thresholds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
