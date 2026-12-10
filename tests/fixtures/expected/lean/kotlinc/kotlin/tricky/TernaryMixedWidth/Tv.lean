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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_active_leaf "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0" ["tricky.TernaryMixedWidthKt#constArms(Z)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0") "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0") "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#constArms(Z)J:0") "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_active_leaf "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0" ["tricky.TernaryMixedWidthKt#intLong(ZIJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0") "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0") "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#intLong(ZIJ)J:0") "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_active_leaf "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0" ["tricky.TernaryMixedWidthKt#longInt(ZJI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0") "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0") "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#longInt(ZJI)J:0") "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_active_leaf "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0" ["tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0") "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0") "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#mixedCondition(IJ)J:0") "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_active_leaf "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0" ["tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0") "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0") "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowed(ZIJ)I:0") "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_active_leaf "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0" ["tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0") "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0") "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#narrowedSum(IJ)I:0") "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_active_leaf "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0" ["tricky.TernaryMixedWidthKt#sumArms(IIJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0") "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J" (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0") "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryMixedWidthKt#sumArms(IIJ)J:0") "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J" _root_.tricky.TernaryMixedWidthKt.constArms

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J" _root_.tricky.TernaryMixedWidthKt.intLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J" _root_.tricky.TernaryMixedWidthKt.longInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J" _root_.tricky.TernaryMixedWidthKt.mixedCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I" _root_.tricky.TernaryMixedWidthKt.narrowed

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I" _root_.tricky.TernaryMixedWidthKt.narrowedSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J" _root_.tricky.TernaryMixedWidthKt.sumArms

-- tv-method: "tricky.TernaryMixedWidthKt#constArms(Z)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.TernaryMixedWidthKt.constArms.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryMixedWidthKt#constArms(Z)J" _root_.tricky.TernaryMixedWidthKt.constArms [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryMixedWidthKt#intLong(ZIJ)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2l,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.TernaryMixedWidthKt.intLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryMixedWidthKt#intLong(ZIJ)J" _root_.tricky.TernaryMixedWidthKt.intLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryMixedWidthKt#longInt(ZJI)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2l,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.TernaryMixedWidthKt.longInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryMixedWidthKt#longInt(ZJI)J" _root_.tricky.TernaryMixedWidthKt.longInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2l,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryMixedWidthKt.mixedCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J" _root_.tricky.TernaryMixedWidthKt.mixedCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2l,op.icmpeq,op.l2i,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.TernaryMixedWidthKt.narrowed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I" _root_.tricky.TernaryMixedWidthKt.narrowed [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.l2i,op.ladd,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryMixedWidthKt.narrowedSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I" _root_.tricky.TernaryMixedWidthKt.narrowedSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryMixedWidthKt#sumArms(IIJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.conv,expr.load,op.i2l,op.icmpge,op.ladd,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryMixedWidthKt.sumArms.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryMixedWidthKt#sumArms(IIJ)J" _root_.tricky.TernaryMixedWidthKt.sumArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
