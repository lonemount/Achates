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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.MoveChain#rowFollows([[[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.MoveChain#twoLevels([[[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#rowFollows([[[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#twoLevels([[[II)V"

achates_tv_activation_root _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_active_leaf "active:review.MoveChain#freshIntoFresh([[[II)V:0" ["review.MoveChain#freshIntoFresh([[[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0") "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V" (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V" (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_reads _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_route_record _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0") "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#freshIntoFresh([[[II)V:0") "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_words _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V"

achates_tv_activation_root _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_active_leaf "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0" ["review.MoveChain#moveIntoFreshThenReturn(I)[[I"]

achates_tv_order_key (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0") 0

achates_tv_order (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0") "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_activation_included _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I" (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I" (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_reads _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_empty_reads _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_route_record _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0") "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#moveIntoFreshThenReturn(I)[[I:0") "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_words _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I"

achates_tv_activation_root _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_active_leaf "active:review.MoveChain#retRowOfFresh(I)[I:0" ["review.MoveChain#retRowOfFresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0") "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I" (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I" (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_route_record _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0") "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#retRowOfFresh(I)[I:0") "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_words _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V"

achates_tv_active_leaf "active:review.MoveChain#rowFollows([[[I)V:0" ["review.MoveChain#rowFollows([[[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0") "review.MoveChain#rowFollows([[[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V" (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V" (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_reads _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V"

achates_tv_route_record _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0") "review.MoveChain#rowFollows([[[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#rowFollows([[[I)V:0") "review.MoveChain#rowFollows([[[I)V"

achates_tv_words _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V"

achates_tv_activation_root _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V"

achates_tv_active_leaf "active:review.MoveChain#twoLevels([[[II)V:0" ["review.MoveChain#twoLevels([[[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0") "review.MoveChain#twoLevels([[[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V" (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V" (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_reads _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V"

achates_tv_route_record _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0") "review.MoveChain#twoLevels([[[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MoveChain#twoLevels([[[II)V:0") "review.MoveChain#twoLevels([[[II)V"

achates_tv_words _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V" _root_.review.MoveChain.freshIntoFresh

achates_tv_scalar_entry _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I" _root_.review.MoveChain.moveIntoFreshThenReturn

achates_tv_scalar_entry _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I" _root_.review.MoveChain.retRowOfFresh

achates_tv_scalar_entry _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V" _root_.review.MoveChain.rowFollows

achates_tv_scalar_entry _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V" _root_.review.MoveChain.twoLevels

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#freshIntoFresh([[[II)V" _root_.review.MoveChain.freshIntoFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#freshIntoFresh([[[II)V" _root_.review.MoveChain.freshIntoFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.MoveChain#freshIntoFresh([[[II)V"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.MoveChain.freshIntoFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.MoveChain#freshIntoFresh([[[II)V" _root_.review.MoveChain.freshIntoFresh [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#moveIntoFreshThenReturn(I)[[I" _root_.review.MoveChain.moveIntoFreshThenReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#moveIntoFreshThenReturn(I)[[I" _root_.review.MoveChain.moveIntoFreshThenReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "review.MoveChain#moveIntoFreshThenReturn(I)[[I"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.MoveChain.moveIntoFreshThenReturn.tv : _root_.Sem.tv _root_.Ir.doc "review.MoveChain#moveIntoFreshThenReturn(I)[[I" _root_.review.MoveChain.moveIntoFreshThenReturn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#retRowOfFresh(I)[I" _root_.review.MoveChain.retRowOfFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#retRowOfFresh(I)[I" _root_.review.MoveChain.retRowOfFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.MoveChain#retRowOfFresh(I)[I"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.MoveChain.retRowOfFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.MoveChain#retRowOfFresh(I)[I" _root_.review.MoveChain.retRowOfFresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#rowFollows([[[I)V" _root_.review.MoveChain.rowFollows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#rowFollows([[[I)V" _root_.review.MoveChain.rowFollows _root_.Sem.Tv.Direction.backward

-- tv-method: "review.MoveChain#rowFollows([[[I)V"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.MoveChain.rowFollows.tv : _root_.Sem.tv _root_.Ir.doc "review.MoveChain#rowFollows([[[I)V" _root_.review.MoveChain.rowFollows [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#twoLevels([[[II)V" _root_.review.MoveChain.twoLevels _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MoveChain#twoLevels([[[II)V" _root_.review.MoveChain.twoLevels _root_.Sem.Tv.Direction.backward

-- tv-method: "review.MoveChain#twoLevels([[[II)V"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.MoveChain.twoLevels.tv : _root_.Sem.tv _root_.Ir.doc "review.MoveChain#twoLevels([[[II)V" _root_.review.MoveChain.twoLevels [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
