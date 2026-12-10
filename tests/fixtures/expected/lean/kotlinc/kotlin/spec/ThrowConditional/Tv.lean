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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#add(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#addChecked(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowConditionalKt#divide(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowConditionalKt#scan([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Counter"

achates_tv_class_position _root_.Ir.doc "spec.Counter"

achates_tv_word_vertex _root_.Ir.doc "spec.Counter"

achates_tv_word_class_closed _root_.Ir.doc "spec.Counter"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#add(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#addChecked(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#divide(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#scan([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_active_leaf "active:spec.Counter#add(I)V:0" ["spec.Counter#add(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#add(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#add(I)V:0") "spec.Counter#add(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#add(I)V") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#add(I)V" (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#add(I)V" (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") "spec.Counter#add(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") "spec.Counter#add(I)V"

achates_tv_words _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#addChecked(I)I"

achates_tv_active_leaf "active:spec.Counter#addChecked(I)I:0" ["spec.Counter#addChecked(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#addChecked(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#addChecked(I)I:0") "spec.Counter#addChecked(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#addChecked(I)I") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#addChecked(I)I" (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#addChecked(I)I" (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#addChecked(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#addChecked(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Counter#addChecked(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0") "spec.Counter#addChecked(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addChecked(I)I:0") "spec.Counter#addChecked(I)I"

achates_tv_words _root_.Ir.doc "spec.Counter#addChecked(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_active_leaf "active:spec.ThrowConditionalKt#checkedStore([III)I:0" ["spec.ThrowConditionalKt#checkedStore([III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0") "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I" (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I" (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0") "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#checkedStore([III)I:0") "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_words _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_active_leaf "active:spec.ThrowConditionalKt#clamp(III)I:0" ["spec.ThrowConditionalKt#clamp(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0") "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I" (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I" (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0") "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#clamp(III)I:0") "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_words _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I"

achates_tv_active_leaf "active:spec.ThrowConditionalKt#divide(II)I:0" ["spec.ThrowConditionalKt#divide(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0") "spec.ThrowConditionalKt#divide(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I" (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I" (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0") "spec.ThrowConditionalKt#divide(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#divide(II)I:0") "spec.ThrowConditionalKt#divide(II)I"

achates_tv_words _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V"

achates_tv_active_leaf "active:spec.ThrowConditionalKt#scan([I)V:0" ["spec.ThrowConditionalKt#scan([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0") "spec.ThrowConditionalKt#scan([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V" (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V" (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V"

achates_tv_route_record _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0") "spec.ThrowConditionalKt#scan([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowConditionalKt#scan([I)V:0") "spec.ThrowConditionalKt#scan([I)V"

achates_tv_words _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArithmeticException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Counter"

achates_tv_subclass_index _root_.Ir.doc "spec.Counter"

achates_tv_class_node_index _root_.Ir.doc "spec.Counter"

achates_tv_class_last _root_.Ir.doc "spec.Counter"

achates_tv_tree_root _root_.Ir.doc "spec.Counter"

achates_tv_class_fields _root_.Ir.doc "spec.Counter"

achates_tv_class_names _root_.Ir.doc "spec.Counter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Counter"

achates_tv_variant_selected _root_.Ir.doc "spec.Counter"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.UnsupportedOperationException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.UnsupportedOperationException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Counter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Counter"

achates_tv_value_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_value_fields _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_value_fields _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Counter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter"

achates_tv_exception _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_exception _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_exception _root_.Ir.doc "java.lang.UnsupportedOperationException"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ThrowConditionalKt.scan.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ThrowConditionalKt.scan.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ThrowConditionalKt.scan.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#add(I)V" _root_.spec.Counter.add

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#addChecked(I)I" _root_.spec.Counter.addChecked

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I" _root_.spec.ThrowConditionalKt.checkedStore

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I" _root_.spec.ThrowConditionalKt.clamp

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I" _root_.spec.ThrowConditionalKt.divide

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V" _root_.spec.ThrowConditionalKt.scan

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#add(I)V" _root_.spec.Counter.add _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#add(I)V" _root_.spec.Counter.add _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#add(I)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,stmt.throw,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Counter.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#add(I)V" _root_.spec.Counter.add [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#addChecked(I)I" _root_.spec.Counter.addChecked _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#addChecked(I)I" _root_.spec.Counter.addChecked _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#addChecked(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,stmt.throw,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Counter.addChecked.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#addChecked(I)I" _root_.spec.Counter.addChecked [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#checkedStore([III)I" _root_.spec.ThrowConditionalKt.checkedStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#checkedStore([III)I" _root_.spec.ThrowConditionalKt.checkedStore _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ThrowConditionalKt#checkedStore([III)I"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,stmt.throw,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ThrowConditionalKt.checkedStore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowConditionalKt#checkedStore([III)I" _root_.spec.ThrowConditionalKt.checkedStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowConditionalKt#clamp(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpgt,op.icmple,op.icmplt,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowConditionalKt.clamp.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowConditionalKt#clamp(III)I" _root_.spec.ThrowConditionalKt.clamp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowConditionalKt#divide(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.idiv,place.local,stmt.check.divisor,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowConditionalKt.divide.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowConditionalKt#divide(II)I" _root_.spec.ThrowConditionalKt.divide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#scan([I)V" _root_.spec.ThrowConditionalKt.scan _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowConditionalKt#scan([I)V" _root_.spec.ThrowConditionalKt.scan _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ThrowConditionalKt#scan([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.throw,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.ThrowConditionalKt.scan.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowConditionalKt#scan([I)V" _root_.spec.ThrowConditionalKt.scan [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
