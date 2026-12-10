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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_active_leaf "active:spec.ArrStoreNarrow#boolStore(I)I:0" ["spec.ArrStoreNarrow#boolStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0") "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0") "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#boolStore(I)I:0") "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_active_leaf "active:spec.ArrStoreNarrow#byteStore(I)I:0" ["spec.ArrStoreNarrow#byteStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0") "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0") "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStore(I)I:0") "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_active_leaf "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0" ["spec.ArrStoreNarrow#byteStoreInto([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0") "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V" (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V" (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0") "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#byteStoreInto([BII)V:0") "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_words _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_active_leaf "active:spec.ArrStoreNarrow#charStore(I)I:0" ["spec.ArrStoreNarrow#charStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0") "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0") "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#charStore(I)I:0") "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_active_leaf "active:spec.ArrStoreNarrow#shortStore(I)I:0" ["spec.ArrStoreNarrow#shortStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0") "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I" (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0") "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrStoreNarrow#shortStore(I)I:0") "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I" _root_.spec.ArrStoreNarrow.boolStore

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I" _root_.spec.ArrStoreNarrow.byteStore

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V" _root_.spec.ArrStoreNarrow.byteStoreInto

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I" _root_.spec.ArrStoreNarrow.charStore

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I" _root_.spec.ArrStoreNarrow.shortStore

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#boolStore(I)I" _root_.spec.ArrStoreNarrow.boolStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#boolStore(I)I" _root_.spec.ArrStoreNarrow.boolStore _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrStoreNarrow#boolStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrStoreNarrow.boolStore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrStoreNarrow#boolStore(I)I" _root_.spec.ArrStoreNarrow.boolStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#byteStore(I)I" _root_.spec.ArrStoreNarrow.byteStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#byteStore(I)I" _root_.spec.ArrStoreNarrow.byteStore _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrStoreNarrow#byteStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrStoreNarrow.byteStore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrStoreNarrow#byteStore(I)I" _root_.spec.ArrStoreNarrow.byteStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#byteStoreInto([BII)V" _root_.spec.ArrStoreNarrow.byteStoreInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#byteStoreInto([BII)V" _root_.spec.ArrStoreNarrow.byteStoreInto _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrStoreNarrow#byteStoreInto([BII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrStoreNarrow.byteStoreInto.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrStoreNarrow#byteStoreInto([BII)V" _root_.spec.ArrStoreNarrow.byteStoreInto [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#charStore(I)I" _root_.spec.ArrStoreNarrow.charStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#charStore(I)I" _root_.spec.ArrStoreNarrow.charStore _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrStoreNarrow#charStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrStoreNarrow.charStore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrStoreNarrow#charStore(I)I" _root_.spec.ArrStoreNarrow.charStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#shortStore(I)I" _root_.spec.ArrStoreNarrow.shortStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrStoreNarrow#shortStore(I)I" _root_.spec.ArrStoreNarrow.shortStore _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrStoreNarrow#shortStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrStoreNarrow.shortStore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrStoreNarrow#shortStore(I)I" _root_.spec.ArrStoreNarrow.shortStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
