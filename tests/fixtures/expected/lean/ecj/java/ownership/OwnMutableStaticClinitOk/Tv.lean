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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_active_leaf "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0" ["ownership.OwnMutableStaticClinitOk#narrow(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_read_leaf "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "B" .B)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" "ownership.OwnMutableStaticClinitOk#narrow(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "B" .B)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "B" .B)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#narrow(I)I:0") "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_active_leaf "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0" ["ownership.OwnMutableStaticClinitOk#scale(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0") "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_read_leaf "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "N" .I)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" "ownership.OwnMutableStaticClinitOk#scale(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "N" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "N" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "N" .I)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0") "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#scale(I)I:0") "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_active_leaf "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0" ["ownership.OwnMutableStaticClinitOk#widen(J)J"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0") "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_read_leaf "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0" [(_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "BIG" .J)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" "ownership.OwnMutableStaticClinitOk#widen(J)J" (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "BIG" .J)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "BIG" .J)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnMutableStaticClinitOk" "BIG" .J)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" (achates_tv_record% _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0") (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" (achates_tv_read% "read:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_route_record _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0") "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnMutableStaticClinitOk#widen(J)J:0") "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_words _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOk.narrow

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" _root_.ownership.OwnMutableStaticClinitOk.scale

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" _root_.ownership.OwnMutableStaticClinitOk.widen

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOk.narrow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOk.narrow _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnMutableStaticClinitOk#narrow(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,place.static,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem ownership.OwnMutableStaticClinitOk.narrow.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#narrow(I)I" _root_.ownership.OwnMutableStaticClinitOk.narrow [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#scale(I)I" _root_.ownership.OwnMutableStaticClinitOk.scale _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#scale(I)I" _root_.ownership.OwnMutableStaticClinitOk.scale _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnMutableStaticClinitOk#scale(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnMutableStaticClinitOk.scale.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#scale(I)I" _root_.ownership.OwnMutableStaticClinitOk.scale [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#widen(J)J" _root_.ownership.OwnMutableStaticClinitOk.widen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnMutableStaticClinitOk#widen(J)J" _root_.ownership.OwnMutableStaticClinitOk.widen _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnMutableStaticClinitOk#widen(J)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,place.static,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem ownership.OwnMutableStaticClinitOk.widen.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnMutableStaticClinitOk#widen(J)J" _root_.ownership.OwnMutableStaticClinitOk.widen [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
