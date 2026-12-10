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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#bump(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#bumpLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#discardDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#popInLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#popInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#popLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#popMixed(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#popTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#quot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackPopKt#quotLong(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#bump(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#bumpLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#discardDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#popInLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#popInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#popLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#popMixed(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#popTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#quot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackPopKt#quotLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#bump(I)I"

achates_tv_active_leaf "active:spec.StackPopKt#bump(I)I:0" ["spec.StackPopKt#bump(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bump(I)I") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#bump(I)I" (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#bump(I)I" (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#bump(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#bump(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#bump(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bump(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#bump(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPopKt#bumpLong(J)J:0" ["spec.StackPopKt#bumpLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J" (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J" (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#bumpLong(J)J:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I" "spec.StackPopKt#quot(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I" "spec.StackPopKt#discardDiv(II)I" "spec.StackPopKt#quot(II)I"

achates_tv_active_leaf "active:spec.StackPopKt#discardDiv(II)I:0" ["spec.StackPopKt#discardDiv(II)I", "spec.StackPopKt#quot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") "spec.StackPopKt#discardDiv(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") "spec.StackPopKt#quot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#quot(II)I") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I" (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I" (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#quot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") "spec.StackPopKt#discardDiv(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") "spec.StackPopKt#quot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDiv(II)I:0") "spec.StackPopKt#discardDiv(II)I"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J" "spec.StackPopKt#quotLong(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J" "spec.StackPopKt#discardDivLong(JJ)J" "spec.StackPopKt#quotLong(JJ)J"

achates_tv_active_leaf "active:spec.StackPopKt#discardDivLong(JJ)J:0" ["spec.StackPopKt#discardDivLong(JJ)J", "spec.StackPopKt#quotLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") "spec.StackPopKt#quotLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J" (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J" (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") "spec.StackPopKt#quotLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#discardDivLong(JJ)J:0") "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" "spec.StackPopKt#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" "spec.StackPopKt#popAmongLive(IJ)J" "spec.StackPopKt#bump(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" "spec.StackPopKt#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" "spec.StackPopKt#popAmongLive(IJ)J" "spec.StackPopKt#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPopKt#popAmongLive(IJ)J:0" ["spec.StackPopKt#bump(I)I", "spec.StackPopKt#bumpLong(J)J", "spec.StackPopKt#popAmongLive(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") "spec.StackPopKt#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bump(I)I") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") "spec.StackPopKt#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popAmongLive(IJ)J:0") "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" "spec.StackPopKt#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" "spec.StackPopKt#popInLoop(I)I" "spec.StackPopKt#bump(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" "spec.StackPopKt#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" "spec.StackPopKt#popInLoop(I)I" "spec.StackPopKt#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPopKt#popInLoop(I)I:0" ["spec.StackPopKt#bump(I)I", "spec.StackPopKt#bumpLong(J)J", "spec.StackPopKt#popInLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") "spec.StackPopKt#popInLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bump(I)I") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") "spec.StackPopKt#popInLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInLoop(I)I:0") "spec.StackPopKt#popInLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#popInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popInt(I)I" "spec.StackPopKt#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popInt(I)I" "spec.StackPopKt#popInt(I)I" "spec.StackPopKt#bump(I)I"

achates_tv_active_leaf "active:spec.StackPopKt#popInt(I)I:0" ["spec.StackPopKt#bump(I)I", "spec.StackPopKt#popInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") "spec.StackPopKt#popInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bump(I)I") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#popInt(I)I") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#popInt(I)I" (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#popInt(I)I" (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#popInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#popInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#popInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") "spec.StackPopKt#popInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popInt(I)I:0") "spec.StackPopKt#popInt(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#popInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#popLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popLong(J)J" "spec.StackPopKt#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popLong(J)J" "spec.StackPopKt#popLong(J)J" "spec.StackPopKt#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPopKt#popLong(J)J:0" ["spec.StackPopKt#bumpLong(J)J", "spec.StackPopKt#popLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") "spec.StackPopKt#popLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#popLong(J)J") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#popLong(J)J" (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#popLong(J)J" (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#popLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#popLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#popLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") "spec.StackPopKt#popLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popLong(J)J:0") "spec.StackPopKt#popLong(J)J"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#popLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" "spec.StackPopKt#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" "spec.StackPopKt#popMixed(IJ)I" "spec.StackPopKt#bump(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" "spec.StackPopKt#bumpLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" "spec.StackPopKt#popMixed(IJ)I" "spec.StackPopKt#bumpLong(J)J"

achates_tv_active_leaf "active:spec.StackPopKt#popMixed(IJ)I:0" ["spec.StackPopKt#bump(I)I", "spec.StackPopKt#bumpLong(J)J", "spec.StackPopKt#popMixed(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") "spec.StackPopKt#popMixed(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bump(I)I") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") "spec.StackPopKt#bumpLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") "spec.StackPopKt#popMixed(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popMixed(IJ)I:0") "spec.StackPopKt#popMixed(IJ)I"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#popTwice(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StackPopKt#popTwice(I)I" "spec.StackPopKt#bump(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.StackPopKt#popTwice(I)I" "spec.StackPopKt#popTwice(I)I" "spec.StackPopKt#bump(I)I"

achates_tv_active_leaf "active:spec.StackPopKt#popTwice(I)I:0" ["spec.StackPopKt#bump(I)I", "spec.StackPopKt#popTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") "spec.StackPopKt#popTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#bump(I)I") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#popTwice(I)I") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#popTwice(I)I" (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#popTwice(I)I" (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#popTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#popTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackPopKt#popTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") "spec.StackPopKt#bump(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") "spec.StackPopKt#popTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#popTwice(I)I:0") "spec.StackPopKt#popTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#popTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#quot(II)I"

achates_tv_active_leaf "active:spec.StackPopKt#quot(II)I:0" ["spec.StackPopKt#quot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0") "spec.StackPopKt#quot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#quot(II)I") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#quot(II)I" (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#quot(II)I" (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#quot(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#quot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0") "spec.StackPopKt#quot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quot(II)I:0") "spec.StackPopKt#quot(II)I"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#quot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J"

achates_tv_active_leaf "active:spec.StackPopKt#quotLong(JJ)J:0" ["spec.StackPopKt#quotLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0") "spec.StackPopKt#quotLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J" (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J" (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0") "spec.StackPopKt#quotLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackPopKt#quotLong(JJ)J:0") "spec.StackPopKt#quotLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StackPopKt.popInLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.StackPopKt.popInLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.StackPopKt.popInLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#bump(I)I" _root_.spec.StackPopKt.bump

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J" _root_.spec.StackPopKt.bumpLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I" _root_.spec.StackPopKt.discardDiv

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J" _root_.spec.StackPopKt.discardDivLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" _root_.spec.StackPopKt.popAmongLive

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" _root_.spec.StackPopKt.popInLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#popInt(I)I" _root_.spec.StackPopKt.popInt

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#popLong(J)J" _root_.spec.StackPopKt.popLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" _root_.spec.StackPopKt.popMixed

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#popTwice(I)I" _root_.spec.StackPopKt.popTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#quot(II)I" _root_.spec.StackPopKt.quot

achates_tv_scalar_entry _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J" _root_.spec.StackPopKt.quotLong

-- tv-method: "spec.StackPopKt#bump(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPopKt.bump.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#bump(I)I" _root_.spec.StackPopKt.bump [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#bumpLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPopKt.bumpLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#bumpLong(J)J" _root_.spec.StackPopKt.bumpLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#quot(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPopKt.quot.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#quot(II)I" _root_.spec.StackPopKt.quot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#discardDiv(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPopKt.discardDiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#discardDiv(II)I" _root_.spec.StackPopKt.discardDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#quotLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPopKt.quotLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#quotLong(JJ)J" _root_.spec.StackPopKt.quotLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#discardDivLong(JJ)J"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPopKt.discardDivLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#discardDivLong(JJ)J" _root_.spec.StackPopKt.discardDivLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#popAmongLive(IJ)J"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ladd,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.StackPopKt.popAmongLive.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#popAmongLive(IJ)J" _root_.spec.StackPopKt.popAmongLive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#popInLoop(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.call,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPopKt.popInLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#popInLoop(I)I" _root_.spec.StackPopKt.popInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#popInt(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPopKt.popInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#popInt(I)I" _root_.spec.StackPopKt.popInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#popLong(J)J"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackPopKt.popLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#popLong(J)J" _root_.spec.StackPopKt.popLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#popMixed(IJ)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.call,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.StackPopKt.popMixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#popMixed(IJ)I" _root_.spec.StackPopKt.popMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackPopKt#popTwice(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackPopKt.popTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackPopKt#popTwice(I)I" _root_.spec.StackPopKt.popTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
