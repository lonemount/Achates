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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Box"

achates_tv_class_position _root_.Ir.doc "ownership.Box"

achates_tv_word_vertex _root_.Ir.doc "ownership.Box"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.OwnCtorFreshField"

achates_tv_class_position _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_word_vertex _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Box"

achates_tv_word_class_closed _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_active_leaf "active:ownership.OwnCtorFreshField#<init>(I)V:0" ["ownership.OwnCtorFreshField#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0") "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0") "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(I)V:0") "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_active_leaf "active:ownership.OwnCtorFreshField#<init>(II)V:0" ["ownership.OwnCtorFreshField#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0") "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0") "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(II)V:0") "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V" "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V" "ownership.OwnCtorFreshField#<init>(IZ)V" "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_active_leaf "active:ownership.OwnCtorFreshField#<init>(IZ)V:0" ["ownership.OwnCtorFreshField#<init>(II)V", "ownership.OwnCtorFreshField#<init>(IZ)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") "ownership.OwnCtorFreshField#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(IZ)V:0") "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_words _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_active_leaf "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0" ["ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0") "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V" (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0") "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCtorFreshField#<init>(Lownership/Box;)V:0") "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_words _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Box"

achates_tv_subclass_index _root_.Ir.doc "ownership.Box"

achates_tv_class_node_index _root_.Ir.doc "ownership.Box"

achates_tv_class_last _root_.Ir.doc "ownership.Box"

achates_tv_tree_root _root_.Ir.doc "ownership.Box"

achates_tv_class_fields _root_.Ir.doc "ownership.Box"

achates_tv_class_names _root_.Ir.doc "ownership.Box"

achates_tv_class_chain _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_subclass_index _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_class_node_index _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_class_last _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_tree_root _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_class_fields _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_class_names _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Box"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_variant_selected _root_.Ir.doc "ownership.Box"

achates_tv_variant_selected _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.OwnCtorFreshField"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.OwnCtorFreshField"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Box"

achates_tv_value_fields _root_.Ir.doc "ownership.OwnCtorFreshField"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCtorFreshField.«new_Lownership/Box;_V».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnCtorFreshField.«new_Lownership/Box;_V».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCtorFreshField.«new_Lownership/Box;_V».loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V" _root_.ownership.OwnCtorFreshField.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V" _root_.ownership.OwnCtorFreshField.new_II_V

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V" _root_.ownership.OwnCtorFreshField.new_IZ_V

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V" _root_.ownership.OwnCtorFreshField.«new_Lownership/Box;_V»

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(I)V" _root_.ownership.OwnCtorFreshField.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(I)V" _root_.ownership.OwnCtorFreshField.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCtorFreshField#<init>(I)V"
-- tv-kinds: constructor,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnCtorFreshField.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(I)V" _root_.ownership.OwnCtorFreshField.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(II)V" _root_.ownership.OwnCtorFreshField.new_II_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(II)V" _root_.ownership.OwnCtorFreshField.new_II_V _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCtorFreshField#<init>(II)V"
-- tv-kinds: constructor,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnCtorFreshField.new_II_V.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(II)V" _root_.ownership.OwnCtorFreshField.new_II_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(IZ)V" _root_.ownership.OwnCtorFreshField.new_IZ_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(IZ)V" _root_.ownership.OwnCtorFreshField.new_IZ_V _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCtorFreshField#<init>(IZ)V"
-- tv-kinds: call.exact,constructor,expr.const,expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.V,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnCtorFreshField.new_IZ_V.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(IZ)V" _root_.ownership.OwnCtorFreshField.new_IZ_V [] [(.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V" _root_.ownership.OwnCtorFreshField.«new_Lownership/Box;_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V" _root_.ownership.OwnCtorFreshField.«new_Lownership/Box;_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V"
-- tv-kinds: cond.cmp,constructor,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.field,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnCtorFreshField.«new_Lownership/Box;_V».tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCtorFreshField#<init>(Lownership/Box;)V" _root_.ownership.OwnCtorFreshField.«new_Lownership/Box;_V» [] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
