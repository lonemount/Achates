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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcNew49#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcNew51#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.VcNew49"

achates_tv_class_position _root_.Ir.doc "spec.VcNew49"

achates_tv_word_vertex _root_.Ir.doc "spec.VcNew49"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.VcNew51"

achates_tv_class_position _root_.Ir.doc "spec.VcNew51"

achates_tv_word_vertex _root_.Ir.doc "spec.VcNew51"

achates_tv_word_class_closed _root_.Ir.doc "spec.VcNew49"

achates_tv_word_class_closed _root_.Ir.doc "spec.VcNew51"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew49#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew51#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VcNew49#<init>()V"

achates_tv_active_leaf "active:spec.VcNew49#<init>()V:0" ["spec.VcNew49#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.VcNew49#<init>()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcNew49#<init>()V:0") "spec.VcNew49#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcNew49#<init>()V") (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew49#<init>()V:0") (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcNew49#<init>()V" (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcNew49#<init>()V" (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.VcNew49#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.VcNew49#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.VcNew49#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew49#<init>()V:0") "spec.VcNew49#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew49#<init>()V:0") (achates_tv_active% "active:spec.VcNew49#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew49#<init>()V:0") "spec.VcNew49#<init>()V"

achates_tv_words _root_.Ir.doc "spec.VcNew49#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.VcNew51#<init>()V"

achates_tv_active_leaf "active:spec.VcNew51#<init>()V:0" ["spec.VcNew51#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.VcNew51#<init>()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcNew51#<init>()V:0") "spec.VcNew51#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcNew51#<init>()V") (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew51#<init>()V:0") (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcNew51#<init>()V" (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcNew51#<init>()V" (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.VcNew51#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.VcNew51#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.VcNew51#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew51#<init>()V:0") "spec.VcNew51#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew51#<init>()V:0") (achates_tv_active% "active:spec.VcNew51#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcNew51#<init>()V:0") "spec.VcNew51#<init>()V"

achates_tv_words _root_.Ir.doc "spec.VcNew51#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I" "spec.VcNew49#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I" "spec.VerifierChoiceNew#allocCtor49(I)I" "spec.VcNew49#<init>()V"

achates_tv_active_leaf "active:spec.VerifierChoiceNew#allocCtor49(I)I:0" ["spec.VcNew49#<init>()V", "spec.VerifierChoiceNew#allocCtor49(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") "spec.VcNew49#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcNew49#<init>()V") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I" (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I" (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") "spec.VcNew49#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor49(I)I:0") "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_words _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I" "spec.VcNew51#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I" "spec.VerifierChoiceNew#allocCtor51(I)I" "spec.VcNew51#<init>()V"

achates_tv_active_leaf "active:spec.VerifierChoiceNew#allocCtor51(I)I:0" ["spec.VcNew51#<init>()V", "spec.VerifierChoiceNew#allocCtor51(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") "spec.VcNew51#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcNew51#<init>()V") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I" (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I" (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") "spec.VcNew51#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceNew#allocCtor51(I)I:0") "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_words _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.VcNew49"

achates_tv_subclass_index _root_.Ir.doc "spec.VcNew49"

achates_tv_class_node_index _root_.Ir.doc "spec.VcNew49"

achates_tv_class_last _root_.Ir.doc "spec.VcNew49"

achates_tv_tree_root _root_.Ir.doc "spec.VcNew49"

achates_tv_class_fields _root_.Ir.doc "spec.VcNew49"

achates_tv_class_names _root_.Ir.doc "spec.VcNew49"

achates_tv_class_chain _root_.Ir.doc "spec.VcNew51"

achates_tv_subclass_index _root_.Ir.doc "spec.VcNew51"

achates_tv_class_node_index _root_.Ir.doc "spec.VcNew51"

achates_tv_class_last _root_.Ir.doc "spec.VcNew51"

achates_tv_tree_root _root_.Ir.doc "spec.VcNew51"

achates_tv_class_fields _root_.Ir.doc "spec.VcNew51"

achates_tv_class_names _root_.Ir.doc "spec.VcNew51"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.VcNew49"

achates_tv_variant_parent_index _root_.Ir.doc "spec.VcNew51"

achates_tv_variant_selected _root_.Ir.doc "spec.VcNew49"

achates_tv_variant_selected _root_.Ir.doc "spec.VcNew51"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.VcNew49"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.VcNew49"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.VcNew51"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.VcNew51"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.VcNew49"

achates_tv_value_fields _root_.Ir.doc "spec.VcNew51"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew49"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew51"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.VcNew49#<init>()V" _root_.spec.VcNew49.new

achates_tv_scalar_entry _root_.Ir.doc "spec.VcNew51#<init>()V" _root_.spec.VcNew51.new

achates_tv_scalar_entry _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I" _root_.spec.VerifierChoiceNew.allocCtor49

achates_tv_scalar_entry _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I" _root_.spec.VerifierChoiceNew.allocCtor51

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew49#<init>()V" _root_.spec.VcNew49.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew49#<init>()V" _root_.spec.VcNew49.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VcNew49#<init>()V"
-- tv-kinds: constructor,stmt.return,type.V,type.cls
-- tv-covered: yes
theorem spec.VcNew49.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcNew49#<init>()V" _root_.spec.VcNew49.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew51#<init>()V" _root_.spec.VcNew51.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcNew51#<init>()V" _root_.spec.VcNew51.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VcNew51#<init>()V"
-- tv-kinds: constructor,stmt.return,type.V,type.cls
-- tv-covered: yes
theorem spec.VcNew51.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcNew51#<init>()V" _root_.spec.VcNew51.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceNew#allocCtor49(I)I" _root_.spec.VerifierChoiceNew.allocCtor49 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceNew#allocCtor49(I)I" _root_.spec.VerifierChoiceNew.allocCtor49 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VerifierChoiceNew#allocCtor49(I)I"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.VerifierChoiceNew.allocCtor49.tv : _root_.Sem.tv _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor49(I)I" _root_.spec.VerifierChoiceNew.allocCtor49 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceNew#allocCtor51(I)I" _root_.spec.VerifierChoiceNew.allocCtor51 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceNew#allocCtor51(I)I" _root_.spec.VerifierChoiceNew.allocCtor51 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VerifierChoiceNew#allocCtor51(I)I"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.VerifierChoiceNew.allocCtor51.tv : _root_.Sem.tv _root_.Ir.doc "spec.VerifierChoiceNew#allocCtor51(I)I" _root_.spec.VerifierChoiceNew.allocCtor51 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
