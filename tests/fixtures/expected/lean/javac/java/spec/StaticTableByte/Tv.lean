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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableByte#at(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableByte#atByte(I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableByte#sum()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableByte#unsigned(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#at(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#atByte(I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#sum()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#unsigned(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableByte#at(I)I"

achates_tv_active_leaf "active:spec.StaticTableByte#at(I)I:0" ["spec.StaticTableByte#at(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0") "spec.StaticTableByte#at(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#at(I)I") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableByte#at(I)I" (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableByte#at(I)I" (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableByte#at(I)I"

achates_tv_read_leaf "read:spec.StaticTableByte#at(I)I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableByte#at(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableByte#at(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableByte#at(I)I" "spec.StaticTableByte#at(I)I" (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableByte#at(I)I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableByte#at(I)I" (achates_tv_read% "read:spec.StaticTableByte#at(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableByte#at(I)I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#at(I)I") (achates_tv_read% "read:spec.StaticTableByte#at(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableByte#at(I)I" (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0") (achates_tv_read% "read:spec.StaticTableByte#at(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableByte#at(I)I" (achates_tv_read% "read:spec.StaticTableByte#at(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableByte#at(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableByte#at(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0") "spec.StaticTableByte#at(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#at(I)I:0") "spec.StaticTableByte#at(I)I"

achates_tv_words _root_.Ir.doc "spec.StaticTableByte#at(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableByte#atByte(I)B"

achates_tv_active_leaf "active:spec.StaticTableByte#atByte(I)B:0" ["spec.StaticTableByte#atByte(I)B"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0") "spec.StaticTableByte#atByte(I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#atByte(I)B") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableByte#atByte(I)B"

achates_tv_read_leaf "read:spec.StaticTableByte#atByte(I)B:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableByte#atByte(I)B:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableByte#atByte(I)B:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" "spec.StaticTableByte#atByte(I)B" (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableByte#atByte(I)B:0") (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" (achates_tv_read% "read:spec.StaticTableByte#atByte(I)B:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#atByte(I)B") (achates_tv_read% "read:spec.StaticTableByte#atByte(I)B:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0") (achates_tv_read% "read:spec.StaticTableByte#atByte(I)B:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" (achates_tv_read% "read:spec.StaticTableByte#atByte(I)B:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableByte#atByte(I)B"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableByte#atByte(I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0") "spec.StaticTableByte#atByte(I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#atByte(I)B:0") "spec.StaticTableByte#atByte(I)B"

achates_tv_words _root_.Ir.doc "spec.StaticTableByte#atByte(I)B"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableByte#sum()I"

achates_tv_active_leaf "active:spec.StaticTableByte#sum()I:0" ["spec.StaticTableByte#sum()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableByte#sum()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableByte#sum()I:0") "spec.StaticTableByte#sum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#sum()I") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableByte#sum()I" (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableByte#sum()I" (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableByte#sum()I"

achates_tv_read_leaf "read:spec.StaticTableByte#sum()I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableByte#sum()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableByte#sum()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableByte#sum()I" "spec.StaticTableByte#sum()I" (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableByte#sum()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableByte#sum()I" (achates_tv_read% "read:spec.StaticTableByte#sum()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableByte#sum()I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#sum()I") (achates_tv_read% "read:spec.StaticTableByte#sum()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableByte#sum()I" (achates_tv_active% "active:spec.StaticTableByte#sum()I:0") (achates_tv_read% "read:spec.StaticTableByte#sum()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableByte#sum()I" (achates_tv_read% "read:spec.StaticTableByte#sum()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableByte#sum()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableByte#sum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0") "spec.StaticTableByte#sum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#sum()I:0") "spec.StaticTableByte#sum()I"

achates_tv_words _root_.Ir.doc "spec.StaticTableByte#sum()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I"

achates_tv_active_leaf "active:spec.StaticTableByte#unsigned(I)I:0" ["spec.StaticTableByte#unsigned(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0") "spec.StaticTableByte#unsigned(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I"

achates_tv_read_leaf "read:spec.StaticTableByte#unsigned(I)I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableByte#unsigned(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" "spec.StaticTableByte#unsigned(I)I" (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableByte#unsigned(I)I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableByte" "TABLE" (.arr .B))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" (achates_tv_read% "read:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I") (achates_tv_read% "read:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0") (achates_tv_read% "read:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" (achates_tv_read% "read:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0") "spec.StaticTableByte#unsigned(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableByte#unsigned(I)I:0") "spec.StaticTableByte#unsigned(I)I"

achates_tv_words _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableByte.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.StaticTableByte.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableByte.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableByte#at(I)I" _root_.spec.StaticTableByte.«at»

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" _root_.spec.StaticTableByte.atByte

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableByte#sum()I" _root_.spec.StaticTableByte.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" _root_.spec.StaticTableByte.unsigned

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#at(I)I" _root_.spec.StaticTableByte.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#at(I)I" _root_.spec.StaticTableByte.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableByte#at(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.StaticTableByte.«at».tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableByte#at(I)I" _root_.spec.StaticTableByte.«at» [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#atByte(I)B" _root_.spec.StaticTableByte.atByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#atByte(I)B" _root_.spec.StaticTableByte.atByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableByte#atByte(I)B"
-- tv-kinds: expr.conv,expr.load,op.toByte,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.StaticTableByte.atByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableByte#atByte(I)B" _root_.spec.StaticTableByte.atByte [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#sum()I" _root_.spec.StaticTableByte.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#sum()I" _root_.spec.StaticTableByte.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableByte#sum()I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.StaticTableByte.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableByte#sum()I" _root_.spec.StaticTableByte.sum [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#unsigned(I)I" _root_.spec.StaticTableByte.unsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableByte#unsigned(I)I" _root_.spec.StaticTableByte.unsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableByte#unsigned(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.StaticTableByte.unsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableByte#unsigned(I)I" _root_.spec.StaticTableByte.unsigned [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
