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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#combo(II)I:0" ["tricky.TrickyCompoundShift#combo(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0") "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0") "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#combo(II)I:0") "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#oneShl(I)I:0" ["tricky.TrickyCompoundShift#oneShl(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0") "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0") "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#oneShl(I)I:0") "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0" ["tricky.TrickyCompoundShift#shlByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0") "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0") "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlByLong(IJ)I:0") "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#shlConst(I)I:0" ["tricky.TrickyCompoundShift#shlConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0") "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0") "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConst(I)I:0") "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0" ["tricky.TrickyCompoundShift#shlConstLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0") "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0") "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlConstLong(J)J:0") "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0" ["tricky.TrickyCompoundShift#shlLongByLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0") "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0") "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shlLongByLong(JJ)J:0") "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#shrN(II)I:0" ["tricky.TrickyCompoundShift#shrN(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0") "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0") "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrN(II)I:0") "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0" ["tricky.TrickyCompoundShift#shrNLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0") "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0") "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#shrNLong(JI)J:0") "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0" ["tricky.TrickyCompoundShift#ushrByLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0") "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0") "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrByLong(JJ)J:0") "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#ushrN(II)I:0" ["tricky.TrickyCompoundShift#ushrN(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0") "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I" (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0") "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrN(II)I:0") "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0" ["tricky.TrickyCompoundShift#ushrNLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0") "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0") "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundShift#ushrNLong(JI)J:0") "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I" _root_.tricky.TrickyCompoundShift.combo

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I" _root_.tricky.TrickyCompoundShift.oneShl

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I" _root_.tricky.TrickyCompoundShift.shlByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I" _root_.tricky.TrickyCompoundShift.shlConst

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J" _root_.tricky.TrickyCompoundShift.shlConstLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J" _root_.tricky.TrickyCompoundShift.shlLongByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I" _root_.tricky.TrickyCompoundShift.shrN

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J" _root_.tricky.TrickyCompoundShift.shrNLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J" _root_.tricky.TrickyCompoundShift.ushrByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I" _root_.tricky.TrickyCompoundShift.ushrN

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J" _root_.tricky.TrickyCompoundShift.ushrNLong

-- tv-method: "tricky.TrickyCompoundShift#combo(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,op.ishr,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.combo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#combo(II)I" _root_.tricky.TrickyCompoundShift.combo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#oneShl(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.oneShl.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#oneShl(I)I" _root_.tricky.TrickyCompoundShift.oneShl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#shlByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ishl,op.l2i,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.shlByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#shlByLong(IJ)I" _root_.tricky.TrickyCompoundShift.shlByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#shlConst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.shlConst.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#shlConst(I)I" _root_.tricky.TrickyCompoundShift.shlConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#shlConstLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.shlConstLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#shlConstLong(J)J" _root_.tricky.TrickyCompoundShift.shlConstLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#shlLongByLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lshl,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.shlLongByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#shlLongByLong(JJ)J" _root_.tricky.TrickyCompoundShift.shlLongByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#shrN(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.shrN.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#shrN(II)I" _root_.tricky.TrickyCompoundShift.shrN [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#shrNLong(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.shrNLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#shrNLong(JI)J" _root_.tricky.TrickyCompoundShift.shrNLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#ushrByLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lushr,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.ushrByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#ushrByLong(JJ)J" _root_.tricky.TrickyCompoundShift.ushrByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#ushrN(II)I"
-- tv-kinds: expr.binop,expr.load,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.ushrN.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#ushrN(II)I" _root_.tricky.TrickyCompoundShift.ushrN [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundShift#ushrNLong(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundShift.ushrNLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundShift#ushrNLong(JI)J" _root_.tricky.TrickyCompoundShift.ushrNLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
