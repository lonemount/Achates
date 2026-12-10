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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_active_leaf "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0" ["ownership.OwnMutableStaticClinitOkKt#narrow(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_read_leaf "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "B" .B)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "B" .B)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "B" .B)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#narrow(I)I:0") "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_active_leaf "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0" ["ownership.OwnMutableStaticClinitOkKt#scale(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_read_leaf "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "N" .I)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" "ownership.OwnMutableStaticClinitOkKt#scale(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "N" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "N" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "N" .I)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#scale(I)I:0") "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_active_leaf "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0" ["ownership.OwnMutableStaticClinitOkKt#widen(J)J"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_read_leaf "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0" [(_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "BIG" .J)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" "ownership.OwnMutableStaticClinitOkKt#widen(J)J" (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "BIG" .J)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "BIG" .J)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOkKt" "BIG" .J)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_route_record _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOkKt#widen(J)J:0") "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_words _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.narrow

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.scale

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" _root_.ownership.OwnMutableStaticClinitOkKt.widen

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.narrow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.narrow _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnMutableStaticClinitOkKt#narrow(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,place.static,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem ownership.OwnMutableStaticClinitOkKt.narrow.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.narrow [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#scale(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.scale _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#scale(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.scale _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnMutableStaticClinitOkKt#scale(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnMutableStaticClinitOkKt.scale.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#scale(I)I" _root_.ownership.OwnMutableStaticClinitOkKt.scale [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#widen(J)J" _root_.ownership.OwnMutableStaticClinitOkKt.widen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOkKt#widen(J)J" _root_.ownership.OwnMutableStaticClinitOkKt.widen _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnMutableStaticClinitOkKt#widen(J)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,place.static,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem ownership.OwnMutableStaticClinitOkKt.widen.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnMutableStaticClinitOkKt#widen(J)J" _root_.ownership.OwnMutableStaticClinitOkKt.widen [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
