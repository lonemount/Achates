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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.WriteBackIndex#fill9([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.WriteBackIndex#resetRow([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#fill9([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#resetRow([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.WriteBackIndex#fill9([I)I"

achates_tv_active_leaf "active:review.WriteBackIndex#fill9([I)I:0" ["review.WriteBackIndex#fill9([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#fill9([I)I") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.WriteBackIndex#fill9([I)I" (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.WriteBackIndex#fill9([I)I" (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_reads _root_.Ir.doc "review.WriteBackIndex#fill9([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.WriteBackIndex#fill9([I)I"

achates_tv_route_record _root_.Ir.doc "review.WriteBackIndex#fill9([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#fill9([I)I:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_words _root_.Ir.doc "review.WriteBackIndex#fill9([I)I"

achates_tv_activation_root _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V" "review.WriteBackIndex#fill9([I)I"

achates_tv_activation_reach _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V" "review.WriteBackIndex#moveThenCall([[II)V" "review.WriteBackIndex#fill9([I)I"

achates_tv_active_leaf "active:review.WriteBackIndex#moveThenCall([[II)V:0" ["review.WriteBackIndex#fill9([I)I", "review.WriteBackIndex#moveThenCall([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#fill9([I)I") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V" (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V" (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_route_record _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#moveThenCall([[II)V:0") "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_words _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V"

achates_tv_active_leaf "active:review.WriteBackIndex#resetRow([[I)V:0" ["review.WriteBackIndex#resetRow([[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0") "review.WriteBackIndex#resetRow([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V" (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V" (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_reads _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V"

achates_tv_route_record _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0") "review.WriteBackIndex#resetRow([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#resetRow([[I)V:0") "review.WriteBackIndex#resetRow([[I)V"

achates_tv_words _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V"

achates_tv_activation_root _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_activation_edge _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V" "review.WriteBackIndex#fill9([I)I"

achates_tv_activation_reach _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V" "review.WriteBackIndex#twoLevels([[[III)V" "review.WriteBackIndex#fill9([I)I"

achates_tv_active_leaf "active:review.WriteBackIndex#twoLevels([[[III)V:0" ["review.WriteBackIndex#fill9([I)I", "review.WriteBackIndex#twoLevels([[[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#fill9([I)I") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V" (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V" (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_reads _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_route_record _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#twoLevels([[[III)V:0") "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_words _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V"

achates_tv_activation_root _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V" "review.WriteBackIndex#fill9([I)I"

achates_tv_activation_reach _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V" "review.WriteBackIndex#viaIndexLocal([[II)V" "review.WriteBackIndex#fill9([I)I"

achates_tv_active_leaf "active:review.WriteBackIndex#viaIndexLocal([[II)V:0" ["review.WriteBackIndex#fill9([I)I", "review.WriteBackIndex#viaIndexLocal([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_reached_member (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#fill9([I)I") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V" (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V" (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_route_record _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") "review.WriteBackIndex#fill9([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.WriteBackIndex#viaIndexLocal([[II)V:0") "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_words _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.WriteBackIndex#fill9([I)I" _root_.review.WriteBackIndex.fill9

achates_tv_scalar_entry _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V" _root_.review.WriteBackIndex.moveThenCall

achates_tv_scalar_entry _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V" _root_.review.WriteBackIndex.resetRow

achates_tv_scalar_entry _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V" _root_.review.WriteBackIndex.twoLevels

achates_tv_scalar_entry _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V" _root_.review.WriteBackIndex.viaIndexLocal

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#fill9([I)I" _root_.review.WriteBackIndex.fill9 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#fill9([I)I" _root_.review.WriteBackIndex.fill9 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.WriteBackIndex#fill9([I)I"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.WriteBackIndex.fill9.tv : _root_.Sem.tv _root_.Ir.doc "review.WriteBackIndex#fill9([I)I" _root_.review.WriteBackIndex.fill9 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#moveThenCall([[II)V" _root_.review.WriteBackIndex.moveThenCall _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#moveThenCall([[II)V" _root_.review.WriteBackIndex.moveThenCall _root_.Sem.Tv.Direction.backward

-- tv-method: "review.WriteBackIndex#moveThenCall([[II)V"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,expr.newarray,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.WriteBackIndex.moveThenCall.tv : _root_.Sem.tv _root_.Ir.doc "review.WriteBackIndex#moveThenCall([[II)V" _root_.review.WriteBackIndex.moveThenCall [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#resetRow([[I)V" _root_.review.WriteBackIndex.resetRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#resetRow([[I)V" _root_.review.WriteBackIndex.resetRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.WriteBackIndex#resetRow([[I)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.WriteBackIndex.resetRow.tv : _root_.Sem.tv _root_.Ir.doc "review.WriteBackIndex#resetRow([[I)V" _root_.review.WriteBackIndex.resetRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#twoLevels([[[III)V" _root_.review.WriteBackIndex.twoLevels _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#twoLevels([[[III)V" _root_.review.WriteBackIndex.twoLevels _root_.Sem.Tv.Direction.backward

-- tv-method: "review.WriteBackIndex#twoLevels([[[III)V"
-- tv-kinds: call.static,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.WriteBackIndex.twoLevels.tv : _root_.Sem.tv _root_.Ir.doc "review.WriteBackIndex#twoLevels([[[III)V" _root_.review.WriteBackIndex.twoLevels [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#viaIndexLocal([[II)V" _root_.review.WriteBackIndex.viaIndexLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.WriteBackIndex#viaIndexLocal([[II)V" _root_.review.WriteBackIndex.viaIndexLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "review.WriteBackIndex#viaIndexLocal([[II)V"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.WriteBackIndex.viaIndexLocal.tv : _root_.Sem.tv _root_.Ir.doc "review.WriteBackIndex#viaIndexLocal([[II)V" _root_.review.WriteBackIndex.viaIndexLocal [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
