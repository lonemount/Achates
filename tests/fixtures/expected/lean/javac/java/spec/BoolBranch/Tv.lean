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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#cmpInt(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#cond(ZJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#pick(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#pickNot(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolBranch#two(ZZ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#cmpInt(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#cond(ZJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#pick(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#pickNot(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolBranch#two(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z"

achates_tv_active_leaf "active:spec.BoolBranch#cmpInt(II)Z:0" ["spec.BoolBranch#cmpInt(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0") "spec.BoolBranch#cmpInt(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z" (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z" (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0") "spec.BoolBranch#cmpInt(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpInt(II)Z:0") "spec.BoolBranch#cmpInt(II)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_active_leaf "active:spec.BoolBranch#cmpLong(JJ)Z:0" ["spec.BoolBranch#cmpLong(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0") "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z" (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z" (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0") "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpLong(JJ)Z:0") "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_active_leaf "active:spec.BoolBranch#cmpMixed(IJ)Z:0" ["spec.BoolBranch#cmpMixed(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0") "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z" (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z" (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0") "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cmpMixed(IJ)Z:0") "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I"

achates_tv_active_leaf "active:spec.BoolBranch#cond(ZJ)I:0" ["spec.BoolBranch#cond(ZJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0") "spec.BoolBranch#cond(ZJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I" (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I" (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0") "spec.BoolBranch#cond(ZJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#cond(ZJ)I:0") "spec.BoolBranch#cond(ZJ)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_active_leaf "active:spec.BoolBranch#eitherNeg(II)Z:0" ["spec.BoolBranch#eitherNeg(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0") "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z" (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z" (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0") "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#eitherNeg(II)Z:0") "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_active_leaf "active:spec.BoolBranch#loopWhile(ZI)I:0" ["spec.BoolBranch#loopWhile(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0") "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I" (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I" (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0") "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#loopWhile(ZI)I:0") "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_active_leaf "active:spec.BoolBranch#passThroughIf(Z)Z:0" ["spec.BoolBranch#passThroughIf(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0") "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z" (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z" (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0") "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#passThroughIf(Z)Z:0") "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#pick(ZII)I"

achates_tv_active_leaf "active:spec.BoolBranch#pick(ZII)I:0" ["spec.BoolBranch#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0") "spec.BoolBranch#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#pick(ZII)I") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#pick(ZII)I" (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#pick(ZII)I" (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#pick(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#pick(ZII)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0") "spec.BoolBranch#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pick(ZII)I:0") "spec.BoolBranch#pick(ZII)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#pick(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I"

achates_tv_active_leaf "active:spec.BoolBranch#pickNot(ZII)I:0" ["spec.BoolBranch#pickNot(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0") "spec.BoolBranch#pickNot(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I" (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I" (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0") "spec.BoolBranch#pickNot(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#pickNot(ZII)I:0") "spec.BoolBranch#pickNot(ZII)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_active_leaf "active:spec.BoolBranch#rangeCheck(III)Z:0" ["spec.BoolBranch#rangeCheck(III)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0") "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z" (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z" (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0") "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#rangeCheck(III)Z:0") "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolBranch#two(ZZ)I"

achates_tv_active_leaf "active:spec.BoolBranch#two(ZZ)I:0" ["spec.BoolBranch#two(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0") "spec.BoolBranch#two(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolBranch#two(ZZ)I") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolBranch#two(ZZ)I" (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolBranch#two(ZZ)I" (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolBranch#two(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolBranch#two(ZZ)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolBranch#two(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0") "spec.BoolBranch#two(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolBranch#two(ZZ)I:0") "spec.BoolBranch#two(ZZ)I"

achates_tv_words _root_.Ir.doc "spec.BoolBranch#two(ZZ)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.BoolBranch.loopWhile.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z" _root_.spec.BoolBranch.cmpInt

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z" _root_.spec.BoolBranch.cmpLong

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z" _root_.spec.BoolBranch.cmpMixed

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I" _root_.spec.BoolBranch.cond

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z" _root_.spec.BoolBranch.eitherNeg

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I" _root_.spec.BoolBranch.loopWhile

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z" _root_.spec.BoolBranch.passThroughIf

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#pick(ZII)I" _root_.spec.BoolBranch.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I" _root_.spec.BoolBranch.pickNot

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z" _root_.spec.BoolBranch.rangeCheck

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolBranch#two(ZZ)I" _root_.spec.BoolBranch.two

-- tv-method: "spec.BoolBranch#cmpInt(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.cmpInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#cmpInt(II)Z" _root_.spec.BoolBranch.cmpInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#cmpLong(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmplt,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.cmpLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#cmpLong(JJ)Z" _root_.spec.BoolBranch.cmpLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#cmpMixed(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpeq,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.cmpMixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#cmpMixed(IJ)Z" _root_.spec.BoolBranch.cmpMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#cond(ZJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.icmpne,op.lcmp,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.cond.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#cond(ZJ)I" _root_.spec.BoolBranch.cond [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#eitherNeg(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.eitherNeg.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#eitherNeg(II)Z" _root_.spec.BoolBranch.eitherNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#loopWhile(ZI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmpge,op.icmple,op.ineg,op.ofBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.loopWhile.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#loopWhile(ZI)I" _root_.spec.BoolBranch.loopWhile [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#passThroughIf(Z)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.passThroughIf.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#passThroughIf(Z)Z" _root_.spec.BoolBranch.passThroughIf [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#pick(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#pick(ZII)I" _root_.spec.BoolBranch.pick [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#pickNot(ZII)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpne,op.isub,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.pickNot.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#pickNot(ZII)I" _root_.spec.BoolBranch.pickNot [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#rangeCheck(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmplt,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.rangeCheck.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#rangeCheck(III)Z" _root_.spec.BoolBranch.rangeCheck [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolBranch#two(ZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolBranch.two.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolBranch#two(ZZ)I" _root_.spec.BoolBranch.two [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
