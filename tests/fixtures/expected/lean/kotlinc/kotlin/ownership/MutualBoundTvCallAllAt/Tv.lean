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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_active_leaf "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0" ["ownership.MutualBoundTvCallAllAtKt#entry(II)I", "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 3

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 4

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 5

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 6

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 7

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 8

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 6 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 8 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 8 4

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 0 8

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 8 8

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") 0 16

achates_tv_order (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#entry(II)I:0") "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_active_leaf "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0" ["ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I", "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 3

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 4

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 5

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 6

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 7

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 6 2

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") 0 8

achates_tv_order (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I:0") "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 5
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 6
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 7
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 6
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 7
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 8
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 5
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 6
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 7
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 7
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7 "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f0 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f1 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f2 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f3 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f4 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f5 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f6 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundTvCallAllAtKt.f7 "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.ownership.MutualBoundTvCallAllAtKt.f0 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.ownership.MutualBoundTvCallAllAtKt.f1 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.ownership.MutualBoundTvCallAllAtKt.f2 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.ownership.MutualBoundTvCallAllAtKt.f3 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method5") _root_.ownership.MutualBoundTvCallAllAtKt.f4 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method6") _root_.ownership.MutualBoundTvCallAllAtKt.f5 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method7") _root_.ownership.MutualBoundTvCallAllAtKt.f6 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.ownership.MutualBoundTvCallAllAtKt.f7 "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" _root_.ownership.MutualBoundTvCallAllAtKt.entry

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f0

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f1

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f2

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f3

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f4

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f5

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f6

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f7

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f0.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f0(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f0 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f1.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f1(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f2.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f2(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f3.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f3(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f4.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f4(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f4 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f5.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f5(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f5 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f6.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f6(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f6 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.f7.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#f7(IIIIIIIIIIIIIIII)I" _root_.ownership.MutualBoundTvCallAllAtKt.f7 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.MutualBoundTvCallAllAtKt#entry(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.MutualBoundTvCallAllAtKt.entry.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundTvCallAllAtKt#entry(II)I" _root_.ownership.MutualBoundTvCallAllAtKt.entry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
