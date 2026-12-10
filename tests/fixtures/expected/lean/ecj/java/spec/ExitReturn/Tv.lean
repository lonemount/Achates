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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retBool(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retConstL()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retExpr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retExprL(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retLocal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retLocalL(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retParam(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retParamL(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retSecond(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retBool(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retConstL()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retExpr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retExprL(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retLocal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retLocalL(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retParam(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retParamL(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retSecond(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z"

achates_tv_active_leaf "active:spec.ExitReturn#retBool(Z)Z:0" ["spec.ExitReturn#retBool(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0") "spec.ExitReturn#retBool(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z" (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z" (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0") "spec.ExitReturn#retBool(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retBool(Z)Z:0") "spec.ExitReturn#retBool(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retConst()I"

achates_tv_active_leaf "active:spec.ExitReturn#retConst()I:0" ["spec.ExitReturn#retConst()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retConst()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retConst()I:0") "spec.ExitReturn#retConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retConst()I") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retConst()I" (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retConst()I" (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retConst()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retConst()I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0") "spec.ExitReturn#retConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConst()I:0") "spec.ExitReturn#retConst()I"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retConst()I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retConstL()J"

achates_tv_active_leaf "active:spec.ExitReturn#retConstL()J:0" ["spec.ExitReturn#retConstL()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0") "spec.ExitReturn#retConstL()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retConstL()J") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retConstL()J" (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retConstL()J" (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retConstL()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retConstL()J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retConstL()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0") "spec.ExitReturn#retConstL()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retConstL()J:0") "spec.ExitReturn#retConstL()J"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retConstL()J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retExpr(II)I"

achates_tv_active_leaf "active:spec.ExitReturn#retExpr(II)I:0" ["spec.ExitReturn#retExpr(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0") "spec.ExitReturn#retExpr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retExpr(II)I") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retExpr(II)I" (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retExpr(II)I" (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retExpr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retExpr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retExpr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0") "spec.ExitReturn#retExpr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExpr(II)I:0") "spec.ExitReturn#retExpr(II)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retExpr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J"

achates_tv_active_leaf "active:spec.ExitReturn#retExprL(JJ)J:0" ["spec.ExitReturn#retExprL(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0") "spec.ExitReturn#retExprL(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J" (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J" (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0") "spec.ExitReturn#retExprL(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retExprL(JJ)J:0") "spec.ExitReturn#retExprL(JJ)J"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_active_leaf "active:spec.ExitReturn#retIntOfLong(JI)I:0" ["spec.ExitReturn#retIntOfLong(JI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0") "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I" (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I" (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0") "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retIntOfLong(JI)I:0") "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retLocal(I)I"

achates_tv_active_leaf "active:spec.ExitReturn#retLocal(I)I:0" ["spec.ExitReturn#retLocal(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0") "spec.ExitReturn#retLocal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retLocal(I)I") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retLocal(I)I" (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retLocal(I)I" (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retLocal(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retLocal(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retLocal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0") "spec.ExitReturn#retLocal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocal(I)I:0") "spec.ExitReturn#retLocal(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retLocal(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J"

achates_tv_active_leaf "active:spec.ExitReturn#retLocalL(J)J:0" ["spec.ExitReturn#retLocalL(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0") "spec.ExitReturn#retLocalL(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J" (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J" (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0") "spec.ExitReturn#retLocalL(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLocalL(J)J:0") "spec.ExitReturn#retLocalL(J)J"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_active_leaf "active:spec.ExitReturn#retLongOfInt(IJ)J:0" ["spec.ExitReturn#retLongOfInt(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0") "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J" (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J" (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0") "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retLongOfInt(IJ)J:0") "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retParam(I)I"

achates_tv_active_leaf "active:spec.ExitReturn#retParam(I)I:0" ["spec.ExitReturn#retParam(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0") "spec.ExitReturn#retParam(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retParam(I)I") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retParam(I)I" (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retParam(I)I" (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retParam(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retParam(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retParam(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0") "spec.ExitReturn#retParam(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParam(I)I:0") "spec.ExitReturn#retParam(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retParam(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retParamL(J)J"

achates_tv_active_leaf "active:spec.ExitReturn#retParamL(J)J:0" ["spec.ExitReturn#retParamL(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0") "spec.ExitReturn#retParamL(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retParamL(J)J") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retParamL(J)J" (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retParamL(J)J" (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retParamL(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retParamL(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retParamL(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0") "spec.ExitReturn#retParamL(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retParamL(J)J:0") "spec.ExitReturn#retParamL(J)J"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retParamL(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retSecond(II)I"

achates_tv_active_leaf "active:spec.ExitReturn#retSecond(II)I:0" ["spec.ExitReturn#retSecond(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0") "spec.ExitReturn#retSecond(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retSecond(II)I") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retSecond(II)I" (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retSecond(II)I" (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retSecond(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retSecond(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retSecond(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0") "spec.ExitReturn#retSecond(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecond(II)I:0") "spec.ExitReturn#retSecond(II)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retSecond(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_active_leaf "active:spec.ExitReturn#retSecondL(JJ)J:0" ["spec.ExitReturn#retSecondL(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0") "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J" (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J" (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0") "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturn#retSecondL(JJ)J:0") "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_words _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z" _root_.spec.ExitReturn.retBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retConst()I" _root_.spec.ExitReturn.retConst

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retConstL()J" _root_.spec.ExitReturn.retConstL

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retExpr(II)I" _root_.spec.ExitReturn.retExpr

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J" _root_.spec.ExitReturn.retExprL

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I" _root_.spec.ExitReturn.retIntOfLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retLocal(I)I" _root_.spec.ExitReturn.retLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J" _root_.spec.ExitReturn.retLocalL

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J" _root_.spec.ExitReturn.retLongOfInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retParam(I)I" _root_.spec.ExitReturn.retParam

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retParamL(J)J" _root_.spec.ExitReturn.retParamL

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retSecond(II)I" _root_.spec.ExitReturn.retSecond

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J" _root_.spec.ExitReturn.retSecondL

-- tv-method: "spec.ExitReturn#retBool(Z)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ExitReturn.retBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retBool(Z)Z" _root_.spec.ExitReturn.retBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retConst()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturn.retConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retConst()I" _root_.spec.ExitReturn.retConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retConstL()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ExitReturn.retConstL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retConstL()J" _root_.spec.ExitReturn.retConstL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retExpr(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturn.retExpr.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retExpr(II)I" _root_.spec.ExitReturn.retExpr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retExprL(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ExitReturn.retExprL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retExprL(JJ)J" _root_.spec.ExitReturn.retExprL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retIntOfLong(JI)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ExitReturn.retIntOfLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retIntOfLong(JI)I" _root_.spec.ExitReturn.retIntOfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retLocal(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturn.retLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retLocal(I)I" _root_.spec.ExitReturn.retLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retLocalL(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.ExitReturn.retLocalL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retLocalL(J)J" _root_.spec.ExitReturn.retLocalL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retLongOfInt(IJ)J"
-- tv-kinds: expr.load,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ExitReturn.retLongOfInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retLongOfInt(IJ)J" _root_.spec.ExitReturn.retLongOfInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retParam(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturn.retParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retParam(I)I" _root_.spec.ExitReturn.retParam [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retParamL(J)J"
-- tv-kinds: expr.load,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ExitReturn.retParamL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retParamL(J)J" _root_.spec.ExitReturn.retParamL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retSecond(II)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturn.retSecond.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retSecond(II)I" _root_.spec.ExitReturn.retSecond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturn#retSecondL(JJ)J"
-- tv-kinds: expr.load,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ExitReturn.retSecondL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturn#retSecondL(JJ)J" _root_.spec.ExitReturn.retSecondL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
