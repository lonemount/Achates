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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#bad(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#badRet(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#callerOfNullArm(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#cycA(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#cycB(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#fact(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#good(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#nullArmCall(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#nullArmGood(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Closure#twoDead(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#bad(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#badRet(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#callerOfNullArm(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#cycA(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#cycB(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#fact(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#good(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#nullArmCall(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#nullArmGood(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#twoDead(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#bad(I)I"

achates_tv_active_leaf "active:review.Closure#bad(I)I:0" ["review.Closure#bad(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#bad(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#bad(I)I:0") "review.Closure#bad(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#bad(I)I") (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#bad(I)I:0") (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#bad(I)I" (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#bad(I)I" (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#bad(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#bad(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#bad(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#bad(I)I:0") "review.Closure#bad(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#bad(I)I:0") (achates_tv_active% "active:review.Closure#bad(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#bad(I)I:0") "review.Closure#bad(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#bad(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#badRet(I)I"

achates_tv_active_leaf "active:review.Closure#badRet(I)I:0" ["review.Closure#badRet(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#badRet(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#badRet(I)I:0") "review.Closure#badRet(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#badRet(I)I") (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#badRet(I)I:0") (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#badRet(I)I" (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#badRet(I)I" (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#badRet(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#badRet(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#badRet(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#badRet(I)I:0") "review.Closure#badRet(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#badRet(I)I:0") (achates_tv_active% "active:review.Closure#badRet(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#badRet(I)I:0") "review.Closure#badRet(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#badRet(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#callerOfNullArm(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Closure#callerOfNullArm(I)I" "review.Closure#nullArmCall(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#callerOfNullArm(I)I" "review.Closure#callerOfNullArm(I)I" "review.Closure#nullArmCall(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Closure#nullArmCall(I)I" "review.Closure#bad(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#callerOfNullArm(I)I" "review.Closure#nullArmCall(I)I" "review.Closure#bad(I)I"

achates_tv_active_leaf "active:review.Closure#callerOfNullArm(I)I:0" ["review.Closure#bad(I)I", "review.Closure#callerOfNullArm(I)I", "review.Closure#nullArmCall(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") "review.Closure#bad(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") "review.Closure#callerOfNullArm(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") "review.Closure#nullArmCall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#bad(I)I") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#callerOfNullArm(I)I") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#nullArmCall(I)I") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#callerOfNullArm(I)I" (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#callerOfNullArm(I)I" (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#callerOfNullArm(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#callerOfNullArm(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#callerOfNullArm(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#nullArmCall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") "review.Closure#bad(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") "review.Closure#callerOfNullArm(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") "review.Closure#nullArmCall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#callerOfNullArm(I)I:0") "review.Closure#callerOfNullArm(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#callerOfNullArm(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#cycA(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Closure#cycA(I)I" "review.Closure#cycB(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#cycA(I)I" "review.Closure#cycA(I)I" "review.Closure#cycB(I)I"

achates_tv_active_leaf "active:review.Closure#cycA(I)I:0" ["review.Closure#cycA(I)I", "review.Closure#cycB(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#cycA(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Closure#cycA(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Closure#cycA(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#cycA(I)I:0") "review.Closure#cycA(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Closure#cycA(I)I:0") "review.Closure#cycB(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#cycA(I)I") (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#cycB(I)I") (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0") (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#cycA(I)I" (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#cycA(I)I" (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#cycA(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#cycA(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#cycA(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#cycB(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0") "review.Closure#cycA(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0") "review.Closure#cycB(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0") (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0") "review.Closure#cycA(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#cycA(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#cycB(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Closure#cycB(I)I" "review.Closure#cycA(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#cycB(I)I" "review.Closure#cycB(I)I" "review.Closure#cycA(I)I"

achates_tv_activation_included _root_.Ir.doc "review.Closure#cycB(I)I" (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#cycB(I)I" (achates_tv_active% "active:review.Closure#cycA(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#cycB(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#cycB(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#cycA(I)I:0") "review.Closure#cycB(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#cycB(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#fact(I)I"

achates_tv_active_leaf "active:review.Closure#fact(I)I:0" ["review.Closure#fact(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#fact(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#fact(I)I:0") "review.Closure#fact(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#fact(I)I") (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#fact(I)I:0") (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#fact(I)I" (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#fact(I)I" (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#fact(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#fact(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#fact(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#fact(I)I:0") "review.Closure#fact(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#fact(I)I:0") (achates_tv_active% "active:review.Closure#fact(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#fact(I)I:0") "review.Closure#fact(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#fact(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#good(I)I"

achates_tv_active_leaf "active:review.Closure#good(I)I:0" ["review.Closure#good(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#good(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#good(I)I:0") "review.Closure#good(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#good(I)I") (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#good(I)I:0") (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#good(I)I" (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#good(I)I" (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#good(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#good(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#good(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#good(I)I:0") "review.Closure#good(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#good(I)I:0") (achates_tv_active% "active:review.Closure#good(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#good(I)I:0") "review.Closure#good(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#good(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#nullArmCall(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#nullArmCall(I)I" "review.Closure#nullArmCall(I)I" "review.Closure#bad(I)I"

achates_tv_active_leaf "active:review.Closure#nullArmCall(I)I:0" ["review.Closure#bad(I)I", "review.Closure#nullArmCall(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") "review.Closure#bad(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") "review.Closure#nullArmCall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#bad(I)I") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#nullArmCall(I)I") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#nullArmCall(I)I" (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#nullArmCall(I)I" (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#nullArmCall(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#nullArmCall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") "review.Closure#bad(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") "review.Closure#nullArmCall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmCall(I)I:0") "review.Closure#nullArmCall(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#nullArmCall(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#nullArmGood(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Closure#nullArmGood(I)I" "review.Closure#good(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#nullArmGood(I)I" "review.Closure#nullArmGood(I)I" "review.Closure#good(I)I"

achates_tv_active_leaf "active:review.Closure#nullArmGood(I)I:0" ["review.Closure#good(I)I", "review.Closure#nullArmGood(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") "review.Closure#good(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") "review.Closure#nullArmGood(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#good(I)I") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#nullArmGood(I)I") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#nullArmGood(I)I" (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#nullArmGood(I)I" (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#nullArmGood(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#nullArmGood(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#nullArmGood(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") "review.Closure#good(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") "review.Closure#nullArmGood(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#nullArmGood(I)I:0") "review.Closure#nullArmGood(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#nullArmGood(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Closure#twoDead(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Closure#twoDead(I)I" "review.Closure#bad(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#twoDead(I)I" "review.Closure#twoDead(I)I" "review.Closure#bad(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Closure#twoDead(I)I" "review.Closure#badRet(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Closure#twoDead(I)I" "review.Closure#twoDead(I)I" "review.Closure#badRet(I)I"

achates_tv_active_leaf "active:review.Closure#twoDead(I)I:0" ["review.Closure#bad(I)I", "review.Closure#badRet(I)I", "review.Closure#twoDead(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Closure#twoDead(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Closure#twoDead(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Closure#twoDead(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Closure#twoDead(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Closure#twoDead(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Closure#twoDead(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Closure#twoDead(I)I:0") "review.Closure#bad(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Closure#twoDead(I)I:0") "review.Closure#badRet(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Closure#twoDead(I)I:0") "review.Closure#twoDead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#bad(I)I") (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#badRet(I)I") (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Closure#twoDead(I)I") (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0") (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Closure#twoDead(I)I" (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Closure#twoDead(I)I" (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Closure#twoDead(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Closure#twoDead(I)I"

achates_tv_route_record _root_.Ir.doc "review.Closure#twoDead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0") "review.Closure#bad(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0") "review.Closure#badRet(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0") "review.Closure#twoDead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0") (achates_tv_active% "active:review.Closure#twoDead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Closure#twoDead(I)I:0") "review.Closure#twoDead(I)I"

achates_tv_words _root_.Ir.doc "review.Closure#twoDead(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycA "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.cycB "method"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.fact "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Closure.fact
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Closure.fact

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.review.Closure.cycA "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.review.Closure.cycB "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method5") _root_.review.Closure.fact "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#bad(I)I" _root_.review.Closure.bad

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#badRet(I)I" _root_.review.Closure.badRet

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#callerOfNullArm(I)I" _root_.review.Closure.callerOfNullArm

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#cycA(I)I" _root_.review.Closure.cycA

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#cycB(I)I" _root_.review.Closure.cycB

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#fact(I)I" _root_.review.Closure.fact

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#good(I)I" _root_.review.Closure.good

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#nullArmCall(I)I" _root_.review.Closure.nullArmCall

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#nullArmGood(I)I" _root_.review.Closure.nullArmGood

achates_tv_scalar_entry _root_.Ir.doc "review.Closure#twoDead(I)I" _root_.review.Closure.twoDead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#bad(I)I" _root_.review.Closure.bad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#bad(I)I" _root_.review.Closure.bad _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#bad(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,expr.newarray,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Closure.bad.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#bad(I)I" _root_.review.Closure.bad [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#badRet(I)I" _root_.review.Closure.badRet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#badRet(I)I" _root_.review.Closure.badRet _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#badRet(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,expr.newarray,op.icmple,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Closure.badRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#badRet(I)I" _root_.review.Closure.badRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#nullArmCall(I)I" _root_.review.Closure.nullArmCall _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#nullArmCall(I)I" _root_.review.Closure.nullArmCall _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#nullArmCall(I)I"
-- tv-kinds: call.static,cond.nullcmp,expr.const,expr.load,op.isnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Closure.nullArmCall.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#nullArmCall(I)I" _root_.review.Closure.nullArmCall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#callerOfNullArm(I)I" _root_.review.Closure.callerOfNullArm _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#callerOfNullArm(I)I" _root_.review.Closure.callerOfNullArm _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#callerOfNullArm(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Closure.callerOfNullArm.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#callerOfNullArm(I)I" _root_.review.Closure.callerOfNullArm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#cycA(I)I" _root_.review.Closure.cycA _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#cycA(I)I" _root_.review.Closure.cycA _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#cycA(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Closure.cycA.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#cycA(I)I" _root_.review.Closure.cycA [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#cycB(I)I" _root_.review.Closure.cycB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#cycB(I)I" _root_.review.Closure.cycB _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#cycB(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,cond.nullcmp,expr.binop,expr.const,expr.load,expr.newarray,op.icmpgt,op.isub,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Closure.cycB.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#cycB(I)I" _root_.review.Closure.cycB [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Closure#fact(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.imul,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Closure.fact.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#fact(I)I" _root_.review.Closure.fact [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Closure#good(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Closure.good.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#good(I)I" _root_.review.Closure.good [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#nullArmGood(I)I" _root_.review.Closure.nullArmGood _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#nullArmGood(I)I" _root_.review.Closure.nullArmGood _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#nullArmGood(I)I"
-- tv-kinds: call.static,cond.nullcmp,expr.const,expr.load,op.isnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Closure.nullArmGood.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#nullArmGood(I)I" _root_.review.Closure.nullArmGood [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#twoDead(I)I" _root_.review.Closure.twoDead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Closure#twoDead(I)I" _root_.review.Closure.twoDead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Closure#twoDead(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Closure.twoDead.tv : _root_.Sem.tv _root_.Ir.doc "review.Closure#twoDead(I)I" _root_.review.Closure.twoDead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
