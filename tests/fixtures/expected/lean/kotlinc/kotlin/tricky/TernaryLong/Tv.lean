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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#abs(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#constArms(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#max(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#min(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#orOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#abs(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#constArms(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#max(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#min(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#orOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#abs(J)J:0" ["tricky.TernaryLongKt#abs(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0") "tricky.TernaryLongKt#abs(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J" (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J" (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0") "tricky.TernaryLongKt#abs(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#abs(J)J:0") "tricky.TernaryLongKt#abs(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#asOperand(JJ)J:0" ["tricky.TernaryLongKt#asOperand(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0") "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0") "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#asOperand(JJ)J:0") "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#constArms(J)J:0" ["tricky.TernaryLongKt#constArms(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0") "tricky.TernaryLongKt#constArms(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J" (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J" (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0") "tricky.TernaryLongKt#constArms(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#constArms(J)J:0") "tricky.TernaryLongKt#constArms(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#intCondition(IJJ)J:0" ["tricky.TernaryLongKt#intCondition(IJJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0") "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0") "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#intCondition(IJJ)J:0") "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#max(JJ)J:0" ["tricky.TernaryLongKt#max(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0") "tricky.TernaryLongKt#max(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0") "tricky.TernaryLongKt#max(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#max(JJ)J:0") "tricky.TernaryLongKt#max(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#min(JJ)J:0" ["tricky.TernaryLongKt#min(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0") "tricky.TernaryLongKt#min(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0") "tricky.TernaryLongKt#min(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#min(JJ)J:0") "tricky.TernaryLongKt#min(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#orOne(J)J:0" ["tricky.TernaryLongKt#orOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0") "tricky.TernaryLongKt#orOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J" (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J" (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0") "tricky.TernaryLongKt#orOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#orOne(J)J:0") "tricky.TernaryLongKt#orOne(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#pick(ZJJ)J:0" ["tricky.TernaryLongKt#pick(ZJJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0") "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0") "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#pick(ZJJ)J:0") "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_active_leaf "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0" ["tricky.TernaryLongKt#selectEq(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0") "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J" (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0") "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLongKt#selectEq(JJJJ)J:0") "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J" _root_.tricky.TernaryLongKt.abs

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J" _root_.tricky.TernaryLongKt.asOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J" _root_.tricky.TernaryLongKt.constArms

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J" _root_.tricky.TernaryLongKt.intCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J" _root_.tricky.TernaryLongKt.max

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J" _root_.tricky.TernaryLongKt.min

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J" _root_.tricky.TernaryLongKt.orOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J" _root_.tricky.TernaryLongKt.pick

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J" _root_.tricky.TernaryLongKt.selectEq

-- tv-method: "tricky.TernaryLongKt#abs(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.icmpge,op.lcmp,op.lneg,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.abs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#abs(J)J" _root_.tricky.TernaryLongKt.abs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#asOperand(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,op.lmul,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.asOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#asOperand(JJ)J" _root_.tricky.TernaryLongKt.asOperand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#constArms(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.constArms.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#constArms(J)J" _root_.tricky.TernaryLongKt.constArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#intCondition(IJJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.intCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#intCondition(IJJ)J" _root_.tricky.TernaryLongKt.intCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#max(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.max.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#max(JJ)J" _root_.tricky.TernaryLongKt.max [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#min(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.min.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#min(JJ)J" _root_.tricky.TernaryLongKt.min [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#orOne(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.orOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#orOne(J)J" _root_.tricky.TernaryLongKt.orOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#pick(ZJJ)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.TernaryLongKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#pick(ZJJ)J" _root_.tricky.TernaryLongKt.pick [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLongKt#selectEq(JJJJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLongKt.selectEq.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLongKt#selectEq(JJJJ)J" _root_.tricky.TernaryLongKt.selectEq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
