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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_active_leaf "active:ownership.OwnStaticArrayReadKt#at(I)I:0" ["ownership.OwnStaticArrayReadKt#at(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0") "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_read_leaf "read:ownership.OwnStaticArrayReadKt#at(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#at(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" "ownership.OwnStaticArrayReadKt#at(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#at(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I") (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0") (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0") "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#at(I)I:0") "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_active_leaf "active:ownership.OwnStaticArrayReadKt#size()I:0" ["ownership.OwnStaticArrayReadKt#size()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0") "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_read_leaf "read:ownership.OwnStaticArrayReadKt#size()I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#size()I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" "ownership.OwnStaticArrayReadKt#size()I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#size()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I") (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0") (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0") "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#size()I:0") "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_active_leaf "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0" ["ownership.OwnStaticArrayReadKt#sumTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_read_leaf "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" "ownership.OwnStaticArrayReadKt#sumTo(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticArrayReadKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I") (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" (achates_tv_read% "read:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticArrayReadKt#sumTo(I)I:0") "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticArrayReadKt.sumTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnStaticArrayReadKt.sumTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticArrayReadKt.sumTo.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" _root_.ownership.OwnStaticArrayReadKt.«at»

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" _root_.ownership.OwnStaticArrayReadKt.size

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" _root_.ownership.OwnStaticArrayReadKt.sumTo

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#at(I)I" _root_.ownership.OwnStaticArrayReadKt.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#at(I)I" _root_.ownership.OwnStaticArrayReadKt.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticArrayReadKt#at(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticArrayReadKt.«at».tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticArrayReadKt#at(I)I" _root_.ownership.OwnStaticArrayReadKt.«at» [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#size()I" _root_.ownership.OwnStaticArrayReadKt.size _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#size()I" _root_.ownership.OwnStaticArrayReadKt.size _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticArrayReadKt#size()I"
-- tv-kinds: expr.alen,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticArrayReadKt.size.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticArrayReadKt#size()I" _root_.ownership.OwnStaticArrayReadKt.size [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#sumTo(I)I" _root_.ownership.OwnStaticArrayReadKt.sumTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticArrayReadKt#sumTo(I)I" _root_.ownership.OwnStaticArrayReadKt.sumTo _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticArrayReadKt#sumTo(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticArrayReadKt.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticArrayReadKt#sumTo(I)I" _root_.ownership.OwnStaticArrayReadKt.sumTo [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
