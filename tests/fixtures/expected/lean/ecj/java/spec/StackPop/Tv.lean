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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#bump(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#bumpLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#discardDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#discardDivLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#popAmongLive(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#popInLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#popInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#popLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#popMixed(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#popTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#quot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPop#quotLong(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#bump(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#bumpLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#discardDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#discardDivLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#popAmongLive(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#popInLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#popInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#popLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#popMixed(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#popTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#quot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPop#quotLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#bump(I)I"

achates_tv_active_leaf "active:spec.StackPop#bump(I)I:0" ["spec.StackPop#bump(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#bump(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#bump(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bump(I)I") (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bump(I)I:0") (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#bump(I)I" (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#bump(I)I" (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#bump(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#bump(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#bump(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bump(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bump(I)I:0") (achates_tv_active% "active:spec.StackPop#bump(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bump(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPop#bump(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPop#bumpLong(J)J:0" ["spec.StackPop#bumpLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0") "spec.StackPop#bumpLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bumpLong(J)J") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#bumpLong(J)J" (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#bumpLong(J)J" (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#bumpLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#bumpLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#bumpLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0") "spec.StackPop#bumpLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#bumpLong(J)J:0") "spec.StackPop#bumpLong(J)J"

achates_tv_words _root_.Ir.doc "spec.StackPop#bumpLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#discardDiv(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#discardDiv(II)I" "spec.StackPop#quot(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#discardDiv(II)I" "spec.StackPop#discardDiv(II)I" "spec.StackPop#quot(II)I"

achates_tv_active_leaf "active:spec.StackPop#discardDiv(II)I:0" ["spec.StackPop#discardDiv(II)I", "spec.StackPop#quot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") "spec.StackPop#discardDiv(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") "spec.StackPop#quot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#discardDiv(II)I") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#quot(II)I") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#discardDiv(II)I" (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#discardDiv(II)I" (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#discardDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#discardDiv(II)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#discardDiv(II)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#quot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") "spec.StackPop#discardDiv(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") "spec.StackPop#quot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDiv(II)I:0") "spec.StackPop#discardDiv(II)I"

achates_tv_words _root_.Ir.doc "spec.StackPop#discardDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J" "spec.StackPop#quotLong(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J" "spec.StackPop#discardDivLong(JJ)J" "spec.StackPop#quotLong(JJ)J"

achates_tv_active_leaf "active:spec.StackPop#discardDivLong(JJ)J:0" ["spec.StackPop#discardDivLong(JJ)J", "spec.StackPop#quotLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") "spec.StackPop#discardDivLong(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") "spec.StackPop#quotLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#quotLong(JJ)J") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J" (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J" (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#quotLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") "spec.StackPop#discardDivLong(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") "spec.StackPop#quotLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#discardDivLong(JJ)J:0") "spec.StackPop#discardDivLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" "spec.StackPop#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" "spec.StackPop#popAmongLive(IJ)J" "spec.StackPop#bump(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" "spec.StackPop#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" "spec.StackPop#popAmongLive(IJ)J" "spec.StackPop#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPop#popAmongLive(IJ)J:0" ["spec.StackPop#bump(I)I", "spec.StackPop#bumpLong(J)J", "spec.StackPop#popAmongLive(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") "spec.StackPop#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") "spec.StackPop#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") "spec.StackPop#popAmongLive(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bump(I)I") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bumpLong(J)J") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") "spec.StackPop#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") "spec.StackPop#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") "spec.StackPop#popAmongLive(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popAmongLive(IJ)J:0") "spec.StackPop#popAmongLive(IJ)J"

achates_tv_words _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#popInLoop(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popInLoop(I)I" "spec.StackPop#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popInLoop(I)I" "spec.StackPop#popInLoop(I)I" "spec.StackPop#bump(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popInLoop(I)I" "spec.StackPop#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popInLoop(I)I" "spec.StackPop#popInLoop(I)I" "spec.StackPop#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPop#popInLoop(I)I:0" ["spec.StackPop#bump(I)I", "spec.StackPop#bumpLong(J)J", "spec.StackPop#popInLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") "spec.StackPop#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") "spec.StackPop#popInLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bump(I)I") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bumpLong(J)J") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#popInLoop(I)I") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#popInLoop(I)I" (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#popInLoop(I)I" (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#popInLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#popInLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#popInLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") "spec.StackPop#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") "spec.StackPop#popInLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInLoop(I)I:0") "spec.StackPop#popInLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPop#popInLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#popInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popInt(I)I" "spec.StackPop#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popInt(I)I" "spec.StackPop#popInt(I)I" "spec.StackPop#bump(I)I"

achates_tv_active_leaf "active:spec.StackPop#popInt(I)I:0" ["spec.StackPop#bump(I)I", "spec.StackPop#popInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") "spec.StackPop#popInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bump(I)I") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#popInt(I)I") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#popInt(I)I" (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#popInt(I)I" (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#popInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#popInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#popInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") "spec.StackPop#popInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popInt(I)I:0") "spec.StackPop#popInt(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPop#popInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#popLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popLong(J)J" "spec.StackPop#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popLong(J)J" "spec.StackPop#popLong(J)J" "spec.StackPop#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPop#popLong(J)J:0" ["spec.StackPop#bumpLong(J)J", "spec.StackPop#popLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") "spec.StackPop#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") "spec.StackPop#popLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bumpLong(J)J") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#popLong(J)J") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#popLong(J)J" (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#popLong(J)J" (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#popLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#popLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#popLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") "spec.StackPop#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") "spec.StackPop#popLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popLong(J)J:0") "spec.StackPop#popLong(J)J"

achates_tv_words _root_.Ir.doc "spec.StackPop#popLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#popMixed(IJ)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" "spec.StackPop#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" "spec.StackPop#popMixed(IJ)I" "spec.StackPop#bump(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" "spec.StackPop#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" "spec.StackPop#popMixed(IJ)I" "spec.StackPop#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPop#popMixed(IJ)I:0" ["spec.StackPop#bump(I)I", "spec.StackPop#bumpLong(J)J", "spec.StackPop#popMixed(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") "spec.StackPop#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") "spec.StackPop#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") "spec.StackPop#popMixed(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bump(I)I") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bumpLong(J)J") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#popMixed(IJ)I") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#popMixed(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#popMixed(IJ)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#popMixed(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") "spec.StackPop#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") "spec.StackPop#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") "spec.StackPop#popMixed(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popMixed(IJ)I:0") "spec.StackPop#popMixed(IJ)I"

achates_tv_words _root_.Ir.doc "spec.StackPop#popMixed(IJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#popTwice(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPop#popTwice(I)I" "spec.StackPop#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPop#popTwice(I)I" "spec.StackPop#popTwice(I)I" "spec.StackPop#bump(I)I"

achates_tv_active_leaf "active:spec.StackPop#popTwice(I)I:0" ["spec.StackPop#bump(I)I", "spec.StackPop#popTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") "spec.StackPop#popTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#bump(I)I") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#popTwice(I)I") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#popTwice(I)I" (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#popTwice(I)I" (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#popTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#popTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPop#popTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") "spec.StackPop#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") "spec.StackPop#popTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#popTwice(I)I:0") "spec.StackPop#popTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPop#popTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#quot(II)I"

achates_tv_active_leaf "active:spec.StackPop#quot(II)I:0" ["spec.StackPop#quot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#quot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#quot(II)I:0") "spec.StackPop#quot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#quot(II)I") (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quot(II)I:0") (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#quot(II)I" (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#quot(II)I" (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#quot(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#quot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quot(II)I:0") "spec.StackPop#quot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quot(II)I:0") (achates_tv_active% "active:spec.StackPop#quot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quot(II)I:0") "spec.StackPop#quot(II)I"

achates_tv_words _root_.Ir.doc "spec.StackPop#quot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPop#quotLong(JJ)J"

achates_tv_active_leaf "active:spec.StackPop#quotLong(JJ)J:0" ["spec.StackPop#quotLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0") "spec.StackPop#quotLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPop#quotLong(JJ)J") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPop#quotLong(JJ)J" (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPop#quotLong(JJ)J" (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPop#quotLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPop#quotLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0") "spec.StackPop#quotLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPop#quotLong(JJ)J:0") "spec.StackPop#quotLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.StackPop#quotLong(JJ)J"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StackPop.popInLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.StackPop.popInLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StackPop.popInLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#bump(I)I" _root_.spec.StackPop.bump

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#bumpLong(J)J" _root_.spec.StackPop.bumpLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#discardDiv(II)I" _root_.spec.StackPop.discardDiv

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J" _root_.spec.StackPop.discardDivLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" _root_.spec.StackPop.popAmongLive

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#popInLoop(I)I" _root_.spec.StackPop.popInLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#popInt(I)I" _root_.spec.StackPop.popInt

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#popLong(J)J" _root_.spec.StackPop.popLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" _root_.spec.StackPop.popMixed

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#popTwice(I)I" _root_.spec.StackPop.popTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#quot(II)I" _root_.spec.StackPop.quot

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPop#quotLong(JJ)J" _root_.spec.StackPop.quotLong

-- tv-method: "spec.StackPop#bump(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPop.bump.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#bump(I)I" _root_.spec.StackPop.bump [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#bumpLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPop.bumpLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#bumpLong(J)J" _root_.spec.StackPop.bumpLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#quot(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPop.quot.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#quot(II)I" _root_.spec.StackPop.quot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#discardDiv(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPop.discardDiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#discardDiv(II)I" _root_.spec.StackPop.discardDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#quotLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPop.quotLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#quotLong(JJ)J" _root_.spec.StackPop.quotLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#discardDivLong(JJ)J"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPop.discardDivLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#discardDivLong(JJ)J" _root_.spec.StackPop.discardDivLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#popAmongLive(IJ)J"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ladd,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.StackPop.popAmongLive.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#popAmongLive(IJ)J" _root_.spec.StackPop.popAmongLive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#popInLoop(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.call,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPop.popInLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#popInLoop(I)I" _root_.spec.StackPop.popInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#popInt(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPop.popInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#popInt(I)I" _root_.spec.StackPop.popInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#popLong(J)J"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPop.popLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#popLong(J)J" _root_.spec.StackPop.popLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#popMixed(IJ)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.call,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.StackPop.popMixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#popMixed(IJ)I" _root_.spec.StackPop.popMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPop#popTwice(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPop.popTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPop#popTwice(I)I" _root_.spec.StackPop.popTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
