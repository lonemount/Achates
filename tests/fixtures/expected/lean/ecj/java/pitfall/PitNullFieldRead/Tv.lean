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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "pitfall.Holder"

achates_tv_class_position _root_.Ir.doc "pitfall.Holder"

achates_tv_word_vertex _root_.Ir.doc "pitfall.Holder"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "pitfall.Late"

achates_tv_class_position _root_.Ir.doc "pitfall.Late"

achates_tv_word_vertex _root_.Ir.doc "pitfall.Late"

achates_tv_word_class_closed _root_.Ir.doc "pitfall.Holder"

achates_tv_word_class_closed _root_.Ir.doc "pitfall.Late"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_active_leaf "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0" ["pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_active_leaf "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0" ["pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_active_leaf "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0" ["pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_active_leaf "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0" ["pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I" (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I:0") "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "pitfall.Holder"

achates_tv_subclass_index _root_.Ir.doc "pitfall.Holder"

achates_tv_class_node_index _root_.Ir.doc "pitfall.Holder"

achates_tv_class_last _root_.Ir.doc "pitfall.Holder"

achates_tv_tree_root _root_.Ir.doc "pitfall.Holder"

achates_tv_class_fields _root_.Ir.doc "pitfall.Holder"

achates_tv_class_names _root_.Ir.doc "pitfall.Holder"

achates_tv_class_chain _root_.Ir.doc "pitfall.Late"

achates_tv_subclass_index _root_.Ir.doc "pitfall.Late"

achates_tv_class_node_index _root_.Ir.doc "pitfall.Late"

achates_tv_class_last _root_.Ir.doc "pitfall.Late"

achates_tv_tree_root _root_.Ir.doc "pitfall.Late"

achates_tv_class_fields _root_.Ir.doc "pitfall.Late"

achates_tv_class_names _root_.Ir.doc "pitfall.Late"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "pitfall.Holder"

achates_tv_variant_parent_index _root_.Ir.doc "pitfall.Late"

achates_tv_variant_selected _root_.Ir.doc "pitfall.Holder"

achates_tv_variant_selected _root_.Ir.doc "pitfall.Late"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "pitfall.Holder"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "pitfall.Holder"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "pitfall.Late"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "pitfall.Late"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "pitfall.Holder"

achates_tv_value_fields _root_.Ir.doc "pitfall.Late"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.Holder"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.first

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.guarded

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lazy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lengthOrZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.first _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.first _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFieldRead.first.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.first [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.guarded _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.guarded _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFieldRead.guarded.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.guarded [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lazy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lazy _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,expr.newarray,op.isnull,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem pitfall.PitNullFieldRead.lazy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lazy [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lengthOrZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lengthOrZero _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.notnull,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFieldRead.lengthOrZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I" _root_.pitfall.PitNullFieldRead.lengthOrZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
