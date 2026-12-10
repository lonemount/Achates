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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#casesToDefault(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#chains(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#lookupMerges(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#switchInLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#casesToDefault(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#chains(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#lookupMerges(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#switchInLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#allThreadToDefault(I)I:0" ["review.SwitchThreads#allThreadToDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0") "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I" (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I" (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0") "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#allThreadToDefault(I)I:0") "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#casesToDefault(I)I:0" ["review.SwitchThreads#casesToDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0") "review.SwitchThreads#casesToDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I" (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I" (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0") "review.SwitchThreads#casesToDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#casesToDefault(I)I:0") "review.SwitchThreads#casesToDefault(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#chains(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#chains(I)I:0" ["review.SwitchThreads#chains(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0") "review.SwitchThreads#chains(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#chains(I)I") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#chains(I)I" (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#chains(I)I" (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#chains(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#chains(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#chains(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0") "review.SwitchThreads#chains(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#chains(I)I:0") "review.SwitchThreads#chains(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#chains(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#defaultThreadsToCase(I)I:0" ["review.SwitchThreads#defaultThreadsToCase(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0") "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I" (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I" (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0") "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultThreadsToCase(I)I:0") "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#defaultTrivial(I)I:0" ["review.SwitchThreads#defaultTrivial(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0") "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I" (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I" (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0") "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#defaultTrivial(I)I:0") "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#lookupMerges(I)I:0" ["review.SwitchThreads#lookupMerges(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0") "review.SwitchThreads#lookupMerges(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I" (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I" (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0") "review.SwitchThreads#lookupMerges(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#lookupMerges(I)I:0") "review.SwitchThreads#lookupMerges(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#switchBackEdge(I)I:0" ["review.SwitchThreads#switchBackEdge(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0") "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I" (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I" (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0") "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchBackEdge(I)I:0") "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I"

achates_tv_active_leaf "active:review.SwitchThreads#switchInLoop(II)I:0" ["review.SwitchThreads#switchInLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0") "review.SwitchThreads#switchInLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I" (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I" (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0") "review.SwitchThreads#switchInLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#switchInLoop(II)I:0") "review.SwitchThreads#switchInLoop(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_active_leaf "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0" ["review.SwitchThreads#twoKeysOneTrivial(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0") "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I" (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I" (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0") "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchThreads#twoKeysOneTrivial(I)I:0") "review.SwitchThreads#twoKeysOneTrivial(I)I"

achates_tv_words _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchThreads.switchBackEdge.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.SwitchThreads.switchBackEdge.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchThreads.switchBackEdge.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchThreads.switchInLoop.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.SwitchThreads.switchInLoop.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchThreads.switchInLoop.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I" _root_.review.SwitchThreads.allThreadToDefault

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I" _root_.review.SwitchThreads.casesToDefault

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#chains(I)I" _root_.review.SwitchThreads.chains

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I" _root_.review.SwitchThreads.defaultThreadsToCase

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I" _root_.review.SwitchThreads.defaultTrivial

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I" _root_.review.SwitchThreads.lookupMerges

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I" _root_.review.SwitchThreads.switchBackEdge

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I" _root_.review.SwitchThreads.switchInLoop

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I" _root_.review.SwitchThreads.twoKeysOneTrivial

-- tv-method: "review.SwitchThreads#allThreadToDefault(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.allThreadToDefault.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#allThreadToDefault(I)I" _root_.review.SwitchThreads.allThreadToDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#casesToDefault(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.casesToDefault.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#casesToDefault(I)I" _root_.review.SwitchThreads.casesToDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#chains(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.chains.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#chains(I)I" _root_.review.SwitchThreads.chains [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#defaultThreadsToCase(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.defaultThreadsToCase.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#defaultThreadsToCase(I)I" _root_.review.SwitchThreads.defaultThreadsToCase [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#defaultTrivial(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.defaultTrivial.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#defaultTrivial(I)I" _root_.review.SwitchThreads.defaultTrivial [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#lookupMerges(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.lookupMerges.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#lookupMerges(I)I" _root_.review.SwitchThreads.lookupMerges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#switchBackEdge(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.switchBackEdge.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#switchBackEdge(I)I" _root_.review.SwitchThreads.switchBackEdge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#switchInLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.switchInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#switchInLoop(II)I" _root_.review.SwitchThreads.switchInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchThreads#twoKeysOneTrivial(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchThreads.twoKeysOneTrivial.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchThreads#twoKeysOneTrivial(I)I" _root_.review.SwitchThreads.twoKeysOneTrivial [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
