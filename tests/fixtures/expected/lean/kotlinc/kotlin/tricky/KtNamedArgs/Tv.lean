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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" "tricky.KtNamedArgsKt#namedEvalOrder([I)I" "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" "tricky.KtNamedArgsKt#namedEvalOrder([I)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0" ["tricky.KtNamedArgsKt#namedEvalOrder([I)I", "tricky.KtNamedArgsKt#tick([II)I", "tricky.KtNamedArgsKt#weigh(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrder([I)I:0") "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0" ["tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I", "tricky.KtNamedArgsKt#tick([II)I", "tricky.KtNamedArgsKt#weigh(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I:0") "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_activation_edge _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J" "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_activation_reach _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J" "tricky.KtNamedArgsKt#namedLong(JI)J" "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#namedLong(JI)J:0" ["tricky.KtNamedArgsKt#namedLong(JI)J", "tricky.KtNamedArgsKt#scale(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedLong(JI)J:0") "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I" "tricky.KtNamedArgsKt#namedMixed(III)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#namedMixed(III)I:0" ["tricky.KtNamedArgsKt#namedMixed(III)I", "tricky.KtNamedArgsKt#weigh(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedMixed(III)I:0") "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I" "tricky.KtNamedArgsKt#namedReorder(III)I" "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#namedReorder(III)I:0" ["tricky.KtNamedArgsKt#namedReorder(III)I", "tricky.KtNamedArgsKt#weigh(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#namedReorder(III)I:0") "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#scale(JI)J:0" ["tricky.KtNamedArgsKt#scale(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0") "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J" (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J" (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0") "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#scale(JI)J:0") "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#tick([II)I:0" ["tricky.KtNamedArgsKt#tick([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#tick([II)I:0") "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_active_leaf "active:tricky.KtNamedArgsKt#weigh(III)I:0" ["tricky.KtNamedArgsKt#weigh(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I" (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtNamedArgsKt#weigh(III)I:0") "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_words _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrder

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrderSecond

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J" _root_.tricky.KtNamedArgsKt.namedLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I" _root_.tricky.KtNamedArgsKt.namedMixed

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I" _root_.tricky.KtNamedArgsKt.namedReorder

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J" _root_.tricky.KtNamedArgsKt.scale

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I" _root_.tricky.KtNamedArgsKt.tick

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I" _root_.tricky.KtNamedArgsKt.weigh

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#tick([II)I" _root_.tricky.KtNamedArgsKt.tick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#tick([II)I" _root_.tricky.KtNamedArgsKt.tick _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtNamedArgsKt#tick([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.tick.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#tick([II)I" _root_.tricky.KtNamedArgsKt.tick [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtNamedArgsKt#weigh(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.weigh.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#weigh(III)I" _root_.tricky.KtNamedArgsKt.weigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedEvalOrder([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrder _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedEvalOrder([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrder _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtNamedArgsKt#namedEvalOrder([I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.namedEvalOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrder([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrder [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrderSecond _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrderSecond _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.namedEvalOrderSecond.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I" _root_.tricky.KtNamedArgsKt.namedEvalOrderSecond [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtNamedArgsKt#scale(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.scale.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#scale(JI)J" _root_.tricky.KtNamedArgsKt.scale [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtNamedArgsKt#namedLong(JI)J"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.namedLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#namedLong(JI)J" _root_.tricky.KtNamedArgsKt.namedLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtNamedArgsKt#namedMixed(III)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.namedMixed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#namedMixed(III)I" _root_.tricky.KtNamedArgsKt.namedMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtNamedArgsKt#namedReorder(III)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtNamedArgsKt.namedReorder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtNamedArgsKt#namedReorder(III)I" _root_.tricky.KtNamedArgsKt.namedReorder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
