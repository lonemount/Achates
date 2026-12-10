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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#and(ZZ)Z:0" ["tricky.NonShortCircuitKt#and(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0") "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0") "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#and(ZZ)Z:0") "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0" ["tricky.NonShortCircuitKt#andAssign(ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0") "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0") "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#andAssign(ZI)Z:0") "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0" ["tricky.NonShortCircuitKt#anyNegative(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0") "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0") "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#anyNegative(II)Z:0") "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0" ["tricky.NonShortCircuitKt#bothPositive(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0") "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0") "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#bothPositive(II)Z:0") "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#effectAnd(I)I:0" ["tricky.NonShortCircuitKt#effectAnd(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0") "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I" (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I" (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0") "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectAnd(I)I:0") "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#effectOr(I)I:0" ["tricky.NonShortCircuitKt#effectOr(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0") "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I" (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I" (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0") "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#effectOr(I)I:0") "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#or(ZZ)Z:0" ["tricky.NonShortCircuitKt#or(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0") "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0") "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#or(ZZ)Z:0") "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0" ["tricky.NonShortCircuitKt#xor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0") "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0") "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuitKt#xor(ZZ)Z:0") "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z" _root_.tricky.NonShortCircuitKt.and

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z" _root_.tricky.NonShortCircuitKt.andAssign

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z" _root_.tricky.NonShortCircuitKt.anyNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z" _root_.tricky.NonShortCircuitKt.bothPositive

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I" _root_.tricky.NonShortCircuitKt.effectAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I" _root_.tricky.NonShortCircuitKt.effectOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z" _root_.tricky.NonShortCircuitKt.or

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z" _root_.tricky.NonShortCircuitKt.xor

-- tv-method: "tricky.NonShortCircuitKt#and(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.and.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#and(ZZ)Z" _root_.tricky.NonShortCircuitKt.and [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuitKt#andAssign(ZI)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpge,op.icmple,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.andAssign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#andAssign(ZI)Z" _root_.tricky.NonShortCircuitKt.andAssign [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuitKt#anyNegative(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.ior,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.anyNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#anyNegative(II)Z" _root_.tricky.NonShortCircuitKt.anyNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuitKt#bothPositive(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.bothPositive.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#bothPositive(II)Z" _root_.tricky.NonShortCircuitKt.bothPositive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuitKt#effectAnd(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.iand,op.icmpeq,op.icmple,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.effectAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#effectAnd(I)I" _root_.tricky.NonShortCircuitKt.effectAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuitKt#effectOr(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmple,op.ineg,op.ior,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.effectOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#effectOr(I)I" _root_.tricky.NonShortCircuitKt.effectOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuitKt#or(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.or.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#or(ZZ)Z" _root_.tricky.NonShortCircuitKt.or [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuitKt#xor(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuitKt.xor.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuitKt#xor(ZZ)Z" _root_.tricky.NonShortCircuitKt.xor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
