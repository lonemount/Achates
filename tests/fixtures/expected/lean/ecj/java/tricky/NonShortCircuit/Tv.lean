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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuit#and(ZZ)Z:0" ["tricky.NonShortCircuit#and(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0") "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0") "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#and(ZZ)Z:0") "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuit#andAssign(ZI)Z:0" ["tricky.NonShortCircuit#andAssign(ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0") "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z" (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z" (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0") "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#andAssign(ZI)Z:0") "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuit#anyNegative(II)Z:0" ["tricky.NonShortCircuit#anyNegative(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0") "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z" (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z" (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0") "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#anyNegative(II)Z:0") "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuit#bothPositive(II)Z:0" ["tricky.NonShortCircuit#bothPositive(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0") "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z" (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z" (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0") "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#bothPositive(II)Z:0") "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_active_leaf "active:tricky.NonShortCircuit#effectAnd(I)I:0" ["tricky.NonShortCircuit#effectAnd(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0") "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I" (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I" (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0") "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectAnd(I)I:0") "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_active_leaf "active:tricky.NonShortCircuit#effectOr(I)I:0" ["tricky.NonShortCircuit#effectOr(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0") "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I" (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I" (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0") "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#effectOr(I)I:0") "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuit#or(ZZ)Z:0" ["tricky.NonShortCircuit#or(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0") "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0") "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#or(ZZ)Z:0") "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_active_leaf "active:tricky.NonShortCircuit#xor(ZZ)Z:0" ["tricky.NonShortCircuit#xor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0") "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z" (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0") "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NonShortCircuit#xor(ZZ)Z:0") "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z" _root_.tricky.NonShortCircuit.and

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z" _root_.tricky.NonShortCircuit.andAssign

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z" _root_.tricky.NonShortCircuit.anyNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z" _root_.tricky.NonShortCircuit.bothPositive

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I" _root_.tricky.NonShortCircuit.effectAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I" _root_.tricky.NonShortCircuit.effectOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z" _root_.tricky.NonShortCircuit.or

achates_tv_scalar_entry _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z" _root_.tricky.NonShortCircuit.xor

-- tv-method: "tricky.NonShortCircuit#and(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuit.and.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#and(ZZ)Z" _root_.tricky.NonShortCircuit.and [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuit#andAssign(ZI)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpge,op.icmple,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuit.andAssign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#andAssign(ZI)Z" _root_.tricky.NonShortCircuit.andAssign [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuit#anyNegative(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.ior,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuit.anyNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#anyNegative(II)Z" _root_.tricky.NonShortCircuit.anyNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuit#bothPositive(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuit.bothPositive.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#bothPositive(II)Z" _root_.tricky.NonShortCircuit.bothPositive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuit#effectAnd(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.iand,op.icmpeq,op.icmple,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NonShortCircuit.effectAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#effectAnd(I)I" _root_.tricky.NonShortCircuit.effectAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuit#effectOr(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmple,op.ineg,op.ior,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NonShortCircuit.effectOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#effectOr(I)I" _root_.tricky.NonShortCircuit.effectOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuit#or(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuit.or.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#or(ZZ)Z" _root_.tricky.NonShortCircuit.or [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NonShortCircuit#xor(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.NonShortCircuit.xor.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NonShortCircuit#xor(ZZ)Z" _root_.tricky.NonShortCircuit.xor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
