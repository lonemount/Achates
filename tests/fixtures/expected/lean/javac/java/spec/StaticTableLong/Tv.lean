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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableLong#at(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableLong#maxOf()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableLong#size()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableLong#sum(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#at(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#maxOf()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#size()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#sum(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableLong#at(I)J"

achates_tv_active_leaf "active:spec.StaticTableLong#at(I)J:0" ["spec.StaticTableLong#at(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0") "spec.StaticTableLong#at(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#at(I)J") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableLong#at(I)J" (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableLong#at(I)J" (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableLong#at(I)J"

achates_tv_read_leaf "read:spec.StaticTableLong#at(I)J:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableLong#at(I)J:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableLong#at(I)J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableLong#at(I)J" "spec.StaticTableLong#at(I)J" (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableLong#at(I)J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableLong#at(I)J" (achates_tv_read% "read:spec.StaticTableLong#at(I)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableLong#at(I)J" (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#at(I)J") (achates_tv_read% "read:spec.StaticTableLong#at(I)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableLong#at(I)J" (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0") (achates_tv_read% "read:spec.StaticTableLong#at(I)J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableLong#at(I)J" (achates_tv_read% "read:spec.StaticTableLong#at(I)J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableLong#at(I)J"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableLong#at(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0") "spec.StaticTableLong#at(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#at(I)J:0") "spec.StaticTableLong#at(I)J"

achates_tv_words _root_.Ir.doc "spec.StaticTableLong#at(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableLong#maxOf()J"

achates_tv_active_leaf "active:spec.StaticTableLong#maxOf()J:0" ["spec.StaticTableLong#maxOf()J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0") "spec.StaticTableLong#maxOf()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#maxOf()J") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableLong#maxOf()J" (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableLong#maxOf()J" (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableLong#maxOf()J"

achates_tv_read_leaf "read:spec.StaticTableLong#maxOf()J:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableLong#maxOf()J:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableLong#maxOf()J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableLong#maxOf()J" "spec.StaticTableLong#maxOf()J" (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableLong#maxOf()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableLong#maxOf()J" (achates_tv_read% "read:spec.StaticTableLong#maxOf()J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableLong#maxOf()J" (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#maxOf()J") (achates_tv_read% "read:spec.StaticTableLong#maxOf()J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableLong#maxOf()J" (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0") (achates_tv_read% "read:spec.StaticTableLong#maxOf()J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableLong#maxOf()J" (achates_tv_read% "read:spec.StaticTableLong#maxOf()J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableLong#maxOf()J"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableLong#maxOf()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0") "spec.StaticTableLong#maxOf()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#maxOf()J:0") "spec.StaticTableLong#maxOf()J"

achates_tv_words _root_.Ir.doc "spec.StaticTableLong#maxOf()J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableLong#size()I"

achates_tv_active_leaf "active:spec.StaticTableLong#size()I:0" ["spec.StaticTableLong#size()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableLong#size()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableLong#size()I:0") "spec.StaticTableLong#size()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#size()I") (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#size()I:0") (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableLong#size()I" (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableLong#size()I" (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableLong#size()I"

achates_tv_read_leaf "read:spec.StaticTableLong#size()I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableLong#size()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableLong#size()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableLong#size()I" "spec.StaticTableLong#size()I" (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableLong#size()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableLong#size()I" (achates_tv_read% "read:spec.StaticTableLong#size()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableLong#size()I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#size()I") (achates_tv_read% "read:spec.StaticTableLong#size()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableLong#size()I" (achates_tv_active% "active:spec.StaticTableLong#size()I:0") (achates_tv_read% "read:spec.StaticTableLong#size()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableLong#size()I" (achates_tv_read% "read:spec.StaticTableLong#size()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableLong#size()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableLong#size()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#size()I:0") "spec.StaticTableLong#size()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#size()I:0") (achates_tv_active% "active:spec.StaticTableLong#size()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#size()I:0") "spec.StaticTableLong#size()I"

achates_tv_words _root_.Ir.doc "spec.StaticTableLong#size()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableLong#sum(I)J"

achates_tv_active_leaf "active:spec.StaticTableLong#sum(I)J:0" ["spec.StaticTableLong#sum(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0") "spec.StaticTableLong#sum(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#sum(I)J") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableLong#sum(I)J" (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableLong#sum(I)J" (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableLong#sum(I)J"

achates_tv_read_leaf "read:spec.StaticTableLong#sum(I)J:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableLong#sum(I)J:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableLong#sum(I)J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableLong#sum(I)J" "spec.StaticTableLong#sum(I)J" (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableLong#sum(I)J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableLong" "TABLE" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableLong#sum(I)J" (achates_tv_read% "read:spec.StaticTableLong#sum(I)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableLong#sum(I)J" (achates_tv_record% _root_.Ir.doc "spec.StaticTableLong#sum(I)J") (achates_tv_read% "read:spec.StaticTableLong#sum(I)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableLong#sum(I)J" (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0") (achates_tv_read% "read:spec.StaticTableLong#sum(I)J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableLong#sum(I)J" (achates_tv_read% "read:spec.StaticTableLong#sum(I)J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableLong#sum(I)J"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableLong#sum(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0") "spec.StaticTableLong#sum(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableLong#sum(I)J:0") "spec.StaticTableLong#sum(I)J"

achates_tv_words _root_.Ir.doc "spec.StaticTableLong#sum(I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.maxOf.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.StaticTableLong.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StaticTableLong.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableLong#at(I)J" _root_.spec.StaticTableLong.«at»

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableLong#maxOf()J" _root_.spec.StaticTableLong.maxOf

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableLong#size()I" _root_.spec.StaticTableLong.size

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableLong#sum(I)J" _root_.spec.StaticTableLong.sum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#at(I)J" _root_.spec.StaticTableLong.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#at(I)J" _root_.spec.StaticTableLong.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableLong#at(I)J"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.StaticTableLong.«at».tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableLong#at(I)J" _root_.spec.StaticTableLong.«at» [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#maxOf()J" _root_.spec.StaticTableLong.maxOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#maxOf()J" _root_.spec.StaticTableLong.maxOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableLong#maxOf()J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.lcmp,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.StaticTableLong.maxOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableLong#maxOf()J" _root_.spec.StaticTableLong.maxOf [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#size()I" _root_.spec.StaticTableLong.size _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#size()I" _root_.spec.StaticTableLong.size _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableLong#size()I"
-- tv-kinds: expr.alen,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.StaticTableLong.size.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableLong#size()I" _root_.spec.StaticTableLong.size [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#sum(I)J" _root_.spec.StaticTableLong.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableLong#sum(I)J" _root_.spec.StaticTableLong.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableLong#sum(I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.StaticTableLong.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableLong#sum(I)J" _root_.spec.StaticTableLong.sum [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
