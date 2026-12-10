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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#bigConst(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#eq(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#ge(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#gt(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#intLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#le(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#lt(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#ltBool(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#maxLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#ne(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#viaInt(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#viaLong(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmp#zeroRight(J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#bigConst(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#eq(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#ge(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#gt(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#intLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#le(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#lt(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#ltBool(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#maxLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#ne(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#viaInt(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#viaLong(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmp#zeroRight(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#bigConst(J)I"

achates_tv_active_leaf "active:spec.LongCmp#bigConst(J)I:0" ["spec.LongCmp#bigConst(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0") "spec.LongCmp#bigConst(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#bigConst(J)I") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#bigConst(J)I" (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#bigConst(J)I" (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#bigConst(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#bigConst(J)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#bigConst(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0") "spec.LongCmp#bigConst(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#bigConst(J)I:0") "spec.LongCmp#bigConst(J)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#bigConst(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#eq(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#eq(JJ)I:0" ["spec.LongCmp#eq(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0") "spec.LongCmp#eq(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#eq(JJ)I") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#eq(JJ)I" (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#eq(JJ)I" (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#eq(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#eq(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#eq(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0") "spec.LongCmp#eq(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#eq(JJ)I:0") "spec.LongCmp#eq(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#eq(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#ge(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#ge(JJ)I:0" ["spec.LongCmp#ge(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0") "spec.LongCmp#ge(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#ge(JJ)I") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#ge(JJ)I" (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#ge(JJ)I" (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#ge(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#ge(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#ge(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0") "spec.LongCmp#ge(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ge(JJ)I:0") "spec.LongCmp#ge(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#ge(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#gt(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#gt(JJ)I:0" ["spec.LongCmp#gt(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0") "spec.LongCmp#gt(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#gt(JJ)I") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#gt(JJ)I" (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#gt(JJ)I" (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#gt(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#gt(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#gt(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0") "spec.LongCmp#gt(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#gt(JJ)I:0") "spec.LongCmp#gt(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#gt(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#intLong(IJ)I"

achates_tv_active_leaf "active:spec.LongCmp#intLong(IJ)I:0" ["spec.LongCmp#intLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0") "spec.LongCmp#intLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#intLong(IJ)I") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#intLong(IJ)I" (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#intLong(IJ)I" (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#intLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#intLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#intLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0") "spec.LongCmp#intLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#intLong(IJ)I:0") "spec.LongCmp#intLong(IJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#intLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#le(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#le(JJ)I:0" ["spec.LongCmp#le(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0") "spec.LongCmp#le(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#le(JJ)I") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#le(JJ)I" (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#le(JJ)I" (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#le(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#le(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#le(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0") "spec.LongCmp#le(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#le(JJ)I:0") "spec.LongCmp#le(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#le(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#lt(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#lt(JJ)I:0" ["spec.LongCmp#lt(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0") "spec.LongCmp#lt(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#lt(JJ)I") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#lt(JJ)I" (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#lt(JJ)I" (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#lt(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#lt(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#lt(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0") "spec.LongCmp#lt(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#lt(JJ)I:0") "spec.LongCmp#lt(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#lt(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z"

achates_tv_active_leaf "active:spec.LongCmp#ltBool(JJ)Z:0" ["spec.LongCmp#ltBool(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0") "spec.LongCmp#ltBool(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z" (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z" (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0") "spec.LongCmp#ltBool(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ltBool(JJ)Z:0") "spec.LongCmp#ltBool(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J"

achates_tv_active_leaf "active:spec.LongCmp#maxLong(JJ)J:0" ["spec.LongCmp#maxLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0") "spec.LongCmp#maxLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J" (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J" (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0") "spec.LongCmp#maxLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#maxLong(JJ)J:0") "spec.LongCmp#maxLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#ne(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#ne(JJ)I:0" ["spec.LongCmp#ne(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0") "spec.LongCmp#ne(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#ne(JJ)I") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#ne(JJ)I" (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#ne(JJ)I" (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#ne(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#ne(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#ne(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0") "spec.LongCmp#ne(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#ne(JJ)I:0") "spec.LongCmp#ne(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#ne(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#viaInt(JJ)I:0" ["spec.LongCmp#viaInt(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0") "spec.LongCmp#viaInt(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I" (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I" (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0") "spec.LongCmp#viaInt(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaInt(JJ)I:0") "spec.LongCmp#viaInt(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I"

achates_tv_active_leaf "active:spec.LongCmp#viaLong(JJ)I:0" ["spec.LongCmp#viaLong(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0") "spec.LongCmp#viaLong(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I" (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I" (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0") "spec.LongCmp#viaLong(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#viaLong(JJ)I:0") "spec.LongCmp#viaLong(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmp#zeroRight(J)I"

achates_tv_active_leaf "active:spec.LongCmp#zeroRight(J)I:0" ["spec.LongCmp#zeroRight(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0") "spec.LongCmp#zeroRight(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmp#zeroRight(J)I") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmp#zeroRight(J)I" (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmp#zeroRight(J)I" (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmp#zeroRight(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmp#zeroRight(J)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmp#zeroRight(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0") "spec.LongCmp#zeroRight(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmp#zeroRight(J)I:0") "spec.LongCmp#zeroRight(J)I"

achates_tv_words _root_.Ir.doc "spec.LongCmp#zeroRight(J)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#bigConst(J)I" _root_.spec.LongCmp.bigConst

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#eq(JJ)I" _root_.spec.LongCmp.eq

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#ge(JJ)I" _root_.spec.LongCmp.ge

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#gt(JJ)I" _root_.spec.LongCmp.gt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#intLong(IJ)I" _root_.spec.LongCmp.intLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#le(JJ)I" _root_.spec.LongCmp.le

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#lt(JJ)I" _root_.spec.LongCmp.lt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z" _root_.spec.LongCmp.ltBool

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J" _root_.spec.LongCmp.maxLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#ne(JJ)I" _root_.spec.LongCmp.ne

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I" _root_.spec.LongCmp.viaInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I" _root_.spec.LongCmp.viaLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmp#zeroRight(J)I" _root_.spec.LongCmp.zeroRight

-- tv-method: "spec.LongCmp#bigConst(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.bigConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#bigConst(J)I" _root_.spec.LongCmp.bigConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#eq(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.eq.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#eq(JJ)I" _root_.spec.LongCmp.eq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#ge(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.ge.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#ge(JJ)I" _root_.spec.LongCmp.ge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#gt(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.gt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#gt(JJ)I" _root_.spec.LongCmp.gt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#intLong(IJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.icmplt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.intLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#intLong(IJ)I" _root_.spec.LongCmp.intLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#le(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.le.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#le(JJ)I" _root_.spec.LongCmp.le [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#lt(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.lt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#lt(JJ)I" _root_.spec.LongCmp.lt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#ltBool(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.LongCmp.ltBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#ltBool(JJ)Z" _root_.spec.LongCmp.ltBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#maxLong(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.maxLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#maxLong(JJ)J" _root_.spec.LongCmp.maxLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#ne(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.ne.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#ne(JJ)I" _root_.spec.LongCmp.ne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#viaInt(JJ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.l2i,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.viaInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#viaInt(JJ)I" _root_.spec.LongCmp.viaInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#viaLong(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.viaLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#viaLong(JJ)I" _root_.spec.LongCmp.viaLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmp#zeroRight(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmp.zeroRight.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmp#zeroRight(J)I" _root_.spec.LongCmp.zeroRight [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
