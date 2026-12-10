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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsRef#chain([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsRef#first([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#chain([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#first([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsRef#chain([I)I"

achates_tv_active_leaf "active:spec.LocalsRef#chain([I)I:0" ["spec.LocalsRef#chain([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0") "spec.LocalsRef#chain([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsRef#chain([I)I") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsRef#chain([I)I" (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsRef#chain([I)I" (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsRef#chain([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsRef#chain([I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsRef#chain([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0") "spec.LocalsRef#chain([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#chain([I)I:0") "spec.LocalsRef#chain([I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsRef#chain([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsRef#first([I)I"

achates_tv_active_leaf "active:spec.LocalsRef#first([I)I:0" ["spec.LocalsRef#first([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsRef#first([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsRef#first([I)I:0") "spec.LocalsRef#first([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsRef#first([I)I") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsRef#first([I)I" (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsRef#first([I)I" (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsRef#first([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsRef#first([I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsRef#first([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0") "spec.LocalsRef#first([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#first([I)I:0") "spec.LocalsRef#first([I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsRef#first([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_active_leaf "active:spec.LocalsRef#reassignParam([I[I)I:0" ["spec.LocalsRef#reassignParam([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0") "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I" (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I" (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0") "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#reassignParam([I[I)I:0") "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_active_leaf "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0" ["spec.LocalsRef#sumFive([I[I[I[I[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0") "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I" (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I" (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0") "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#sumFive([I[I[I[I[I)I:0") "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_active_leaf "active:spec.LocalsRef#swapLocals([I[I)V:0" ["spec.LocalsRef#swapLocals([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0") "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V" (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V" (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0") "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#swapLocals([I[I)V:0") "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_words _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_active_leaf "active:spec.LocalsRef#twoTypes([I[J)V:0" ["spec.LocalsRef#twoTypes([I[J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0") "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V" (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V" (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_route_record _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0") "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsRef#twoTypes([I[J)V:0") "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_words _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsRef#chain([I)I" _root_.spec.LocalsRef.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsRef#first([I)I" _root_.spec.LocalsRef.first

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I" _root_.spec.LocalsRef.reassignParam

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I" _root_.spec.LocalsRef.sumFive

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V" _root_.spec.LocalsRef.swapLocals

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V" _root_.spec.LocalsRef.twoTypes

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#chain([I)I" _root_.spec.LocalsRef.chain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#chain([I)I" _root_.spec.LocalsRef.chain _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LocalsRef#chain([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.LocalsRef.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsRef#chain([I)I" _root_.spec.LocalsRef.chain [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#first([I)I" _root_.spec.LocalsRef.first _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#first([I)I" _root_.spec.LocalsRef.first _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LocalsRef#first([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.LocalsRef.first.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsRef#first([I)I" _root_.spec.LocalsRef.first [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#reassignParam([I[I)I" _root_.spec.LocalsRef.reassignParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#reassignParam([I[I)I" _root_.spec.LocalsRef.reassignParam _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LocalsRef#reassignParam([I[I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.LocalsRef.reassignParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsRef#reassignParam([I[I)I" _root_.spec.LocalsRef.reassignParam [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#sumFive([I[I[I[I[I)I" _root_.spec.LocalsRef.sumFive _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#sumFive([I[I[I[I[I)I" _root_.spec.LocalsRef.sumFive _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LocalsRef#sumFive([I[I[I[I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.LocalsRef.sumFive.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsRef#sumFive([I[I[I[I[I)I" _root_.spec.LocalsRef.sumFive [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.nonnull 3), (.nonnull 4), (.unshared 0), (.unshared 1), (.unshared 2), (.unshared 3), (.unshared 4), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 0 3), (.disjoint 0 4), (.disjoint 1 2), (.disjoint 1 3), (.disjoint 1 4), (.disjoint 2 3), (.disjoint 2 4), (.disjoint 3 4), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#swapLocals([I[I)V" _root_.spec.LocalsRef.swapLocals _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#swapLocals([I[I)V" _root_.spec.LocalsRef.swapLocals _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LocalsRef#swapLocals([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.LocalsRef.swapLocals.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsRef#swapLocals([I[I)V" _root_.spec.LocalsRef.swapLocals [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#twoTypes([I[J)V" _root_.spec.LocalsRef.twoTypes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsRef#twoTypes([I[J)V" _root_.spec.LocalsRef.twoTypes _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LocalsRef#twoTypes([I[J)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.LocalsRef.twoTypes.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsRef#twoTypes([I[J)V" _root_.spec.LocalsRef.twoTypes [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
