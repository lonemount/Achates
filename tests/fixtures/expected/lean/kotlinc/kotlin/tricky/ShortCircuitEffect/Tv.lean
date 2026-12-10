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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0" ["tricky.ShortCircuitEffectKt#andWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0") "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0") "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#andWrite([II)I:0") "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0" ["tricky.ShortCircuitEffectKt#branchOnWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0") "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0") "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#branchOnWrite([II)I:0") "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0" ["tricky.ShortCircuitEffectKt#countWhile([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0") "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0") "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#countWhile([II)I:0") "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0" ["tricky.ShortCircuitEffectKt#guardedDivide(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0") "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0") "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedDivide(II)Z:0") "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0" ["tricky.ShortCircuitEffectKt#guardedRem(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0") "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0") "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#guardedRem(II)Z:0") "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0" ["tricky.ShortCircuitEffectKt#inRangePositive([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0") "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0") "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#inRangePositive([II)Z:0") "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#nested([III)Z:0" ["tricky.ShortCircuitEffectKt#nested([III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0") "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0") "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#nested([III)Z:0") "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0" ["tricky.ShortCircuitEffectKt#notAnd([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0") "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0") "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#notAnd([II)I:0") "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0" ["tricky.ShortCircuitEffectKt#orWrite([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0") "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0") "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#orWrite([II)Z:0") "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0" ["tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0") "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0") "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z:0") "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0" ["tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0") "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0") "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I:0") "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0" ["tricky.ShortCircuitEffectKt#unguarded(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0") "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0") "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#unguarded(II)Z:0") "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0" ["tricky.ShortCircuitEffectKt#writeBool([ZII)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0") "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0") "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#writeBool([ZII)Z:0") "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0" ["tricky.ShortCircuitEffectKt#wrongOrder([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0") "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0") "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffectKt#wrongOrder([II)Z:0") "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitEffectKt.countWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ShortCircuitEffectKt.countWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitEffectKt.countWhile.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I" _root_.tricky.ShortCircuitEffectKt.andWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffectKt.branchOnWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I" _root_.tricky.ShortCircuitEffectKt.countWhile

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z" _root_.tricky.ShortCircuitEffectKt.guardedDivide

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z" _root_.tricky.ShortCircuitEffectKt.guardedRem

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffectKt.inRangePositive

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z" _root_.tricky.ShortCircuitEffectKt.nested

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I" _root_.tricky.ShortCircuitEffectKt.notAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z" _root_.tricky.ShortCircuitEffectKt.orWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffectKt.outOfRangeOrZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffectKt.ternaryWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z" _root_.tricky.ShortCircuitEffectKt.unguarded

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffectKt.writeBool

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffectKt.wrongOrder

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#andWrite([II)I" _root_.tricky.ShortCircuitEffectKt.andWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#andWrite([II)I" _root_.tricky.ShortCircuitEffectKt.andWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#andWrite([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.andWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#andWrite([II)I" _root_.tricky.ShortCircuitEffectKt.andWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffectKt.branchOnWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffectKt.branchOnWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#branchOnWrite([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.branchOnWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffectKt.branchOnWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#countWhile([II)I" _root_.tricky.ShortCircuitEffectKt.countWhile _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#countWhile([II)I" _root_.tricky.ShortCircuitEffectKt.countWhile _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#countWhile([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.countWhile.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#countWhile([II)I" _root_.tricky.ShortCircuitEffectKt.countWhile [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitEffectKt#guardedDivide(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.icmpne,op.idiv,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.guardedDivide.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedDivide(II)Z" _root_.tricky.ShortCircuitEffectKt.guardedDivide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitEffectKt#guardedRem(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.irem,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.guardedRem.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#guardedRem(II)Z" _root_.tricky.ShortCircuitEffectKt.guardedRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffectKt.inRangePositive _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffectKt.inRangePositive _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#inRangePositive([II)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpge,op.icmpgt,op.icmplt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.inRangePositive.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffectKt.inRangePositive [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#nested([III)Z" _root_.tricky.ShortCircuitEffectKt.nested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#nested([III)Z" _root_.tricky.ShortCircuitEffectKt.nested _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#nested([III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpgt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.nested.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#nested([III)Z" _root_.tricky.ShortCircuitEffectKt.nested [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#notAnd([II)I" _root_.tricky.ShortCircuitEffectKt.notAnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#notAnd([II)I" _root_.tricky.ShortCircuitEffectKt.notAnd _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#notAnd([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.notAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#notAnd([II)I" _root_.tricky.ShortCircuitEffectKt.notAnd [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#orWrite([II)Z" _root_.tricky.ShortCircuitEffectKt.orWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#orWrite([II)Z" _root_.tricky.ShortCircuitEffectKt.orWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#orWrite([II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,expr.unop,op.icmpge,op.icmple,op.ineg,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.orWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#orWrite([II)Z" _root_.tricky.ShortCircuitEffectKt.orWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffectKt.outOfRangeOrZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffectKt.outOfRangeOrZero _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpge,op.icmplt,op.icmpne,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.outOfRangeOrZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffectKt.outOfRangeOrZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffectKt.ternaryWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffectKt.ternaryWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.ternaryWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffectKt.ternaryWrite [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitEffectKt#unguarded(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.idiv,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.unguarded.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#unguarded(II)Z" _root_.tricky.ShortCircuitEffectKt.unguarded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffectKt.writeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffectKt.writeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#writeBool([ZII)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpgt,op.icmplt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.writeBool.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffectKt.writeBool [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffectKt.wrongOrder _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffectKt#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffectKt.wrongOrder _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffectKt#wrongOrder([II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpgt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffectKt.wrongOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffectKt#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffectKt.wrongOrder [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
