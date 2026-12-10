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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#constArms(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#min(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#abs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#constArms(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#min(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#abs(I)I:0" ["tricky.TernaryIntKt#abs(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0") "tricky.TernaryIntKt#abs(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0") "tricky.TernaryIntKt#abs(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#abs(I)I:0") "tricky.TernaryIntKt#abs(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#asOperand(II)I:0" ["tricky.TernaryIntKt#asOperand(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0") "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0") "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#asOperand(II)I:0") "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#clampBelow(I)I:0" ["tricky.TernaryIntKt#clampBelow(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0") "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0") "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#clampBelow(I)I:0") "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#compoundArm(I)I:0" ["tricky.TernaryIntKt#compoundArm(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0") "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0") "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#compoundArm(I)I:0") "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#constArms(I)I:0" ["tricky.TernaryIntKt#constArms(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0") "tricky.TernaryIntKt#constArms(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0") "tricky.TernaryIntKt#constArms(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#constArms(I)I:0") "tricky.TernaryIntKt#constArms(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#max(II)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#max(II)I:0" ["tricky.TernaryIntKt#max(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0") "tricky.TernaryIntKt#max(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#max(II)I") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#max(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#max(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#max(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#max(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#max(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0") "tricky.TernaryIntKt#max(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#max(II)I:0") "tricky.TernaryIntKt#max(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#max(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#min(II)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#min(II)I:0" ["tricky.TernaryIntKt#min(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0") "tricky.TernaryIntKt#min(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#min(II)I") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#min(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#min(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#min(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#min(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#min(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0") "tricky.TernaryIntKt#min(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#min(II)I:0") "tricky.TernaryIntKt#min(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#min(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#onFlag(ZII)I:0" ["tricky.TernaryIntKt#onFlag(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0") "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I" (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I" (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0") "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#onFlag(ZII)I:0") "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#selectEq(IIII)I:0" ["tricky.TernaryIntKt#selectEq(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0") "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I" (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I" (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0") "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectEq(IIII)I:0") "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#selectLe(II)I:0" ["tricky.TernaryIntKt#selectLe(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0") "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0") "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectLe(II)I:0") "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#selectNe(II)I:0" ["tricky.TernaryIntKt#selectNe(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0") "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I" (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0") "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#selectNe(II)I:0") "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_active_leaf "active:tricky.TernaryIntKt#stackNames(I)I:0" ["tricky.TernaryIntKt#stackNames(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0") "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I" (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0") "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryIntKt#stackNames(I)I:0") "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I" _root_.tricky.TernaryIntKt.abs

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I" _root_.tricky.TernaryIntKt.asOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I" _root_.tricky.TernaryIntKt.clampBelow

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I" _root_.tricky.TernaryIntKt.compoundArm

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I" _root_.tricky.TernaryIntKt.constArms

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#max(II)I" _root_.tricky.TernaryIntKt.max

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#min(II)I" _root_.tricky.TernaryIntKt.min

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I" _root_.tricky.TernaryIntKt.onFlag

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I" _root_.tricky.TernaryIntKt.selectEq

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I" _root_.tricky.TernaryIntKt.selectLe

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I" _root_.tricky.TernaryIntKt.selectNe

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I" _root_.tricky.TernaryIntKt.stackNames

-- tv-method: "tricky.TernaryIntKt#abs(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.abs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#abs(I)I" _root_.tricky.TernaryIntKt.abs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#asOperand(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.asOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#asOperand(II)I" _root_.tricky.TernaryIntKt.asOperand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#clampBelow(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.clampBelow.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#clampBelow(I)I" _root_.tricky.TernaryIntKt.clampBelow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#compoundArm(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ixor,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.compoundArm.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#compoundArm(I)I" _root_.tricky.TernaryIntKt.compoundArm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#constArms(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.constArms.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#constArms(I)I" _root_.tricky.TernaryIntKt.constArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#max(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.max.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#max(II)I" _root_.tricky.TernaryIntKt.max [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#min(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.min.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#min(II)I" _root_.tricky.TernaryIntKt.min [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#onFlag(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryIntKt.onFlag.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#onFlag(ZII)I" _root_.tricky.TernaryIntKt.onFlag [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#selectEq(IIII)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.selectEq.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#selectEq(IIII)I" _root_.tricky.TernaryIntKt.selectEq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#selectLe(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.imul,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.selectLe.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#selectLe(II)I" _root_.tricky.TernaryIntKt.selectLe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#selectNe(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.load,op.icmpeq,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.selectNe.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#selectNe(II)I" _root_.tricky.TernaryIntKt.selectNe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryIntKt#stackNames(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.icmple,op.imul,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryIntKt.stackNames.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryIntKt#stackNames(I)I" _root_.tricky.TernaryIntKt.stackNames [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
