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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 4

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OverloadScalar#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OverloadScalar#f(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OverloadScalar#f(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OverloadScalar#g(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OverloadScalar#g(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OverloadScalar#h(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#f(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#f(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#g(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#g(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#h(I)I"

achates_tv_activation_root _root_.Ir.doc "review.OverloadScalar#f(I)I"

achates_tv_active_leaf "active:review.OverloadScalar#f(I)I:0" ["review.OverloadScalar#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.OverloadScalar#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.OverloadScalar#f(I)I:0") "review.OverloadScalar#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OverloadScalar#f(I)I") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.OverloadScalar#f(I)I" (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.OverloadScalar#f(I)I" (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_reads _root_.Ir.doc "review.OverloadScalar#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.OverloadScalar#f(I)I"

achates_tv_route_record _root_.Ir.doc "review.OverloadScalar#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0") "review.OverloadScalar#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(I)I:0") "review.OverloadScalar#f(I)I"

achates_tv_words _root_.Ir.doc "review.OverloadScalar#f(I)I"

achates_tv_activation_root _root_.Ir.doc "review.OverloadScalar#f(IJ)I"

achates_tv_active_leaf "active:review.OverloadScalar#f(IJ)I:0" ["review.OverloadScalar#f(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0") "review.OverloadScalar#f(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OverloadScalar#f(IJ)I") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.OverloadScalar#f(IJ)I" (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.OverloadScalar#f(IJ)I" (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.OverloadScalar#f(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.OverloadScalar#f(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.OverloadScalar#f(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0") "review.OverloadScalar#f(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(IJ)I:0") "review.OverloadScalar#f(IJ)I"

achates_tv_words _root_.Ir.doc "review.OverloadScalar#f(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.OverloadScalar#f(Z)I"

achates_tv_active_leaf "active:review.OverloadScalar#f(Z)I:0" ["review.OverloadScalar#f(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0") "review.OverloadScalar#f(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OverloadScalar#f(Z)I") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.OverloadScalar#f(Z)I" (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.OverloadScalar#f(Z)I" (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_reads _root_.Ir.doc "review.OverloadScalar#f(Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.OverloadScalar#f(Z)I"

achates_tv_route_record _root_.Ir.doc "review.OverloadScalar#f(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0") "review.OverloadScalar#f(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#f(Z)I:0") "review.OverloadScalar#f(Z)I"

achates_tv_words _root_.Ir.doc "review.OverloadScalar#f(Z)I"

achates_tv_activation_root _root_.Ir.doc "review.OverloadScalar#g(I)I"

achates_tv_active_leaf "active:review.OverloadScalar#g(I)I:0" ["review.OverloadScalar#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.OverloadScalar#g(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.OverloadScalar#g(I)I:0") "review.OverloadScalar#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OverloadScalar#g(I)I") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.OverloadScalar#g(I)I" (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.OverloadScalar#g(I)I" (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_reads _root_.Ir.doc "review.OverloadScalar#g(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.OverloadScalar#g(I)I"

achates_tv_route_record _root_.Ir.doc "review.OverloadScalar#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0") "review.OverloadScalar#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(I)I:0") "review.OverloadScalar#g(I)I"

achates_tv_words _root_.Ir.doc "review.OverloadScalar#g(I)I"

achates_tv_activation_root _root_.Ir.doc "review.OverloadScalar#g(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.OverloadScalar#g(II)I" "review.OverloadScalar#h(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.OverloadScalar#g(II)I" "review.OverloadScalar#g(II)I" "review.OverloadScalar#h(I)I"

achates_tv_active_leaf "active:review.OverloadScalar#g(II)I:0" ["review.OverloadScalar#g(II)I", "review.OverloadScalar#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") "review.OverloadScalar#g(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") "review.OverloadScalar#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OverloadScalar#g(II)I") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OverloadScalar#h(I)I") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.OverloadScalar#g(II)I" (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.OverloadScalar#g(II)I" (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_reads _root_.Ir.doc "review.OverloadScalar#g(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.OverloadScalar#g(II)I"

achates_tv_route_record _root_.Ir.doc "review.OverloadScalar#g(II)I"

achates_tv_route_record _root_.Ir.doc "review.OverloadScalar#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") "review.OverloadScalar#g(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") "review.OverloadScalar#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#g(II)I:0") "review.OverloadScalar#g(II)I"

achates_tv_words _root_.Ir.doc "review.OverloadScalar#g(II)I"

achates_tv_activation_root _root_.Ir.doc "review.OverloadScalar#h(I)I"

achates_tv_active_leaf "active:review.OverloadScalar#h(I)I:0" ["review.OverloadScalar#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.OverloadScalar#h(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.OverloadScalar#h(I)I:0") "review.OverloadScalar#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OverloadScalar#h(I)I") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.OverloadScalar#h(I)I" (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.OverloadScalar#h(I)I" (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_reads _root_.Ir.doc "review.OverloadScalar#h(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.OverloadScalar#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0") "review.OverloadScalar#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OverloadScalar#h(I)I:0") "review.OverloadScalar#h(I)I"

achates_tv_words _root_.Ir.doc "review.OverloadScalar#h(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.OverloadScalar#f(I)I" _root_.review.OverloadScalar.f_I_I

achates_tv_scalar_entry _root_.Ir.doc "review.OverloadScalar#f(IJ)I" _root_.review.OverloadScalar.f_IJ_I

achates_tv_scalar_entry _root_.Ir.doc "review.OverloadScalar#f(Z)I" _root_.review.OverloadScalar.f_Z_I

achates_tv_scalar_entry _root_.Ir.doc "review.OverloadScalar#g(I)I" _root_.review.OverloadScalar.g_I_I

achates_tv_scalar_entry _root_.Ir.doc "review.OverloadScalar#g(II)I" _root_.review.OverloadScalar.g_II_I

achates_tv_scalar_entry _root_.Ir.doc "review.OverloadScalar#h(I)I" _root_.review.OverloadScalar.h

-- tv-method: "review.OverloadScalar#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.OverloadScalar.f_I_I.tv : _root_.Sem.tv _root_.Ir.doc "review.OverloadScalar#f(I)I" _root_.review.OverloadScalar.f_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.OverloadScalar#f(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.OverloadScalar.f_IJ_I.tv : _root_.Sem.tv _root_.Ir.doc "review.OverloadScalar#f(IJ)I" _root_.review.OverloadScalar.f_IJ_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.OverloadScalar#f(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.OverloadScalar.f_Z_I.tv : _root_.Sem.tv _root_.Ir.doc "review.OverloadScalar#f(Z)I" _root_.review.OverloadScalar.f_Z_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.OverloadScalar#g(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.OverloadScalar.g_I_I.tv : _root_.Sem.tv _root_.Ir.doc "review.OverloadScalar#g(I)I" _root_.review.OverloadScalar.g_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#h(I)I" _root_.review.OverloadScalar.h _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#h(I)I" _root_.review.OverloadScalar.h _root_.Sem.Tv.Direction.backward

-- tv-method: "review.OverloadScalar#h(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,expr.newarray,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.OverloadScalar.h.tv : _root_.Sem.tv _root_.Ir.doc "review.OverloadScalar#h(I)I" _root_.review.OverloadScalar.h [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#g(II)I" _root_.review.OverloadScalar.g_II_I _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OverloadScalar#g(II)I" _root_.review.OverloadScalar.g_II_I _root_.Sem.Tv.Direction.backward

-- tv-method: "review.OverloadScalar#g(II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.OverloadScalar.g_II_I.tv : _root_.Sem.tv _root_.Ir.doc "review.OverloadScalar#g(II)I" _root_.review.OverloadScalar.g_II_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
