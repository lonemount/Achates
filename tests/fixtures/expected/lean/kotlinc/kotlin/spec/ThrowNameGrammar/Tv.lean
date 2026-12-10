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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.$Dollar_Err"

achates_tv_class_position _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_word_vertex _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Holder$In"

achates_tv_class_position _root_.Ir.doc "spec.Holder$In"

achates_tv_word_vertex _root_.Ir.doc "spec.Holder$In"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec._Under"

achates_tv_class_position _root_.Ir.doc "spec._Under"

achates_tv_word_vertex _root_.Ir.doc "spec._Under"

achates_tv_word_class_closed _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_word_class_closed _root_.Ir.doc "spec.Holder$In"

achates_tv_word_class_closed _root_.Ir.doc "spec._Under"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarKt#conditional(I)I:0" ["spec.ThrowNameGrammarKt#conditional(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0") "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0") "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#conditional(I)I:0") "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarKt#dollar(I)I:0" ["spec.ThrowNameGrammarKt#dollar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0") "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0") "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#dollar(I)I:0") "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarKt#nested(I)I:0" ["spec.ThrowNameGrammarKt#nested(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0") "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0") "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#nested(I)I:0") "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarKt#underscore(I)I:0" ["spec.ThrowNameGrammarKt#underscore(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0") "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0") "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarKt#underscore(I)I:0") "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.RuntimeException"

achates_tv_class_position _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_last _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_subclass_index _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_class_node_index _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_class_last _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_tree_root _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_class_fields _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalStateException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "spec.Holder$In"

achates_tv_subclass_index _root_.Ir.doc "spec.Holder$In"

achates_tv_class_node_index _root_.Ir.doc "spec.Holder$In"

achates_tv_class_last _root_.Ir.doc "spec.Holder$In"

achates_tv_tree_root _root_.Ir.doc "spec.Holder$In"

achates_tv_class_fields _root_.Ir.doc "spec.Holder$In"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalArgumentException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_chain _root_.Ir.doc "spec._Under"

achates_tv_subclass_index _root_.Ir.doc "spec._Under"

achates_tv_class_node_index _root_.Ir.doc "spec._Under"

achates_tv_class_last _root_.Ir.doc "spec._Under"

achates_tv_tree_root _root_.Ir.doc "spec._Under"

achates_tv_class_fields _root_.Ir.doc "spec._Under"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_variant_parent_index _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Holder$In"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_variant_parent_index _root_.Ir.doc "spec._Under"

achates_tv_variant_selected _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_variant_selected _root_.Ir.doc "spec.Holder$In"

achates_tv_variant_selected _root_.Ir.doc "spec._Under"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.$Dollar_Err"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.$Dollar_Err"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Holder$In"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Holder$In"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec._Under"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec._Under"

achates_tv_exception _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_exception _root_.Ir.doc "spec.$Dollar_Err"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_exception _root_.Ir.doc "spec.Holder$In"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_exception _root_.Ir.doc "spec._Under"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I" _root_.spec.ThrowNameGrammarKt.conditional

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I" _root_.spec.ThrowNameGrammarKt.dollar

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I" _root_.spec.ThrowNameGrammarKt.nested

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I" _root_.spec.ThrowNameGrammarKt.underscore

-- tv-method: "spec.ThrowNameGrammarKt#conditional(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarKt.conditional.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarKt#conditional(I)I" _root_.spec.ThrowNameGrammarKt.conditional [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowNameGrammarKt#dollar(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarKt.dollar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarKt#dollar(I)I" _root_.spec.ThrowNameGrammarKt.dollar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowNameGrammarKt#nested(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarKt.nested.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarKt#nested(I)I" _root_.spec.ThrowNameGrammarKt.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowNameGrammarKt#underscore(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarKt.underscore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarKt#underscore(I)I" _root_.spec.ThrowNameGrammarKt.underscore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
