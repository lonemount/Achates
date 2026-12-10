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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#bigConst(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#eq(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#ge(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#gt(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#intLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#le(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#lt(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#ne(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongCmpKt#zeroRight(J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#bigConst(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#eq(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#ge(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#gt(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#intLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#le(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#lt(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#ne(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongCmpKt#zeroRight(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I"

achates_tv_active_leaf "active:spec.LongCmpKt#bigConst(J)I:0" ["spec.LongCmpKt#bigConst(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0") "spec.LongCmpKt#bigConst(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I" (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I" (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0") "spec.LongCmpKt#bigConst(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#bigConst(J)I:0") "spec.LongCmpKt#bigConst(J)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#eq(JJ)I:0" ["spec.LongCmpKt#eq(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0") "spec.LongCmpKt#eq(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0") "spec.LongCmpKt#eq(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#eq(JJ)I:0") "spec.LongCmpKt#eq(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#ge(JJ)I:0" ["spec.LongCmpKt#ge(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0") "spec.LongCmpKt#ge(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0") "spec.LongCmpKt#ge(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ge(JJ)I:0") "spec.LongCmpKt#ge(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#gt(JJ)I:0" ["spec.LongCmpKt#gt(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0") "spec.LongCmpKt#gt(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0") "spec.LongCmpKt#gt(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#gt(JJ)I:0") "spec.LongCmpKt#gt(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#intLong(IJ)I:0" ["spec.LongCmpKt#intLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0") "spec.LongCmpKt#intLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I" (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I" (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0") "spec.LongCmpKt#intLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#intLong(IJ)I:0") "spec.LongCmpKt#intLong(IJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#le(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#le(JJ)I:0" ["spec.LongCmpKt#le(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0") "spec.LongCmpKt#le(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#le(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#le(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#le(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#le(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#le(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#le(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0") "spec.LongCmpKt#le(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#le(JJ)I:0") "spec.LongCmpKt#le(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#le(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#lt(JJ)I:0" ["spec.LongCmpKt#lt(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0") "spec.LongCmpKt#lt(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0") "spec.LongCmpKt#lt(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#lt(JJ)I:0") "spec.LongCmpKt#lt(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_active_leaf "active:spec.LongCmpKt#ltBool(JJ)Z:0" ["spec.LongCmpKt#ltBool(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0") "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z" (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z" (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0") "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ltBool(JJ)Z:0") "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_active_leaf "active:spec.LongCmpKt#maxLong(JJ)J:0" ["spec.LongCmpKt#maxLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0") "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J" (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J" (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0") "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#maxLong(JJ)J:0") "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#ne(JJ)I:0" ["spec.LongCmpKt#ne(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0") "spec.LongCmpKt#ne(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0") "spec.LongCmpKt#ne(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#ne(JJ)I:0") "spec.LongCmpKt#ne(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#viaInt(JJ)I:0" ["spec.LongCmpKt#viaInt(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0") "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0") "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaInt(JJ)I:0") "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_active_leaf "active:spec.LongCmpKt#viaLong(JJ)I:0" ["spec.LongCmpKt#viaLong(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0") "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I" (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0") "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#viaLong(JJ)I:0") "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I"

achates_tv_active_leaf "active:spec.LongCmpKt#zeroRight(J)I:0" ["spec.LongCmpKt#zeroRight(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0") "spec.LongCmpKt#zeroRight(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I" (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I" (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I"

achates_tv_route_record _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0") "spec.LongCmpKt#zeroRight(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongCmpKt#zeroRight(J)I:0") "spec.LongCmpKt#zeroRight(J)I"

achates_tv_words _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I" _root_.spec.LongCmpKt.bigConst

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I" _root_.spec.LongCmpKt.eq

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I" _root_.spec.LongCmpKt.ge

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I" _root_.spec.LongCmpKt.gt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I" _root_.spec.LongCmpKt.intLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#le(JJ)I" _root_.spec.LongCmpKt.le

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I" _root_.spec.LongCmpKt.lt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z" _root_.spec.LongCmpKt.ltBool

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J" _root_.spec.LongCmpKt.maxLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I" _root_.spec.LongCmpKt.ne

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I" _root_.spec.LongCmpKt.viaInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I" _root_.spec.LongCmpKt.viaLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I" _root_.spec.LongCmpKt.zeroRight

-- tv-method: "spec.LongCmpKt#bigConst(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.bigConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#bigConst(J)I" _root_.spec.LongCmpKt.bigConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#eq(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.eq.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#eq(JJ)I" _root_.spec.LongCmpKt.eq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#ge(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.ge.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#ge(JJ)I" _root_.spec.LongCmpKt.ge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#gt(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.gt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#gt(JJ)I" _root_.spec.LongCmpKt.gt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#intLong(IJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.icmplt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.intLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#intLong(IJ)I" _root_.spec.LongCmpKt.intLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#le(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.le.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#le(JJ)I" _root_.spec.LongCmpKt.le [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#lt(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.lt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#lt(JJ)I" _root_.spec.LongCmpKt.lt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#ltBool(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.LongCmpKt.ltBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#ltBool(JJ)Z" _root_.spec.LongCmpKt.ltBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#maxLong(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.maxLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#maxLong(JJ)J" _root_.spec.LongCmpKt.maxLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#ne(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.ne.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#ne(JJ)I" _root_.spec.LongCmpKt.ne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#viaInt(JJ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.l2i,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.viaInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#viaInt(JJ)I" _root_.spec.LongCmpKt.viaInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#viaLong(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.viaLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#viaLong(JJ)I" _root_.spec.LongCmpKt.viaLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongCmpKt#zeroRight(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongCmpKt.zeroRight.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongCmpKt#zeroRight(J)I" _root_.spec.LongCmpKt.zeroRight [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
