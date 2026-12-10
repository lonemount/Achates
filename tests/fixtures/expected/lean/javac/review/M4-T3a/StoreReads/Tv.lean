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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StoreReads#callTwo([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StoreReads#setLen([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StoreReads#setLenIdx([I[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#callTwo([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#setLen([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#setLenIdx([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.StoreReads#callTwo([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "review.StoreReads#callTwo([I[I)V" "review.StoreReads#setLenIdx([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.StoreReads#callTwo([I[I)V" "review.StoreReads#callTwo([I[I)V" "review.StoreReads#setLenIdx([I[II)V"

achates_tv_active_leaf "active:review.StoreReads#callTwo([I[I)V:0" ["review.StoreReads#callTwo([I[I)V", "review.StoreReads#setLenIdx([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") "review.StoreReads#callTwo([I[I)V"

achates_tv_reached_member (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") "review.StoreReads#setLenIdx([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StoreReads#callTwo([I[I)V") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.StoreReads#callTwo([I[I)V" (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.StoreReads#callTwo([I[I)V" (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.StoreReads#callTwo([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.StoreReads#callTwo([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.StoreReads#callTwo([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") "review.StoreReads#callTwo([I[I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") "review.StoreReads#setLenIdx([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#callTwo([I[I)V:0") "review.StoreReads#callTwo([I[I)V"

achates_tv_words _root_.Ir.doc "review.StoreReads#callTwo([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.StoreReads#setLen([I[I)V"

achates_tv_active_leaf "active:review.StoreReads#setLen([I[I)V:0" ["review.StoreReads#setLen([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0") "review.StoreReads#setLen([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StoreReads#setLen([I[I)V") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.StoreReads#setLen([I[I)V" (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.StoreReads#setLen([I[I)V" (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.StoreReads#setLen([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.StoreReads#setLen([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.StoreReads#setLen([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0") "review.StoreReads#setLen([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLen([I[I)V:0") "review.StoreReads#setLen([I[I)V"

achates_tv_words _root_.Ir.doc "review.StoreReads#setLen([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V"

achates_tv_active_leaf "active:review.StoreReads#setLenIdx([I[II)V:0" ["review.StoreReads#setLenIdx([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0") "review.StoreReads#setLenIdx([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V" (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V" (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0") "review.StoreReads#setLenIdx([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StoreReads#setLenIdx([I[II)V:0") "review.StoreReads#setLenIdx([I[II)V"

achates_tv_words _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.StoreReads#callTwo([I[I)V" _root_.review.StoreReads.callTwo

achates_tv_scalar_entry _root_.Ir.doc "review.StoreReads#setLen([I[I)V" _root_.review.StoreReads.setLen

achates_tv_scalar_entry _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V" _root_.review.StoreReads.setLenIdx

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#setLenIdx([I[II)V" _root_.review.StoreReads.setLenIdx _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#setLenIdx([I[II)V" _root_.review.StoreReads.setLenIdx _root_.Sem.Tv.Direction.backward

-- tv-method: "review.StoreReads#setLenIdx([I[II)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.StoreReads.setLenIdx.tv : _root_.Sem.tv _root_.Ir.doc "review.StoreReads#setLenIdx([I[II)V" _root_.review.StoreReads.setLenIdx [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#callTwo([I[I)V" _root_.review.StoreReads.callTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#callTwo([I[I)V" _root_.review.StoreReads.callTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review.StoreReads#callTwo([I[I)V"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.StoreReads.callTwo.tv : _root_.Sem.tv _root_.Ir.doc "review.StoreReads#callTwo([I[I)V" _root_.review.StoreReads.callTwo [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#setLen([I[I)V" _root_.review.StoreReads.setLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.StoreReads#setLen([I[I)V" _root_.review.StoreReads.setLen _root_.Sem.Tv.Direction.backward

-- tv-method: "review.StoreReads#setLen([I[I)V"
-- tv-kinds: expr.alen,expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.StoreReads.setLen.tv : _root_.Sem.tv _root_.Ir.doc "review.StoreReads#setLen([I[I)V" _root_.review.StoreReads.setLen [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
