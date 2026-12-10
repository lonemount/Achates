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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "pitfall.Box"

achates_tv_class_position _root_.Ir.doc "pitfall.Box"

achates_tv_word_vertex _root_.Ir.doc "pitfall.Box"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "pitfall.Pt"

achates_tv_class_position _root_.Ir.doc "pitfall.Pt"

achates_tv_word_vertex _root_.Ir.doc "pitfall.Pt"

achates_tv_word_class_closed _root_.Ir.doc "pitfall.Box"

achates_tv_word_class_closed _root_.Ir.doc "pitfall.Pt"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0" ["pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0") "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0") "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I:0") "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0" ["pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0") "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0") "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I:0") "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0" ["pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0") "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0") "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I:0") "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0" ["pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0") "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0") "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I:0") "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0" ["pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0") "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I" (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0") "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I:0") "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "pitfall.Box"

achates_tv_subclass_index _root_.Ir.doc "pitfall.Box"

achates_tv_class_node_index _root_.Ir.doc "pitfall.Box"

achates_tv_class_last _root_.Ir.doc "pitfall.Box"

achates_tv_tree_root _root_.Ir.doc "pitfall.Box"

achates_tv_class_fields _root_.Ir.doc "pitfall.Box"

achates_tv_class_names _root_.Ir.doc "pitfall.Box"

achates_tv_class_chain _root_.Ir.doc "pitfall.Pt"

achates_tv_subclass_index _root_.Ir.doc "pitfall.Pt"

achates_tv_class_node_index _root_.Ir.doc "pitfall.Pt"

achates_tv_class_last _root_.Ir.doc "pitfall.Pt"

achates_tv_tree_root _root_.Ir.doc "pitfall.Pt"

achates_tv_class_fields _root_.Ir.doc "pitfall.Pt"

achates_tv_class_names _root_.Ir.doc "pitfall.Pt"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "pitfall.Box"

achates_tv_variant_parent_index _root_.Ir.doc "pitfall.Pt"

achates_tv_variant_selected _root_.Ir.doc "pitfall.Box"

achates_tv_variant_selected _root_.Ir.doc "pitfall.Pt"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "pitfall.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "pitfall.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "pitfall.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "pitfall.Pt"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "pitfall.Box"

achates_tv_value_fields _root_.Ir.doc "pitfall.Pt"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.Box"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.Pt"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.localNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.nullFirstNe

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullLast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I" _root_.pitfall.PitNullFirstObject.pick

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.localNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.localNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFirstObject.localNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstObject#localNull(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.localNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFirstObject.nullFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirst(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullFirst [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.nullFirstNe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.nullFirstNe _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFirstObject.nullFirstNe.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstObject#nullFirstNe(Lpitfall/Box;)I" _root_.pitfall.PitNullFirstObject.nullFirstNe [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullLast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullLast _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFirstObject.nullLast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstObject#nullLast(Lpitfall/Pt;)I" _root_.pitfall.PitNullFirstObject.nullLast [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I" _root_.pitfall.PitNullFirstObject.pick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I" _root_.pitfall.PitNullFirstObject.pick _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I"
-- tv-kinds: cond.nullcmp,expr.load,op.notnull,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem pitfall.PitNullFirstObject.pick.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstObject#pick(Lpitfall/Box;I)I" _root_.pitfall.PitNullFirstObject.pick [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
