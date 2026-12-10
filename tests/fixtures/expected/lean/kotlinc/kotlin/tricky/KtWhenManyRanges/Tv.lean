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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_active_leaf "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0" ["tricky.KtWhenManyRangesKt#bucket26(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0") "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0") "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket26(I)I:0") "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_active_leaf "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0" ["tricky.KtWhenManyRangesKt#bucket40(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0") "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0") "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucket40(I)I:0") "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_active_leaf "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0" ["tricky.KtWhenManyRangesKt#bucketLong30(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0") "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0") "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#bucketLong30(J)I:0") "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_active_leaf "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0" ["tricky.KtWhenManyRangesKt#mixedMany(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0") "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I" (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0") "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenManyRangesKt#mixedMany(I)I:0") "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I" _root_.tricky.KtWhenManyRangesKt.bucket26

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I" _root_.tricky.KtWhenManyRangesKt.bucket40

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I" _root_.tricky.KtWhenManyRangesKt.bucketLong30

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I" _root_.tricky.KtWhenManyRangesKt.mixedMany

-- tv-method: "tricky.KtWhenManyRangesKt#bucket26(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenManyRangesKt.bucket26.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket26(I)I" _root_.tricky.KtWhenManyRangesKt.bucket26 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenManyRangesKt#bucket40(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenManyRangesKt.bucket40.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucket40(I)I" _root_.tricky.KtWhenManyRangesKt.bucket40 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenManyRangesKt#bucketLong30(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtWhenManyRangesKt.bucketLong30.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenManyRangesKt#bucketLong30(J)I" _root_.tricky.KtWhenManyRangesKt.bucketLong30 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenManyRangesKt#mixedMany(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenManyRangesKt.mixedMany.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenManyRangesKt#mixedMany(I)I" _root_.tricky.KtWhenManyRangesKt.mixedMany [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
