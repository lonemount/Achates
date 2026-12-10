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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnClinitTableKt#last()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#last()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_active_leaf "active:ownership.OwnClinitTableKt#fib(I)I:0" ["ownership.OwnClinitTableKt#fib(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0") "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_read_leaf "read:ownership.OwnClinitTableKt#fib(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnClinitTableKt#fib(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" "ownership.OwnClinitTableKt#fib(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnClinitTableKt#fib(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" (achates_tv_read% "read:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I") (achates_tv_read% "read:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0") (achates_tv_read% "read:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" (achates_tv_read% "read:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0") "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#fib(I)I:0") "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnClinitTableKt#last()I"

achates_tv_active_leaf "active:ownership.OwnClinitTableKt#last()I:0" ["ownership.OwnClinitTableKt#last()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0") "ownership.OwnClinitTableKt#last()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnClinitTableKt#last()I") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnClinitTableKt#last()I"

achates_tv_read_leaf "read:ownership.OwnClinitTableKt#last()I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnClinitTableKt#last()I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnClinitTableKt#last()I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" "ownership.OwnClinitTableKt#last()I" (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnClinitTableKt#last()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" (achates_tv_read% "read:ownership.OwnClinitTableKt#last()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnClinitTableKt#last()I") (achates_tv_read% "read:ownership.OwnClinitTableKt#last()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0") (achates_tv_read% "read:ownership.OwnClinitTableKt#last()I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" (achates_tv_read% "read:ownership.OwnClinitTableKt#last()I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#last()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnClinitTableKt#last()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0") "ownership.OwnClinitTableKt#last()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#last()I:0") "ownership.OwnClinitTableKt#last()I"

achates_tv_words _root_.Ir.doc "ownership.OwnClinitTableKt#last()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_active_leaf "active:ownership.OwnClinitTableKt#wide(I)J:0" ["ownership.OwnClinitTableKt#wide(I)J"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0") "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_read_leaf "read:ownership.OwnClinitTableKt#wide(I)J:0" [(_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "W" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnClinitTableKt#wide(I)J:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" "ownership.OwnClinitTableKt#wide(I)J" (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "W" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnClinitTableKt#wide(I)J:0") (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "W" (.arr .J))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnClinitTableKt" "W" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" (achates_tv_read% "read:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" (achates_tv_record% _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J") (achates_tv_read% "read:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0") (achates_tv_read% "read:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" (achates_tv_read% "read:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_route_record _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0") "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnClinitTableKt#wide(I)J:0") "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_words _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" _root_.ownership.OwnClinitTableKt.fib

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" _root_.ownership.OwnClinitTableKt.last

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" _root_.ownership.OwnClinitTableKt.wide

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#fib(I)I" _root_.ownership.OwnClinitTableKt.fib _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#fib(I)I" _root_.ownership.OwnClinitTableKt.fib _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnClinitTableKt#fib(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnClinitTableKt.fib.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnClinitTableKt#fib(I)I" _root_.ownership.OwnClinitTableKt.fib [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#last()I" _root_.ownership.OwnClinitTableKt.last _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#last()I" _root_.ownership.OwnClinitTableKt.last _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnClinitTableKt#last()I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnClinitTableKt.last.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnClinitTableKt#last()I" _root_.ownership.OwnClinitTableKt.last [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#wide(I)J" _root_.ownership.OwnClinitTableKt.wide _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnClinitTableKt#wide(I)J" _root_.ownership.OwnClinitTableKt.wide _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnClinitTableKt#wide(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem ownership.OwnClinitTableKt.wide.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnClinitTableKt#wide(I)J" _root_.ownership.OwnClinitTableKt.wide [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
