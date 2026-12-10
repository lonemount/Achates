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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IntrinsicsKt#bang([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IntrinsicsKt#fill([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IntrinsicsKt#pick([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IntrinsicsKt#pickTested([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IntrinsicsKt#rows([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IntrinsicsKt#total([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#bang([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#fill([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#pick([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#pickTested([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#rows([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#total([I)I"

achates_tv_activation_root _root_.Ir.doc "review.IntrinsicsKt#bang([I)I"

achates_tv_active_leaf "active:review.IntrinsicsKt#bang([I)I:0" ["review.IntrinsicsKt#bang([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0") "review.IntrinsicsKt#bang([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IntrinsicsKt#bang([I)I") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IntrinsicsKt#bang([I)I" (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IntrinsicsKt#bang([I)I" (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_reads _root_.Ir.doc "review.IntrinsicsKt#bang([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.IntrinsicsKt#bang([I)I"

achates_tv_route_record _root_.Ir.doc "review.IntrinsicsKt#bang([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0") "review.IntrinsicsKt#bang([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#bang([I)I:0") "review.IntrinsicsKt#bang([I)I"

achates_tv_words _root_.Ir.doc "review.IntrinsicsKt#bang([I)I"

achates_tv_activation_root _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V"

achates_tv_active_leaf "active:review.IntrinsicsKt#fill([[II)V:0" ["review.IntrinsicsKt#fill([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0") "review.IntrinsicsKt#fill([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V" (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V" (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V"

achates_tv_route_record _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0") "review.IntrinsicsKt#fill([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#fill([[II)V:0") "review.IntrinsicsKt#fill([[II)V"

achates_tv_words _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.IntrinsicsKt#pick([II)I"

achates_tv_active_leaf "active:review.IntrinsicsKt#pick([II)I:0" ["review.IntrinsicsKt#pick([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0") "review.IntrinsicsKt#pick([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IntrinsicsKt#pick([II)I") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IntrinsicsKt#pick([II)I" (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IntrinsicsKt#pick([II)I" (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_reads _root_.Ir.doc "review.IntrinsicsKt#pick([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IntrinsicsKt#pick([II)I"

achates_tv_route_record _root_.Ir.doc "review.IntrinsicsKt#pick([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0") "review.IntrinsicsKt#pick([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pick([II)I:0") "review.IntrinsicsKt#pick([II)I"

achates_tv_words _root_.Ir.doc "review.IntrinsicsKt#pick([II)I"

achates_tv_activation_root _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I"

achates_tv_active_leaf "active:review.IntrinsicsKt#pickTested([II)I:0" ["review.IntrinsicsKt#pickTested([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0") "review.IntrinsicsKt#pickTested([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I" (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I" (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_reads _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I"

achates_tv_route_record _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0") "review.IntrinsicsKt#pickTested([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#pickTested([II)I:0") "review.IntrinsicsKt#pickTested([II)I"

achates_tv_words _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I"

achates_tv_activation_root _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I"

achates_tv_active_leaf "active:review.IntrinsicsKt#rows([[II)I:0" ["review.IntrinsicsKt#rows([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0") "review.IntrinsicsKt#rows([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I" (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I" (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I"

achates_tv_route_record _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0") "review.IntrinsicsKt#rows([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#rows([[II)I:0") "review.IntrinsicsKt#rows([[II)I"

achates_tv_words _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.IntrinsicsKt#total([I)I"

achates_tv_active_leaf "active:review.IntrinsicsKt#total([I)I:0" ["review.IntrinsicsKt#total([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0") "review.IntrinsicsKt#total([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IntrinsicsKt#total([I)I") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IntrinsicsKt#total([I)I" (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IntrinsicsKt#total([I)I" (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_reads _root_.Ir.doc "review.IntrinsicsKt#total([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.IntrinsicsKt#total([I)I"

achates_tv_route_record _root_.Ir.doc "review.IntrinsicsKt#total([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0") "review.IntrinsicsKt#total([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IntrinsicsKt#total([I)I:0") "review.IntrinsicsKt#total([I)I"

achates_tv_words _root_.Ir.doc "review.IntrinsicsKt#total([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IntrinsicsKt.total.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.IntrinsicsKt.total.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IntrinsicsKt.total.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.IntrinsicsKt#bang([I)I" _root_.review.IntrinsicsKt.bang

achates_tv_scalar_entry _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V" _root_.review.IntrinsicsKt.fill

achates_tv_scalar_entry _root_.Ir.doc "review.IntrinsicsKt#pick([II)I" _root_.review.IntrinsicsKt.pick

achates_tv_scalar_entry _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I" _root_.review.IntrinsicsKt.pickTested

achates_tv_scalar_entry _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I" _root_.review.IntrinsicsKt.rows

achates_tv_scalar_entry _root_.Ir.doc "review.IntrinsicsKt#total([I)I" _root_.review.IntrinsicsKt.total

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#bang([I)I" _root_.review.IntrinsicsKt.bang _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#bang([I)I" _root_.review.IntrinsicsKt.bang _root_.Sem.Tv.Direction.backward

-- tv-method: "review.IntrinsicsKt#bang([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.IntrinsicsKt.bang.tv : _root_.Sem.tv _root_.Ir.doc "review.IntrinsicsKt#bang([I)I" _root_.review.IntrinsicsKt.bang [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#fill([[II)V" _root_.review.IntrinsicsKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#fill([[II)V" _root_.review.IntrinsicsKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "review.IntrinsicsKt#fill([[II)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.IntrinsicsKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "review.IntrinsicsKt#fill([[II)V" _root_.review.IntrinsicsKt.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#pick([II)I" _root_.review.IntrinsicsKt.pick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#pick([II)I" _root_.review.IntrinsicsKt.pick _root_.Sem.Tv.Direction.backward

-- tv-method: "review.IntrinsicsKt#pick([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iand,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.IntrinsicsKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "review.IntrinsicsKt#pick([II)I" _root_.review.IntrinsicsKt.pick [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#pickTested([II)I" _root_.review.IntrinsicsKt.pickTested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#pickTested([II)I" _root_.review.IntrinsicsKt.pickTested _root_.Sem.Tv.Direction.backward

-- tv-method: "review.IntrinsicsKt#pickTested([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.binop,expr.const,expr.load,op.iand,op.icmpne,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.IntrinsicsKt.pickTested.tv : _root_.Sem.tv _root_.Ir.doc "review.IntrinsicsKt#pickTested([II)I" _root_.review.IntrinsicsKt.pickTested [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#rows([[II)I" _root_.review.IntrinsicsKt.rows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#rows([[II)I" _root_.review.IntrinsicsKt.rows _root_.Sem.Tv.Direction.backward

-- tv-method: "review.IntrinsicsKt#rows([[II)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.IntrinsicsKt.rows.tv : _root_.Sem.tv _root_.Ir.doc "review.IntrinsicsKt#rows([[II)I" _root_.review.IntrinsicsKt.rows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#total([I)I" _root_.review.IntrinsicsKt.total _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.IntrinsicsKt#total([I)I" _root_.review.IntrinsicsKt.total _root_.Sem.Tv.Direction.backward

-- tv-method: "review.IntrinsicsKt#total([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.IntrinsicsKt.total.tv : _root_.Sem.tv _root_.Ir.doc "review.IntrinsicsKt#total([I)I" _root_.review.IntrinsicsKt.total [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
