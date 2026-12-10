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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "kotlin.NoWhenBranchMatchedException"

achates_tv_class_position _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_word_vertex _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Box"

achates_tv_class_position _root_.Ir.doc "tricky.Box"

achates_tv_word_vertex _root_.Ir.doc "tricky.Box"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Full"

achates_tv_class_position _root_.Ir.doc "tricky.Full"

achates_tv_word_vertex _root_.Ir.doc "tricky.Full"

achates_tv_word_class_closed _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Box"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Full"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0" ["tricky.KtSealedWhenKt#single(Ltricky/Box;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0") "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I" (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I" (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0") "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#single(Ltricky/Box;)I:0") "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_active_leaf "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0" ["tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0") "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V" (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V" (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0") "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V:0") "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.RuntimeException"

achates_tv_class_position _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_last _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_subclass_index _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_class_node_index _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_class_last _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_tree_root _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_class_fields _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "tricky.Box"

achates_tv_subclass_index _root_.Ir.doc "tricky.Box"

achates_tv_class_node_index _root_.Ir.doc "tricky.Box"

achates_tv_class_last _root_.Ir.doc "tricky.Box"

achates_tv_tree_root _root_.Ir.doc "tricky.Box"

achates_tv_class_fields _root_.Ir.doc "tricky.Box"

achates_tv_class_names _root_.Ir.doc "tricky.Box"

achates_tv_class_chain _root_.Ir.doc "tricky.Full"

achates_tv_subclass_index _root_.Ir.doc "tricky.Full"

achates_tv_class_node_index _root_.Ir.doc "tricky.Full"

achates_tv_class_last _root_.Ir.doc "tricky.Full"

achates_tv_tree_root _root_.Ir.doc "tricky.Full"

achates_tv_class_fields _root_.Ir.doc "tricky.Full"

achates_tv_class_names _root_.Ir.doc "tricky.Full"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "tricky.Full"

achates_tv_permits_begin _root_.Ir.doc "tricky.Box"

achates_tv_permits_visit _root_.Ir.doc "tricky.Box" 0 "tricky.Full"

achates_tv_permits_end _root_.Ir.doc "tricky.Box" 1

achates_tv_permits_finish _root_.Ir.doc "tricky.Box" 0 "tricky.Full"

achates_tv_variants _root_.Ir.doc "tricky.Box"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_variant_parent_index _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Box"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Full"

achates_tv_variant_selected _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_variant_selected _root_.Ir.doc "tricky.Full"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Box"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Box"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "kotlin.NoWhenBranchMatchedException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "kotlin.NoWhenBranchMatchedException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Full"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Full"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "tricky.Full")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "tricky.Box" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "tricky.Box" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Box"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "tricky.Full")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "tricky.Box" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "tricky.Box" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Box"

achates_tv_value_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_value_fields _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "tricky.Box"

achates_tv_value_fields _root_.Ir.doc "tricky.Full"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Box" (achates_tv_variant_values% _root_.Ir.doc "tricky.Box")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Box" (achates_tv_variant_values% _root_.Ir.doc "tricky.Box")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Box" (achates_tv_variant_values% _root_.Ir.doc "tricky.Box")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Full"

achates_tv_exception _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_exception _root_.Ir.doc "kotlin.NoWhenBranchMatchedException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I" _root_.tricky.KtSealedWhenKt.single

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V" _root_.tricky.KtSealedWhenKt.singleStatement

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenKt#single(Ltricky/Box;)I" _root_.tricky.KtSealedWhenKt.single _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenKt#single(Ltricky/Box;)I" _root_.tricky.KtSealedWhenKt.single _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenKt#single(Ltricky/Box;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.throw,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenKt.single.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenKt#single(Ltricky/Box;)I" _root_.tricky.KtSealedWhenKt.single [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V" _root_.tricky.KtSealedWhenKt.singleStatement _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V" _root_.tricky.KtSealedWhenKt.singleStatement _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.elem,place.field,place.local,sealed,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,stmt.throw,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.KtSealedWhenKt.singleStatement.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V" _root_.tricky.KtSealedWhenKt.singleStatement [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
