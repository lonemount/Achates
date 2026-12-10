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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IfRule#bothArmsBreak(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IfRule#nestedSizeTie(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IfRule#nestedSizeWins(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.IfRule#takenIsHeader(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IfRule#bothArmsBreak(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IfRule#nestedSizeTie(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IfRule#nestedSizeWins(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.IfRule#takenIsHeader(I)I"

achates_tv_activation_root _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_active_leaf "active:review.IfRule#armsMeetInsideLoop(II)I:0" ["review.IfRule#armsMeetInsideLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0") "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I" (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I" (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0") "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#armsMeetInsideLoop(II)I:0") "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_words _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I"

achates_tv_active_leaf "active:review.IfRule#bothArmsBreak(II)I:0" ["review.IfRule#bothArmsBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0") "review.IfRule#bothArmsBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I" (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I" (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I"

achates_tv_route_record _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0") "review.IfRule#bothArmsBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsBreak(II)I:0") "review.IfRule#bothArmsBreak(II)I"

achates_tv_words _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_active_leaf "active:review.IfRule#bothArmsToLabeled(II)I:0" ["review.IfRule#bothArmsToLabeled(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0") "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I" (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I" (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_reads _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_route_record _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0") "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#bothArmsToLabeled(II)I:0") "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_words _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I"

achates_tv_activation_root _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_active_leaf "active:review.IfRule#exitBothArmsToJoin(II)I:0" ["review.IfRule#exitBothArmsToJoin(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0") "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I" (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I" (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_reads _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_route_record _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0") "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#exitBothArmsToJoin(II)I:0") "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_words _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I"

achates_tv_activation_root _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I"

achates_tv_active_leaf "active:review.IfRule#nestedSizeTie(II)I:0" ["review.IfRule#nestedSizeTie(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0") "review.IfRule#nestedSizeTie(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I" (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I" (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_reads _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I"

achates_tv_route_record _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0") "review.IfRule#nestedSizeTie(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeTie(II)I:0") "review.IfRule#nestedSizeTie(II)I"

achates_tv_words _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I"

achates_tv_activation_root _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I"

achates_tv_active_leaf "active:review.IfRule#nestedSizeWins(II)I:0" ["review.IfRule#nestedSizeWins(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0") "review.IfRule#nestedSizeWins(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I" (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I" (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_reads _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I"

achates_tv_route_record _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0") "review.IfRule#nestedSizeWins(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#nestedSizeWins(II)I:0") "review.IfRule#nestedSizeWins(II)I"

achates_tv_words _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I"

achates_tv_activation_root _root_.Ir.doc "review.IfRule#takenIsHeader(I)I"

achates_tv_active_leaf "active:review.IfRule#takenIsHeader(I)I:0" ["review.IfRule#takenIsHeader(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0") "review.IfRule#takenIsHeader(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.IfRule#takenIsHeader(I)I") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.IfRule#takenIsHeader(I)I" (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.IfRule#takenIsHeader(I)I" (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_reads _root_.Ir.doc "review.IfRule#takenIsHeader(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.IfRule#takenIsHeader(I)I"

achates_tv_route_record _root_.Ir.doc "review.IfRule#takenIsHeader(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0") "review.IfRule#takenIsHeader(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.IfRule#takenIsHeader(I)I:0") "review.IfRule#takenIsHeader(I)I"

achates_tv_words _root_.Ir.doc "review.IfRule#takenIsHeader(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.armsMeetInsideLoop.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.exitBothArmsToJoin.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.IfRule.exitBothArmsToJoin.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.exitBothArmsToJoin.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.takenIsHeader.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.IfRule.takenIsHeader.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.IfRule.takenIsHeader.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I" _root_.review.IfRule.armsMeetInsideLoop

achates_tv_scalar_entry _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I" _root_.review.IfRule.bothArmsBreak

achates_tv_scalar_entry _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I" _root_.review.IfRule.bothArmsToLabeled

achates_tv_scalar_entry _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I" _root_.review.IfRule.exitBothArmsToJoin

achates_tv_scalar_entry _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I" _root_.review.IfRule.nestedSizeTie

achates_tv_scalar_entry _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I" _root_.review.IfRule.nestedSizeWins

achates_tv_scalar_entry _root_.Ir.doc "review.IfRule#takenIsHeader(I)I" _root_.review.IfRule.takenIsHeader

-- tv-method: "review.IfRule#armsMeetInsideLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.IfRule.armsMeetInsideLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.IfRule#armsMeetInsideLoop(II)I" _root_.review.IfRule.armsMeetInsideLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.IfRule#bothArmsBreak(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.IfRule.bothArmsBreak.tv : _root_.Sem.tv _root_.Ir.doc "review.IfRule#bothArmsBreak(II)I" _root_.review.IfRule.bothArmsBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.IfRule#bothArmsToLabeled(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.IfRule.bothArmsToLabeled.tv : _root_.Sem.tv _root_.Ir.doc "review.IfRule#bothArmsToLabeled(II)I" _root_.review.IfRule.bothArmsToLabeled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.IfRule#exitBothArmsToJoin(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,op.icmpne,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.IfRule.exitBothArmsToJoin.tv : _root_.Sem.tv _root_.Ir.doc "review.IfRule#exitBothArmsToJoin(II)I" _root_.review.IfRule.exitBothArmsToJoin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.IfRule#nestedSizeTie(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.IfRule.nestedSizeTie.tv : _root_.Sem.tv _root_.Ir.doc "review.IfRule#nestedSizeTie(II)I" _root_.review.IfRule.nestedSizeTie [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.IfRule#nestedSizeWins(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.IfRule.nestedSizeWins.tv : _root_.Sem.tv _root_.Ir.doc "review.IfRule#nestedSizeWins(II)I" _root_.review.IfRule.nestedSizeWins [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.IfRule#takenIsHeader(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.IfRule.takenIsHeader.tv : _root_.Sem.tv _root_.Ir.doc "review.IfRule#takenIsHeader(I)I" _root_.review.IfRule.takenIsHeader [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
