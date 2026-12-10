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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.$Err_"

achates_tv_class_position _root_.Ir.doc "spec.$Err_"

achates_tv_word_vertex _root_.Ir.doc "spec.$Err_"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Outer$Err"

achates_tv_class_position _root_.Ir.doc "spec.Outer$Err"

achates_tv_word_vertex _root_.Ir.doc "spec.Outer$Err"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec._Err"

achates_tv_class_position _root_.Ir.doc "spec._Err"

achates_tv_word_vertex _root_.Ir.doc "spec._Err"

achates_tv_word_class_closed _root_.Ir.doc "spec.$Err_"

achates_tv_word_class_closed _root_.Ir.doc "spec.Outer$Err"

achates_tv_word_class_closed _root_.Ir.doc "spec._Err"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0" ["spec.ThrowNameGrammarRaw#throwCond(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0") "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0") "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwCond(I)I:0") "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0" ["spec.ThrowNameGrammarRaw#throwDollar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0") "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0") "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwDollar(I)I:0") "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0" ["spec.ThrowNameGrammarRaw#throwNested(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0") "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0") "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwNested(I)I:0") "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_active_leaf "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0" ["spec.ThrowNameGrammarRaw#throwUnderscore(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0") "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I" (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0") "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowNameGrammarRaw#throwUnderscore(I)I:0") "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.RuntimeException"

achates_tv_class_position _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_last _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "spec.$Err_"

achates_tv_subclass_index _root_.Ir.doc "spec.$Err_"

achates_tv_class_node_index _root_.Ir.doc "spec.$Err_"

achates_tv_class_last _root_.Ir.doc "spec.$Err_"

achates_tv_tree_root _root_.Ir.doc "spec.$Err_"

achates_tv_class_fields _root_.Ir.doc "spec.$Err_"

achates_tv_class_chain _root_.Ir.doc "spec.Outer$Err"

achates_tv_subclass_index _root_.Ir.doc "spec.Outer$Err"

achates_tv_class_node_index _root_.Ir.doc "spec.Outer$Err"

achates_tv_class_last _root_.Ir.doc "spec.Outer$Err"

achates_tv_tree_root _root_.Ir.doc "spec.Outer$Err"

achates_tv_class_fields _root_.Ir.doc "spec.Outer$Err"

achates_tv_class_chain _root_.Ir.doc "spec._Err"

achates_tv_subclass_index _root_.Ir.doc "spec._Err"

achates_tv_class_node_index _root_.Ir.doc "spec._Err"

achates_tv_class_last _root_.Ir.doc "spec._Err"

achates_tv_tree_root _root_.Ir.doc "spec._Err"

achates_tv_class_fields _root_.Ir.doc "spec._Err"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_variant_parent_index _root_.Ir.doc "spec.$Err_"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Outer$Err"

achates_tv_variant_parent_index _root_.Ir.doc "spec._Err"

achates_tv_variant_selected _root_.Ir.doc "spec.$Err_"

achates_tv_variant_selected _root_.Ir.doc "spec.Outer$Err"

achates_tv_variant_selected _root_.Ir.doc "spec._Err"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.$Err_"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.$Err_"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Outer$Err"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Outer$Err"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec._Err"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec._Err"

achates_tv_exception _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_exception _root_.Ir.doc "spec.$Err_"

achates_tv_exception _root_.Ir.doc "spec.Outer$Err"

achates_tv_exception _root_.Ir.doc "spec._Err"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I" _root_.spec.ThrowNameGrammarRaw.throwCond

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I" _root_.spec.ThrowNameGrammarRaw.throwDollar

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I" _root_.spec.ThrowNameGrammarRaw.throwNested

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I" _root_.spec.ThrowNameGrammarRaw.throwUnderscore

-- tv-method: "spec.ThrowNameGrammarRaw#throwCond(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarRaw.throwCond.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwCond(I)I" _root_.spec.ThrowNameGrammarRaw.throwCond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowNameGrammarRaw#throwDollar(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarRaw.throwDollar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwDollar(I)I" _root_.spec.ThrowNameGrammarRaw.throwDollar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowNameGrammarRaw#throwNested(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarRaw.throwNested.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwNested(I)I" _root_.spec.ThrowNameGrammarRaw.throwNested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowNameGrammarRaw#throwUnderscore(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowNameGrammarRaw.throwUnderscore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowNameGrammarRaw#throwUnderscore(I)I" _root_.spec.ThrowNameGrammarRaw.throwUnderscore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
