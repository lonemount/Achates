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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#combo(II)I:0" ["tricky.TrickyCompoundShiftKt#combo(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0") "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0") "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#combo(II)I:0") "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0" ["tricky.TrickyCompoundShiftKt#oneShl(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0") "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0") "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#oneShl(I)I:0") "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0" ["tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0") "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0") "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlByLong(IJ)I:0") "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0" ["tricky.TrickyCompoundShiftKt#shlConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0") "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0") "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConst(I)I:0") "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0" ["tricky.TrickyCompoundShiftKt#shlConstLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0") "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0") "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlConstLong(J)J:0") "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0" ["tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0") "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0") "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J:0") "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0" ["tricky.TrickyCompoundShiftKt#shrN(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0") "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0") "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrN(II)I:0") "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0" ["tricky.TrickyCompoundShiftKt#shrNLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0") "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0") "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#shrNLong(JI)J:0") "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0" ["tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0") "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0") "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J:0") "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0" ["tricky.TrickyCompoundShiftKt#ushrN(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0") "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0") "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrN(II)I:0") "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0" ["tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0") "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0") "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShiftKt#ushrNLong(JI)J:0") "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I" _root_.tricky.TrickyCompoundShiftKt.combo

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I" _root_.tricky.TrickyCompoundShiftKt.oneShl

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I" _root_.tricky.TrickyCompoundShiftKt.shlByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I" _root_.tricky.TrickyCompoundShiftKt.shlConst

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J" _root_.tricky.TrickyCompoundShiftKt.shlConstLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J" _root_.tricky.TrickyCompoundShiftKt.shlLongByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I" _root_.tricky.TrickyCompoundShiftKt.shrN

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J" _root_.tricky.TrickyCompoundShiftKt.shrNLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J" _root_.tricky.TrickyCompoundShiftKt.ushrByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I" _root_.tricky.TrickyCompoundShiftKt.ushrN

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J" _root_.tricky.TrickyCompoundShiftKt.ushrNLong

-- tv-method: "tricky.TrickyCompoundShiftKt#combo(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,op.ishr,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.combo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#combo(II)I" _root_.tricky.TrickyCompoundShiftKt.combo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#oneShl(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.oneShl.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#oneShl(I)I" _root_.tricky.TrickyCompoundShiftKt.oneShl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ishl,op.l2i,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.shlByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I" _root_.tricky.TrickyCompoundShiftKt.shlByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#shlConst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.shlConst.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConst(I)I" _root_.tricky.TrickyCompoundShiftKt.shlConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#shlConstLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.shlConstLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlConstLong(J)J" _root_.tricky.TrickyCompoundShiftKt.shlConstLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lshl,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.shlLongByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J" _root_.tricky.TrickyCompoundShiftKt.shlLongByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#shrN(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.shrN.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrN(II)I" _root_.tricky.TrickyCompoundShiftKt.shrN [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#shrNLong(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.shrNLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#shrNLong(JI)J" _root_.tricky.TrickyCompoundShiftKt.shrNLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lushr,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.ushrByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J" _root_.tricky.TrickyCompoundShiftKt.ushrByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#ushrN(II)I"
-- tv-kinds: expr.binop,expr.load,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.ushrN.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrN(II)I" _root_.tricky.TrickyCompoundShiftKt.ushrN [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShiftKt.ushrNLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J" _root_.tricky.TrickyCompoundShiftKt.ushrNLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
