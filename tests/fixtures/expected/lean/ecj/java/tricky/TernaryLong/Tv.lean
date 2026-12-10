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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#abs(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#constArms(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#max(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#min(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#orOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#abs(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#constArms(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#max(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#min(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#orOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#abs(J)J"

achates_tv_active_leaf "active:tricky.TernaryLong#abs(J)J:0" ["tricky.TernaryLong#abs(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0") "tricky.TernaryLong#abs(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#abs(J)J") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#abs(J)J" (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#abs(J)J" (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#abs(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#abs(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#abs(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0") "tricky.TernaryLong#abs(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#abs(J)J:0") "tricky.TernaryLong#abs(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#abs(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_active_leaf "active:tricky.TernaryLong#asOperand(JJ)J:0" ["tricky.TernaryLong#asOperand(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0") "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J" (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J" (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0") "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#asOperand(JJ)J:0") "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#constArms(J)J"

achates_tv_active_leaf "active:tricky.TernaryLong#constArms(J)J:0" ["tricky.TernaryLong#constArms(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0") "tricky.TernaryLong#constArms(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#constArms(J)J") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#constArms(J)J" (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#constArms(J)J" (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#constArms(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#constArms(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#constArms(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0") "tricky.TernaryLong#constArms(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#constArms(J)J:0") "tricky.TernaryLong#constArms(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#constArms(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_active_leaf "active:tricky.TernaryLong#intCondition(IJJ)J:0" ["tricky.TernaryLong#intCondition(IJJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0") "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J" (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J" (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0") "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#intCondition(IJJ)J:0") "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#max(JJ)J"

achates_tv_active_leaf "active:tricky.TernaryLong#max(JJ)J:0" ["tricky.TernaryLong#max(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0") "tricky.TernaryLong#max(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#max(JJ)J") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#max(JJ)J" (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#max(JJ)J" (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#max(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#max(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#max(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0") "tricky.TernaryLong#max(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#max(JJ)J:0") "tricky.TernaryLong#max(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#max(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#min(JJ)J"

achates_tv_active_leaf "active:tricky.TernaryLong#min(JJ)J:0" ["tricky.TernaryLong#min(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0") "tricky.TernaryLong#min(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#min(JJ)J") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#min(JJ)J" (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#min(JJ)J" (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#min(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#min(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#min(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0") "tricky.TernaryLong#min(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#min(JJ)J:0") "tricky.TernaryLong#min(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#min(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#orOne(J)J"

achates_tv_active_leaf "active:tricky.TernaryLong#orOne(J)J:0" ["tricky.TernaryLong#orOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0") "tricky.TernaryLong#orOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#orOne(J)J") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#orOne(J)J" (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#orOne(J)J" (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#orOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#orOne(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#orOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0") "tricky.TernaryLong#orOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#orOne(J)J:0") "tricky.TernaryLong#orOne(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#orOne(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_active_leaf "active:tricky.TernaryLong#pick(ZJJ)J:0" ["tricky.TernaryLong#pick(ZJJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0") "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J" (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J" (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0") "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#pick(ZJJ)J:0") "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_active_leaf "active:tricky.TernaryLong#selectEq(JJJJ)J:0" ["tricky.TernaryLong#selectEq(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0") "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J" (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J" (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0") "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryLong#selectEq(JJJJ)J:0") "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#abs(J)J" _root_.tricky.TernaryLong.abs

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J" _root_.tricky.TernaryLong.asOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#constArms(J)J" _root_.tricky.TernaryLong.constArms

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J" _root_.tricky.TernaryLong.intCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#max(JJ)J" _root_.tricky.TernaryLong.max

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#min(JJ)J" _root_.tricky.TernaryLong.min

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#orOne(J)J" _root_.tricky.TernaryLong.orOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J" _root_.tricky.TernaryLong.pick

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J" _root_.tricky.TernaryLong.selectEq

-- tv-method: "tricky.TernaryLong#abs(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.icmpge,op.lcmp,op.lneg,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.abs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#abs(J)J" _root_.tricky.TernaryLong.abs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#asOperand(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,op.lmul,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.asOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#asOperand(JJ)J" _root_.tricky.TernaryLong.asOperand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#constArms(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.constArms.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#constArms(J)J" _root_.tricky.TernaryLong.constArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#intCondition(IJJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.intCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#intCondition(IJJ)J" _root_.tricky.TernaryLong.intCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#max(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.max.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#max(JJ)J" _root_.tricky.TernaryLong.max [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#min(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.min.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#min(JJ)J" _root_.tricky.TernaryLong.min [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#orOne(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.orOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#orOne(J)J" _root_.tricky.TernaryLong.orOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#pick(ZJJ)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.TernaryLong.pick.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#pick(ZJJ)J" _root_.tricky.TernaryLong.pick [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryLong#selectEq(JJJJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryLong.selectEq.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryLong#selectEq(JJJJ)J" _root_.tricky.TernaryLong.selectEq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
