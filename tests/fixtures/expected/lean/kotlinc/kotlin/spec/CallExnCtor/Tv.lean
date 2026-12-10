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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallExnCtorKt#conditional(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallExnCtorKt#dropped(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallExnCtorKt#noArg(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallExnCtorKt#conditional(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallExnCtorKt#dropped(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallExnCtorKt#noArg(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_active_leaf "active:spec.CallExnCtorKt#bothForms(I)I:0" ["spec.CallExnCtorKt#bothForms(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0") "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0") "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#bothForms(I)I:0") "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_words _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I"

achates_tv_active_leaf "active:spec.CallExnCtorKt#conditional(I)I:0" ["spec.CallExnCtorKt#conditional(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0") "spec.CallExnCtorKt#conditional(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0") "spec.CallExnCtorKt#conditional(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#conditional(I)I:0") "spec.CallExnCtorKt#conditional(I)I"

achates_tv_words _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I"

achates_tv_active_leaf "active:spec.CallExnCtorKt#dropped(I)I:0" ["spec.CallExnCtorKt#dropped(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0") "spec.CallExnCtorKt#dropped(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0") "spec.CallExnCtorKt#dropped(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#dropped(I)I:0") "spec.CallExnCtorKt#dropped(I)I"

achates_tv_words _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_active_leaf "active:spec.CallExnCtorKt#msgOnly(I)I:0" ["spec.CallExnCtorKt#msgOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0") "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0") "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#msgOnly(I)I:0") "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I"

achates_tv_active_leaf "active:spec.CallExnCtorKt#noArg(I)I:0" ["spec.CallExnCtorKt#noArg(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0") "spec.CallExnCtorKt#noArg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I" (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0") "spec.CallExnCtorKt#noArg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallExnCtorKt#noArg(I)I:0") "spec.CallExnCtorKt#noArg(I)I"

achates_tv_words _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArithmeticException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalArgumentException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalStateException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.UnsupportedOperationException"

achates_tv_class_position _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_chain _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_last _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_tree_root _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_fields _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.UnsupportedOperationException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.UnsupportedOperationException"

achates_tv_exception _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_exception _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I" _root_.spec.CallExnCtorKt.bothForms

achates_tv_scalar_entry _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I" _root_.spec.CallExnCtorKt.conditional

achates_tv_scalar_entry _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I" _root_.spec.CallExnCtorKt.dropped

achates_tv_scalar_entry _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I" _root_.spec.CallExnCtorKt.msgOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I" _root_.spec.CallExnCtorKt.noArg

-- tv-method: "spec.CallExnCtorKt#bothForms(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,op.icmpne,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.CallExnCtorKt.bothForms.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallExnCtorKt#bothForms(I)I" _root_.spec.CallExnCtorKt.bothForms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallExnCtorKt#conditional(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.CallExnCtorKt.conditional.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallExnCtorKt#conditional(I)I" _root_.spec.CallExnCtorKt.conditional [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallExnCtorKt#dropped(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallExnCtorKt.dropped.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallExnCtorKt#dropped(I)I" _root_.spec.CallExnCtorKt.dropped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallExnCtorKt#msgOnly(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.CallExnCtorKt.msgOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallExnCtorKt#msgOnly(I)I" _root_.spec.CallExnCtorKt.msgOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallExnCtorKt#noArg(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.idiv,place.local,stmt.check.divisor,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.CallExnCtorKt.noArg.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallExnCtorKt#noArg(I)I" _root_.spec.CallExnCtorKt.noArg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
