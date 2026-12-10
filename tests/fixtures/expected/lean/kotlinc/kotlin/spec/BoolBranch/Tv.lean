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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#pick(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranchKt#two(ZZ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#pick(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranchKt#two(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_active_leaf "active:spec.BoolBranchKt#cmpInt(II)Z:0" ["spec.BoolBranchKt#cmpInt(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0") "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z" (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z" (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0") "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpInt(II)Z:0") "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_active_leaf "active:spec.BoolBranchKt#cmpLong(JJ)Z:0" ["spec.BoolBranchKt#cmpLong(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0") "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z" (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z" (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0") "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpLong(JJ)Z:0") "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_active_leaf "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0" ["spec.BoolBranchKt#cmpMixed(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0") "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z" (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z" (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0") "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cmpMixed(IJ)Z:0") "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_active_leaf "active:spec.BoolBranchKt#cond(ZJ)I:0" ["spec.BoolBranchKt#cond(ZJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0") "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I" (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I" (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0") "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#cond(ZJ)I:0") "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_active_leaf "active:spec.BoolBranchKt#eitherNeg(II)Z:0" ["spec.BoolBranchKt#eitherNeg(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0") "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z" (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z" (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0") "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#eitherNeg(II)Z:0") "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_active_leaf "active:spec.BoolBranchKt#loopWhile(ZI)I:0" ["spec.BoolBranchKt#loopWhile(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0") "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I" (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I" (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0") "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#loopWhile(ZI)I:0") "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_active_leaf "active:spec.BoolBranchKt#passThroughIf(Z)Z:0" ["spec.BoolBranchKt#passThroughIf(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0") "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z" (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z" (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0") "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#passThroughIf(Z)Z:0") "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.BoolBranchKt#pick(ZII)I:0" ["spec.BoolBranchKt#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0") "spec.BoolBranchKt#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I" (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I" (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0") "spec.BoolBranchKt#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pick(ZII)I:0") "spec.BoolBranchKt#pick(ZII)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_active_leaf "active:spec.BoolBranchKt#pickNot(ZII)I:0" ["spec.BoolBranchKt#pickNot(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0") "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I" (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I" (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0") "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#pickNot(ZII)I:0") "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_active_leaf "active:spec.BoolBranchKt#rangeCheck(III)Z:0" ["spec.BoolBranchKt#rangeCheck(III)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0") "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z" (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z" (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0") "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#rangeCheck(III)Z:0") "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I"

achates_tv_active_leaf "active:spec.BoolBranchKt#two(ZZ)I:0" ["spec.BoolBranchKt#two(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0") "spec.BoolBranchKt#two(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I" (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I" (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0") "spec.BoolBranchKt#two(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranchKt#two(ZZ)I:0") "spec.BoolBranchKt#two(ZZ)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranchKt.loopWhile.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z" _root_.spec.BoolBranchKt.cmpInt

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z" _root_.spec.BoolBranchKt.cmpLong

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z" _root_.spec.BoolBranchKt.cmpMixed

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I" _root_.spec.BoolBranchKt.cond

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z" _root_.spec.BoolBranchKt.eitherNeg

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I" _root_.spec.BoolBranchKt.loopWhile

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z" _root_.spec.BoolBranchKt.passThroughIf

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I" _root_.spec.BoolBranchKt.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I" _root_.spec.BoolBranchKt.pickNot

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z" _root_.spec.BoolBranchKt.rangeCheck

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I" _root_.spec.BoolBranchKt.two

-- tv-method: "spec.BoolBranchKt#cmpInt(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.cmpInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#cmpInt(II)Z" _root_.spec.BoolBranchKt.cmpInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#cmpLong(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmplt,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.cmpLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#cmpLong(JJ)Z" _root_.spec.BoolBranchKt.cmpLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#cmpMixed(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpeq,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.cmpMixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#cmpMixed(IJ)Z" _root_.spec.BoolBranchKt.cmpMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#cond(ZJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.icmpne,op.lcmp,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.cond.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#cond(ZJ)I" _root_.spec.BoolBranchKt.cond [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#eitherNeg(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.eitherNeg.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#eitherNeg(II)Z" _root_.spec.BoolBranchKt.eitherNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#loopWhile(ZI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmpge,op.icmple,op.ineg,op.ofBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.loopWhile.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#loopWhile(ZI)I" _root_.spec.BoolBranchKt.loopWhile [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#passThroughIf(Z)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.passThroughIf.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#passThroughIf(Z)Z" _root_.spec.BoolBranchKt.passThroughIf [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#pick(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#pick(ZII)I" _root_.spec.BoolBranchKt.pick [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#pickNot(ZII)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpne,op.isub,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.pickNot.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#pickNot(ZII)I" _root_.spec.BoolBranchKt.pickNot [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#rangeCheck(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmplt,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.rangeCheck.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#rangeCheck(III)Z" _root_.spec.BoolBranchKt.rangeCheck [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranchKt#two(ZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranchKt.two.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranchKt#two(ZZ)I" _root_.spec.BoolBranchKt.two [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
