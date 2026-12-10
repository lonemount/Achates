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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ExnMembers#def()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ExnMembers#make()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ExnMembers#thrown()V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.ExnMembers"

achates_tv_class_position _root_.Ir.doc "review.ExnMembers"

achates_tv_word_vertex _root_.Ir.doc "review.ExnMembers"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.ExnMembers$Def"

achates_tv_class_position _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_word_vertex _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_word_class_closed _root_.Ir.doc "review.ExnMembers"

achates_tv_word_class_closed _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ExnMembers#def()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ExnMembers#make()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ExnMembers#thrown()V"

achates_tv_activation_root _root_.Ir.doc "review.ExnMembers#def()V"

achates_tv_active_leaf "active:review.ExnMembers#def()V:0" ["review.ExnMembers#def()V"]

achates_tv_order_key (achates_tv_active% "active:review.ExnMembers#def()V:0") 0

achates_tv_order (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ExnMembers#def()V:0") "review.ExnMembers#def()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ExnMembers#def()V") (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#def()V:0") (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_activation_included _root_.Ir.doc "review.ExnMembers#def()V" (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ExnMembers#def()V" (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_reads _root_.Ir.doc "review.ExnMembers#def()V"

achates_tv_empty_reads _root_.Ir.doc "review.ExnMembers#def()V"

achates_tv_route_record _root_.Ir.doc "review.ExnMembers#def()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#def()V:0") "review.ExnMembers#def()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#def()V:0") (achates_tv_active% "active:review.ExnMembers#def()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#def()V:0") "review.ExnMembers#def()V"

achates_tv_words _root_.Ir.doc "review.ExnMembers#def()V"

achates_tv_activation_root _root_.Ir.doc "review.ExnMembers#make()I"

achates_tv_active_leaf "active:review.ExnMembers#make()I:0" ["review.ExnMembers#make()I"]

achates_tv_order_key (achates_tv_active% "active:review.ExnMembers#make()I:0") 0

achates_tv_order (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ExnMembers#make()I:0") "review.ExnMembers#make()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ExnMembers#make()I") (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#make()I:0") (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_activation_included _root_.Ir.doc "review.ExnMembers#make()I" (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ExnMembers#make()I" (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_reads _root_.Ir.doc "review.ExnMembers#make()I"

achates_tv_empty_reads _root_.Ir.doc "review.ExnMembers#make()I"

achates_tv_route_record _root_.Ir.doc "review.ExnMembers#make()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#make()I:0") "review.ExnMembers#make()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#make()I:0") (achates_tv_active% "active:review.ExnMembers#make()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#make()I:0") "review.ExnMembers#make()I"

achates_tv_words _root_.Ir.doc "review.ExnMembers#make()I"

achates_tv_activation_root _root_.Ir.doc "review.ExnMembers#thrown()V"

achates_tv_active_leaf "active:review.ExnMembers#thrown()V:0" ["review.ExnMembers#thrown()V"]

achates_tv_order_key (achates_tv_active% "active:review.ExnMembers#thrown()V:0") 0

achates_tv_order (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ExnMembers#thrown()V:0") "review.ExnMembers#thrown()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ExnMembers#thrown()V") (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#thrown()V:0") (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_activation_included _root_.Ir.doc "review.ExnMembers#thrown()V" (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ExnMembers#thrown()V" (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_reads _root_.Ir.doc "review.ExnMembers#thrown()V"

achates_tv_empty_reads _root_.Ir.doc "review.ExnMembers#thrown()V"

achates_tv_route_record _root_.Ir.doc "review.ExnMembers#thrown()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#thrown()V:0") "review.ExnMembers#thrown()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#thrown()V:0") (achates_tv_active% "active:review.ExnMembers#thrown()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ExnMembers#thrown()V:0") "review.ExnMembers#thrown()V"

achates_tv_words _root_.Ir.doc "review.ExnMembers#thrown()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.RuntimeException"

achates_tv_class_position _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_last _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "review.ExnMembers"

achates_tv_subclass_index _root_.Ir.doc "review.ExnMembers"

achates_tv_class_node_index _root_.Ir.doc "review.ExnMembers"

achates_tv_class_last _root_.Ir.doc "review.ExnMembers"

achates_tv_tree_root _root_.Ir.doc "review.ExnMembers"

achates_tv_class_fields _root_.Ir.doc "review.ExnMembers"

achates_tv_class_chain _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_subclass_index _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_class_node_index _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_class_last _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_tree_root _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_class_fields _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_variant_parent_index _root_.Ir.doc "review.ExnMembers"

achates_tv_variant_parent_index _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_variant_selected _root_.Ir.doc "review.ExnMembers"

achates_tv_variant_selected _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.ExnMembers"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.ExnMembers"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.ExnMembers$Def"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.ExnMembers$Def"

achates_tv_exception _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_exception _root_.Ir.doc "review.ExnMembers"

achates_tv_exception _root_.Ir.doc "review.ExnMembers$Def"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.ExnMembers#def()V" _root_.review.ExnMembers.«def»

achates_tv_scalar_entry _root_.Ir.doc "review.ExnMembers#make()I" _root_.review.ExnMembers.make

achates_tv_scalar_entry _root_.Ir.doc "review.ExnMembers#thrown()V" _root_.review.ExnMembers.thrown

-- tv-method: "review.ExnMembers#def()V"
-- tv-kinds: stmt.throw,type.V
-- tv-covered: yes
theorem review.ExnMembers.«def».tv : _root_.Sem.tv _root_.Ir.doc "review.ExnMembers#def()V" _root_.review.ExnMembers.«def» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.ExnMembers#make()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem review.ExnMembers.make.tv : _root_.Sem.tv _root_.Ir.doc "review.ExnMembers#make()I" _root_.review.ExnMembers.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.ExnMembers#thrown()V"
-- tv-kinds: stmt.throw,type.V
-- tv-covered: yes
theorem review.ExnMembers.thrown.tv : _root_.Sem.tv _root_.Ir.doc "review.ExnMembers#thrown()V" _root_.review.ExnMembers.thrown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
