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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" "java.lang.Math#abs(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0" ["java.lang.Math#abs(I)I", "tricky.AlgoGcdEdgeKt#gcdAbs(II)I", "tricky.AlgoGcdEdgeKt#gcdIter(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdAbs(II)I:0") "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0" ["tricky.AlgoGcdEdgeKt#gcdIter(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIter(II)I:0") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0" ["tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0") "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0") "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J:0") "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0" ["tricky.AlgoGcdEdgeKt#gcdRec(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0") "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0") "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRec(II)I:0") "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0" ["tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0") "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0") "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J:0") "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" "tricky.AlgoGcdEdgeKt#gcdSame(II)I" "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" "tricky.AlgoGcdEdgeKt#gcdSame(II)I" "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0" ["tricky.AlgoGcdEdgeKt#gcdIter(II)I", "tricky.AlgoGcdEdgeKt#gcdRec(II)I", "tricky.AlgoGcdEdgeKt#gcdSame(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") "tricky.AlgoGcdEdgeKt#gcdIter(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") "tricky.AlgoGcdEdgeKt#gcdRec(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdEdgeKt#gcdSame(II)I:0") "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdIter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoGcdEdgeKt.gcdIter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdIter.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdIterLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoGcdEdgeKt.gcdIterLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdIterLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdRec "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoGcdEdgeKt.gcdRec
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdRec
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdRecLong "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoGcdEdgeKt.gcdRecLong
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoGcdEdgeKt.gcdRecLong

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.tricky.AlgoGcdEdgeKt.gcdRec "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.tricky.AlgoGcdEdgeKt.gcdRecLong "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdAbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdIter

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J" _root_.tricky.AlgoGcdEdgeKt.gcdIterLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdRec

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J" _root_.tricky.AlgoGcdEdgeKt.gcdRecLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdSame

-- tv-method: "tricky.AlgoGcdEdgeKt#gcdIter(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdEdgeKt.gcdIter.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIter(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdIter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdAbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdAbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoGcdEdgeKt#gcdAbs(II)I"
-- tv-kinds: call.jdk,call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdEdgeKt.gcdAbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdAbs(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdAbs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoGcdEdgeKt.gcdIterLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J" _root_.tricky.AlgoGcdEdgeKt.gcdIterLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdEdgeKt#gcdRec(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdEdgeKt.gcdRec.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRec(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdRec [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoGcdEdgeKt.gcdRecLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J" _root_.tricky.AlgoGcdEdgeKt.gcdRecLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdEdgeKt#gcdSame(II)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdEdgeKt.gcdSame.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoGcdEdgeKt#gcdSame(II)I" _root_.tricky.AlgoGcdEdgeKt.gcdSame [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
