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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtElvisKt#firstOr([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtElvisKt#lenOr([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtElvisKt#sumOr([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtElvisKt#writeOr([III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Cell"

achates_tv_class_position _root_.Ir.doc "tricky.Cell"

achates_tv_word_vertex _root_.Ir.doc "tricky.Cell"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Cell"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#firstOr([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#lenOr([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#sumOr([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#writeOr([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_active_leaf "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0" ["tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0") "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I" (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I" (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0") "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I:0") "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_words _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I"

achates_tv_active_leaf "active:tricky.KtElvisKt#firstOr([II)I:0" ["tricky.KtElvisKt#firstOr([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0") "tricky.KtElvisKt#firstOr([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I" (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I" (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0") "tricky.KtElvisKt#firstOr([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#firstOr([II)I:0") "tricky.KtElvisKt#firstOr([II)I"

achates_tv_words _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_active_leaf "active:tricky.KtElvisKt#lenChain([I[I)I:0" ["tricky.KtElvisKt#lenChain([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0") "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I" (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I" (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0") "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenChain([I[I)I:0") "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_words _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I"

achates_tv_active_leaf "active:tricky.KtElvisKt#lenOr([II)I:0" ["tricky.KtElvisKt#lenOr([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0") "tricky.KtElvisKt#lenOr([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I" (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I" (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0") "tricky.KtElvisKt#lenOr([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#lenOr([II)I:0") "tricky.KtElvisKt#lenOr([II)I"

achates_tv_words _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I"

achates_tv_active_leaf "active:tricky.KtElvisKt#sumOr([II)I:0" ["tricky.KtElvisKt#sumOr([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0") "tricky.KtElvisKt#sumOr([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I" (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I" (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0") "tricky.KtElvisKt#sumOr([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#sumOr([II)I:0") "tricky.KtElvisKt#sumOr([II)I"

achates_tv_words _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I"

achates_tv_active_leaf "active:tricky.KtElvisKt#writeOr([III)I:0" ["tricky.KtElvisKt#writeOr([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0") "tricky.KtElvisKt#writeOr([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I" (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I" (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0") "tricky.KtElvisKt#writeOr([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtElvisKt#writeOr([III)I:0") "tricky.KtElvisKt#writeOr([III)I"

achates_tv_words _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "tricky.Cell"

achates_tv_subclass_index _root_.Ir.doc "tricky.Cell"

achates_tv_class_node_index _root_.Ir.doc "tricky.Cell"

achates_tv_class_last _root_.Ir.doc "tricky.Cell"

achates_tv_tree_root _root_.Ir.doc "tricky.Cell"

achates_tv_class_fields _root_.Ir.doc "tricky.Cell"

achates_tv_class_names _root_.Ir.doc "tricky.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Cell"

achates_tv_variant_selected _root_.Ir.doc "tricky.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Cell"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "tricky.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Cell"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtElvisKt.sumOr.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtElvisKt.sumOr.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtElvisKt.sumOr.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I" _root_.tricky.KtElvisKt.cellOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I" _root_.tricky.KtElvisKt.firstOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I" _root_.tricky.KtElvisKt.lenChain

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I" _root_.tricky.KtElvisKt.lenOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I" _root_.tricky.KtElvisKt.sumOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I" _root_.tricky.KtElvisKt.writeOr

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I" _root_.tricky.KtElvisKt.cellOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I" _root_.tricky.KtElvisKt.cellOr _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I"
-- tv-kinds: cond.nullcmp,expr.load,flag.nullable,op.isnull,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtElvisKt.cellOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I" _root_.tricky.KtElvisKt.cellOr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#firstOr([II)I" _root_.tricky.KtElvisKt.firstOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#firstOr([II)I" _root_.tricky.KtElvisKt.firstOr _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtElvisKt#firstOr([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.icmpne,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtElvisKt.firstOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtElvisKt#firstOr([II)I" _root_.tricky.KtElvisKt.firstOr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#lenChain([I[I)I" _root_.tricky.KtElvisKt.lenChain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#lenChain([I[I)I" _root_.tricky.KtElvisKt.lenChain _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtElvisKt#lenChain([I[I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.isnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtElvisKt.lenChain.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtElvisKt#lenChain([I[I)I" _root_.tricky.KtElvisKt.lenChain [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#lenOr([II)I" _root_.tricky.KtElvisKt.lenOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#lenOr([II)I" _root_.tricky.KtElvisKt.lenOr _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtElvisKt#lenOr([II)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.load,flag.nullable,op.isnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtElvisKt.lenOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtElvisKt#lenOr([II)I" _root_.tricky.KtElvisKt.lenOr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#sumOr([II)I" _root_.tricky.KtElvisKt.sumOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#sumOr([II)I" _root_.tricky.KtElvisKt.sumOr _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtElvisKt#sumOr([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,flag.nullable,op.iadd,op.icmpge,op.isnull,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtElvisKt.sumOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtElvisKt#sumOr([II)I" _root_.tricky.KtElvisKt.sumOr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#writeOr([III)I" _root_.tricky.KtElvisKt.writeOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtElvisKt#writeOr([III)I" _root_.tricky.KtElvisKt.writeOr _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtElvisKt#writeOr([III)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,flag.nullable,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.KtElvisKt.writeOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtElvisKt#writeOr([III)I" _root_.tricky.KtElvisKt.writeOr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
