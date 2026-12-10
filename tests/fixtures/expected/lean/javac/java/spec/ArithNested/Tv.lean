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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#deep(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#orderAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#orderAssignL(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#orderMixed(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#orderPost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#orderPre(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#tree(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#treeDiv(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithNested#treeL(JJJJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#deep(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#orderAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#orderAssignL(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#orderMixed(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#orderPost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#orderPre(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#tree(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#treeDiv(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithNested#treeL(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#deep(II)I"

achates_tv_active_leaf "active:spec.ArithNested#deep(II)I:0" ["spec.ArithNested#deep(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#deep(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#deep(II)I:0") "spec.ArithNested#deep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#deep(II)I") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#deep(II)I" (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#deep(II)I" (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#deep(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#deep(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#deep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0") "spec.ArithNested#deep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#deep(II)I:0") "spec.ArithNested#deep(II)I"

achates_tv_words _root_.Ir.doc "spec.ArithNested#deep(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_active_leaf "active:spec.ArithNested#mixedWidth(IJI)J:0" ["spec.ArithNested#mixedWidth(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0") "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J" (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J" (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0") "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#mixedWidth(IJI)J:0") "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_words _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#orderAssign(I)I"

achates_tv_active_leaf "active:spec.ArithNested#orderAssign(I)I:0" ["spec.ArithNested#orderAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0") "spec.ArithNested#orderAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#orderAssign(I)I") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#orderAssign(I)I" (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#orderAssign(I)I" (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#orderAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#orderAssign(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#orderAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0") "spec.ArithNested#orderAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssign(I)I:0") "spec.ArithNested#orderAssign(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNested#orderAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J"

achates_tv_active_leaf "active:spec.ArithNested#orderAssignL(J)J:0" ["spec.ArithNested#orderAssignL(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0") "spec.ArithNested#orderAssignL(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J" (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J" (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0") "spec.ArithNested#orderAssignL(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderAssignL(J)J:0") "spec.ArithNested#orderAssignL(J)J"

achates_tv_words _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#orderMixed(I)I"

achates_tv_active_leaf "active:spec.ArithNested#orderMixed(I)I:0" ["spec.ArithNested#orderMixed(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0") "spec.ArithNested#orderMixed(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#orderMixed(I)I") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#orderMixed(I)I" (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#orderMixed(I)I" (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#orderMixed(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#orderMixed(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#orderMixed(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0") "spec.ArithNested#orderMixed(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderMixed(I)I:0") "spec.ArithNested#orderMixed(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNested#orderMixed(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#orderPost(I)I"

achates_tv_active_leaf "active:spec.ArithNested#orderPost(I)I:0" ["spec.ArithNested#orderPost(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0") "spec.ArithNested#orderPost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#orderPost(I)I") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#orderPost(I)I" (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#orderPost(I)I" (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#orderPost(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#orderPost(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#orderPost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0") "spec.ArithNested#orderPost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPost(I)I:0") "spec.ArithNested#orderPost(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNested#orderPost(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#orderPre(I)I"

achates_tv_active_leaf "active:spec.ArithNested#orderPre(I)I:0" ["spec.ArithNested#orderPre(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0") "spec.ArithNested#orderPre(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#orderPre(I)I") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#orderPre(I)I" (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#orderPre(I)I" (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#orderPre(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#orderPre(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#orderPre(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0") "spec.ArithNested#orderPre(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#orderPre(I)I:0") "spec.ArithNested#orderPre(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithNested#orderPre(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#tree(IIII)I"

achates_tv_active_leaf "active:spec.ArithNested#tree(IIII)I:0" ["spec.ArithNested#tree(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0") "spec.ArithNested#tree(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#tree(IIII)I") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#tree(IIII)I" (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#tree(IIII)I" (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#tree(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#tree(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#tree(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0") "spec.ArithNested#tree(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#tree(IIII)I:0") "spec.ArithNested#tree(IIII)I"

achates_tv_words _root_.Ir.doc "spec.ArithNested#tree(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I"

achates_tv_active_leaf "active:spec.ArithNested#treeDiv(IIII)I:0" ["spec.ArithNested#treeDiv(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0") "spec.ArithNested#treeDiv(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I" (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I" (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0") "spec.ArithNested#treeDiv(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDiv(IIII)I:0") "spec.ArithNested#treeDiv(IIII)I"

achates_tv_words _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_active_leaf "active:spec.ArithNested#treeDivL(JJJJ)J:0" ["spec.ArithNested#treeDivL(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0") "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J" (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J" (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0") "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeDivL(JJJJ)J:0") "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_words _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J"

achates_tv_active_leaf "active:spec.ArithNested#treeL(JJJJ)J:0" ["spec.ArithNested#treeL(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0") "spec.ArithNested#treeL(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J" (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J" (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0") "spec.ArithNested#treeL(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithNested#treeL(JJJJ)J:0") "spec.ArithNested#treeL(JJJJ)J"

achates_tv_words _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#deep(II)I" _root_.spec.ArithNested.deep

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J" _root_.spec.ArithNested.mixedWidth

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#orderAssign(I)I" _root_.spec.ArithNested.orderAssign

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J" _root_.spec.ArithNested.orderAssignL

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#orderMixed(I)I" _root_.spec.ArithNested.orderMixed

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#orderPost(I)I" _root_.spec.ArithNested.orderPost

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#orderPre(I)I" _root_.spec.ArithNested.orderPre

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#tree(IIII)I" _root_.spec.ArithNested.tree

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I" _root_.spec.ArithNested.treeDiv

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J" _root_.spec.ArithNested.treeDivL

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J" _root_.spec.ArithNested.treeL

-- tv-method: "spec.ArithNested#deep(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.iand,op.imul,op.ior,op.isub,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNested.deep.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#deep(II)I" _root_.spec.ArithNested.deep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#mixedWidth(IJI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.isub,op.ladd,op.lmul,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ArithNested.mixedWidth.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#mixedWidth(IJI)J" _root_.spec.ArithNested.mixedWidth [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#orderAssign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNested.orderAssign.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#orderAssign(I)I" _root_.spec.ArithNested.orderAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#orderAssignL(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.ArithNested.orderAssignL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#orderAssignL(J)J" _root_.spec.ArithNested.orderAssignL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#orderMixed(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNested.orderMixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#orderMixed(I)I" _root_.spec.ArithNested.orderMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#orderPost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNested.orderPost.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#orderPost(I)I" _root_.spec.ArithNested.orderPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#orderPre(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNested.orderPre.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#orderPre(I)I" _root_.spec.ArithNested.orderPre [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#tree(IIII)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.iadd,op.imul,op.ineg,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNested.tree.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#tree(IIII)I" _root_.spec.ArithNested.tree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#treeDiv(IIII)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.imul,op.ior,op.irem,op.isub,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithNested.treeDiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#treeDiv(IIII)I" _root_.spec.ArithNested.treeDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#treeDivL(JJJJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.ldiv,op.lmul,op.lor,op.lrem,op.lsub,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.ArithNested.treeDivL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#treeDivL(JJJJ)J" _root_.spec.ArithNested.treeDivL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithNested#treeL(JJJJ)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ladd,op.lmul,op.lneg,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ArithNested.treeL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithNested#treeL(JJJJ)J" _root_.spec.ArithNested.treeL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
