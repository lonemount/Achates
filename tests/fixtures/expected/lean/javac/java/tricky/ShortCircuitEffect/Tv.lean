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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#andWrite([II)I:0" ["tricky.ShortCircuitEffect#andWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0") "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0") "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#andWrite([II)I:0") "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0" ["tricky.ShortCircuitEffect#branchOnWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0") "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0") "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#branchOnWrite([II)I:0") "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#countWhile([II)I:0" ["tricky.ShortCircuitEffect#countWhile([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0") "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0") "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#countWhile([II)I:0") "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0" ["tricky.ShortCircuitEffect#guardedDivide(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0") "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0") "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedDivide(II)Z:0") "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0" ["tricky.ShortCircuitEffect#guardedRem(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0") "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0") "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#guardedRem(II)Z:0") "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0" ["tricky.ShortCircuitEffect#inRangePositive([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0") "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0") "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#inRangePositive([II)Z:0") "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#nested([III)Z:0" ["tricky.ShortCircuitEffect#nested([III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0") "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0") "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#nested([III)Z:0") "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#notAnd([II)I:0" ["tricky.ShortCircuitEffect#notAnd([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0") "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0") "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#notAnd([II)I:0") "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#orWrite([II)Z:0" ["tricky.ShortCircuitEffect#orWrite([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0") "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0") "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#orWrite([II)Z:0") "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0" ["tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0") "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0") "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z:0") "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0" ["tricky.ShortCircuitEffect#ternaryWrite([IZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0") "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I" (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0") "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#ternaryWrite([IZ)I:0") "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#unguarded(II)Z:0" ["tricky.ShortCircuitEffect#unguarded(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0") "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0") "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#unguarded(II)Z:0") "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0" ["tricky.ShortCircuitEffect#writeBool([ZII)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0") "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0") "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#writeBool([ZII)Z:0") "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0" ["tricky.ShortCircuitEffect#wrongOrder([II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0") "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z" (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0") "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitEffect#wrongOrder([II)Z:0") "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitEffect.countWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ShortCircuitEffect.countWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitEffect.countWhile.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I" _root_.tricky.ShortCircuitEffect.andWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffect.branchOnWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I" _root_.tricky.ShortCircuitEffect.countWhile

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z" _root_.tricky.ShortCircuitEffect.guardedDivide

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z" _root_.tricky.ShortCircuitEffect.guardedRem

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffect.inRangePositive

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z" _root_.tricky.ShortCircuitEffect.nested

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I" _root_.tricky.ShortCircuitEffect.notAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z" _root_.tricky.ShortCircuitEffect.orWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffect.outOfRangeOrZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffect.ternaryWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z" _root_.tricky.ShortCircuitEffect.unguarded

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffect.writeBool

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffect.wrongOrder

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#andWrite([II)I" _root_.tricky.ShortCircuitEffect.andWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#andWrite([II)I" _root_.tricky.ShortCircuitEffect.andWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#andWrite([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.andWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#andWrite([II)I" _root_.tricky.ShortCircuitEffect.andWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffect.branchOnWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffect.branchOnWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#branchOnWrite([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.branchOnWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#branchOnWrite([II)I" _root_.tricky.ShortCircuitEffect.branchOnWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#countWhile([II)I" _root_.tricky.ShortCircuitEffect.countWhile _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#countWhile([II)I" _root_.tricky.ShortCircuitEffect.countWhile _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#countWhile([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.countWhile.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#countWhile([II)I" _root_.tricky.ShortCircuitEffect.countWhile [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitEffect#guardedDivide(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.icmpne,op.idiv,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.guardedDivide.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#guardedDivide(II)Z" _root_.tricky.ShortCircuitEffect.guardedDivide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitEffect#guardedRem(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.irem,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.guardedRem.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#guardedRem(II)Z" _root_.tricky.ShortCircuitEffect.guardedRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffect.inRangePositive _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffect.inRangePositive _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#inRangePositive([II)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpge,op.icmpgt,op.icmplt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.inRangePositive.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#inRangePositive([II)Z" _root_.tricky.ShortCircuitEffect.inRangePositive [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#nested([III)Z" _root_.tricky.ShortCircuitEffect.nested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#nested([III)Z" _root_.tricky.ShortCircuitEffect.nested _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#nested([III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpgt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.nested.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#nested([III)Z" _root_.tricky.ShortCircuitEffect.nested [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#notAnd([II)I" _root_.tricky.ShortCircuitEffect.notAnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#notAnd([II)I" _root_.tricky.ShortCircuitEffect.notAnd _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#notAnd([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.notAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#notAnd([II)I" _root_.tricky.ShortCircuitEffect.notAnd [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#orWrite([II)Z" _root_.tricky.ShortCircuitEffect.orWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#orWrite([II)Z" _root_.tricky.ShortCircuitEffect.orWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#orWrite([II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,expr.unop,op.icmpge,op.icmple,op.ineg,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.orWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#orWrite([II)Z" _root_.tricky.ShortCircuitEffect.orWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffect.outOfRangeOrZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffect.outOfRangeOrZero _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpge,op.icmplt,op.icmpne,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.outOfRangeOrZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#outOfRangeOrZero([II)Z" _root_.tricky.ShortCircuitEffect.outOfRangeOrZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffect.ternaryWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffect.ternaryWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#ternaryWrite([IZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.ternaryWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#ternaryWrite([IZ)I" _root_.tricky.ShortCircuitEffect.ternaryWrite [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitEffect#unguarded(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.idiv,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.unguarded.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#unguarded(II)Z" _root_.tricky.ShortCircuitEffect.unguarded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffect.writeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffect.writeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#writeBool([ZII)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpgt,op.icmplt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.writeBool.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#writeBool([ZII)Z" _root_.tricky.ShortCircuitEffect.writeBool [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffect.wrongOrder _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitEffect#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffect.wrongOrder _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ShortCircuitEffect#wrongOrder([II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpgt,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ShortCircuitEffect.wrongOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitEffect#wrongOrder([II)Z" _root_.tricky.ShortCircuitEffect.wrongOrder [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
