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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#deep(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#orderPost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#orderPre(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#tree(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#deep(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#orderPost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#orderPre(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#tree(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#deep(II)I"

achates_tv_active_leaf "active:spec.ArithNestedKt#deep(II)I:0" ["spec.ArithNestedKt#deep(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0") "spec.ArithNestedKt#deep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#deep(II)I") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#deep(II)I" (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#deep(II)I" (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#deep(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#deep(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#deep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0") "spec.ArithNestedKt#deep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#deep(II)I:0") "spec.ArithNestedKt#deep(II)I"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#deep(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_active_leaf "active:spec.ArithNestedKt#mixedWidth(IJI)J:0" ["spec.ArithNestedKt#mixedWidth(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0") "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J" (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J" (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0") "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#mixedWidth(IJI)J:0") "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_active_leaf "active:spec.ArithNestedKt#orderAssign(I)I:0" ["spec.ArithNestedKt#orderAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0") "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0") "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssign(I)I:0") "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_active_leaf "active:spec.ArithNestedKt#orderAssignL(J)J:0" ["spec.ArithNestedKt#orderAssignL(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0") "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J" (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J" (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0") "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderAssignL(J)J:0") "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_active_leaf "active:spec.ArithNestedKt#orderMixed(I)I:0" ["spec.ArithNestedKt#orderMixed(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0") "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0") "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderMixed(I)I:0") "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I"

achates_tv_active_leaf "active:spec.ArithNestedKt#orderPost(I)I:0" ["spec.ArithNestedKt#orderPost(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0") "spec.ArithNestedKt#orderPost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0") "spec.ArithNestedKt#orderPost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPost(I)I:0") "spec.ArithNestedKt#orderPost(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I"

achates_tv_active_leaf "active:spec.ArithNestedKt#orderPre(I)I:0" ["spec.ArithNestedKt#orderPre(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0") "spec.ArithNestedKt#orderPre(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I" (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0") "spec.ArithNestedKt#orderPre(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#orderPre(I)I:0") "spec.ArithNestedKt#orderPre(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I"

achates_tv_active_leaf "active:spec.ArithNestedKt#tree(IIII)I:0" ["spec.ArithNestedKt#tree(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0") "spec.ArithNestedKt#tree(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I" (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I" (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0") "spec.ArithNestedKt#tree(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#tree(IIII)I:0") "spec.ArithNestedKt#tree(IIII)I"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_active_leaf "active:spec.ArithNestedKt#treeDiv(IIII)I:0" ["spec.ArithNestedKt#treeDiv(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0") "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I" (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I" (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0") "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDiv(IIII)I:0") "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_active_leaf "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0" ["spec.ArithNestedKt#treeDivL(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0") "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J" (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J" (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0") "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeDivL(JJJJ)J:0") "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_active_leaf "active:spec.ArithNestedKt#treeL(JJJJ)J:0" ["spec.ArithNestedKt#treeL(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0") "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J" (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J" (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0") "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNestedKt#treeL(JJJJ)J:0") "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_words _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#deep(II)I" _root_.spec.ArithNestedKt.deep

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J" _root_.spec.ArithNestedKt.mixedWidth

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I" _root_.spec.ArithNestedKt.orderAssign

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J" _root_.spec.ArithNestedKt.orderAssignL

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I" _root_.spec.ArithNestedKt.orderMixed

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I" _root_.spec.ArithNestedKt.orderPost

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I" _root_.spec.ArithNestedKt.orderPre

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I" _root_.spec.ArithNestedKt.tree

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I" _root_.spec.ArithNestedKt.treeDiv

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J" _root_.spec.ArithNestedKt.treeDivL

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J" _root_.spec.ArithNestedKt.treeL

-- tv-method: "spec.ArithNestedKt#deep(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.iand,op.imul,op.ior,op.isub,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNestedKt.deep.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#deep(II)I" _root_.spec.ArithNestedKt.deep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#mixedWidth(IJI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.isub,op.ladd,op.lmul,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ArithNestedKt.mixedWidth.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#mixedWidth(IJI)J" _root_.spec.ArithNestedKt.mixedWidth [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#orderAssign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNestedKt.orderAssign.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#orderAssign(I)I" _root_.spec.ArithNestedKt.orderAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#orderAssignL(J)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lmul,op.lsub,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ArithNestedKt.orderAssignL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#orderAssignL(J)J" _root_.spec.ArithNestedKt.orderAssignL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#orderMixed(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNestedKt.orderMixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#orderMixed(I)I" _root_.spec.ArithNestedKt.orderMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#orderPost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNestedKt.orderPost.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#orderPost(I)I" _root_.spec.ArithNestedKt.orderPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#orderPre(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNestedKt.orderPre.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#orderPre(I)I" _root_.spec.ArithNestedKt.orderPre [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#tree(IIII)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.iadd,op.imul,op.ineg,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNestedKt.tree.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#tree(IIII)I" _root_.spec.ArithNestedKt.tree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#treeDiv(IIII)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.imul,op.ior,op.irem,op.isub,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNestedKt.treeDiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#treeDiv(IIII)I" _root_.spec.ArithNestedKt.treeDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#treeDivL(JJJJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.ldiv,op.lmul,op.lor,op.lrem,op.lsub,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.ArithNestedKt.treeDivL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#treeDivL(JJJJ)J" _root_.spec.ArithNestedKt.treeDivL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNestedKt#treeL(JJJJ)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ladd,op.lmul,op.lneg,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ArithNestedKt.treeL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNestedKt#treeL(JJJJ)J" _root_.spec.ArithNestedKt.treeL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
