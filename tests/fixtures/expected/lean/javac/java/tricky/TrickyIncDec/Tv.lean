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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#longDec(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#longInc(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#mixed(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#postDec(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#preDec(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#longDec(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#longInc(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#mixed(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#postDec(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#preDec(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#assignInc(I)I:0" ["tricky.TrickyIncDec#assignInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0") "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0") "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#assignInc(I)I:0") "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#chainedInc(I)I:0" ["tricky.TrickyIncDec#chainedInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0") "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0") "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#chainedInc(I)I:0") "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#compoundValue(I)I:0" ["tricky.TrickyIncDec#compoundValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0") "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0") "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#compoundValue(I)I:0") "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J"

achates_tv_active_leaf "active:tricky.TrickyIncDec#longDec(J)J:0" ["tricky.TrickyIncDec#longDec(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0") "tricky.TrickyIncDec#longDec(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J" (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J" (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0") "tricky.TrickyIncDec#longDec(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longDec(J)J:0") "tricky.TrickyIncDec#longDec(J)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J"

achates_tv_active_leaf "active:tricky.TrickyIncDec#longInc(J)J:0" ["tricky.TrickyIncDec#longInc(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0") "tricky.TrickyIncDec#longInc(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J" (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J" (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0") "tricky.TrickyIncDec#longInc(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#longInc(J)J:0") "tricky.TrickyIncDec#longInc(J)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#mixed(I)I:0" ["tricky.TrickyIncDec#mixed(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0") "tricky.TrickyIncDec#mixed(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0") "tricky.TrickyIncDec#mixed(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#mixed(I)I:0") "tricky.TrickyIncDec#mixed(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#multiAssign(I)I:0" ["tricky.TrickyIncDec#multiAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0") "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0") "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#multiAssign(I)I:0") "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0" ["tricky.TrickyIncDec#namesLikeTemporaries(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0") "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0") "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#namesLikeTemporaries(I)I:0") "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#overflowInc(I)I:0" ["tricky.TrickyIncDec#overflowInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0") "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0") "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#overflowInc(I)I:0") "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#postAsValue(I)I:0" ["tricky.TrickyIncDec#postAsValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0") "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0") "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postAsValue(I)I:0") "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#postDec(I)I:0" ["tricky.TrickyIncDec#postDec(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0") "tricky.TrickyIncDec#postDec(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0") "tricky.TrickyIncDec#postDec(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#postDec(I)I:0") "tricky.TrickyIncDec#postDec(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#preAsValue(I)I:0" ["tricky.TrickyIncDec#preAsValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0") "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0") "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preAsValue(I)I:0") "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#preDec(I)I:0" ["tricky.TrickyIncDec#preDec(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0") "tricky.TrickyIncDec#preDec(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0") "tricky.TrickyIncDec#preDec(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#preDec(I)I:0") "tricky.TrickyIncDec#preDec(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_active_leaf "active:tricky.TrickyIncDec#selfInc(I)I:0" ["tricky.TrickyIncDec#selfInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0") "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I" (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0") "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyIncDec#selfInc(I)I:0") "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I" _root_.tricky.TrickyIncDec.assignInc

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I" _root_.tricky.TrickyIncDec.chainedInc

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I" _root_.tricky.TrickyIncDec.compoundValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J" _root_.tricky.TrickyIncDec.longDec

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J" _root_.tricky.TrickyIncDec.longInc

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I" _root_.tricky.TrickyIncDec.mixed

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I" _root_.tricky.TrickyIncDec.multiAssign

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I" _root_.tricky.TrickyIncDec.namesLikeTemporaries

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I" _root_.tricky.TrickyIncDec.overflowInc

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I" _root_.tricky.TrickyIncDec.postAsValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I" _root_.tricky.TrickyIncDec.postDec

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I" _root_.tricky.TrickyIncDec.preAsValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I" _root_.tricky.TrickyIncDec.preDec

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I" _root_.tricky.TrickyIncDec.selfInc

-- tv-method: "tricky.TrickyIncDec#assignInc(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.assignInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#assignInc(I)I" _root_.tricky.TrickyIncDec.assignInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#chainedInc(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.chainedInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#chainedInc(I)I" _root_.tricky.TrickyIncDec.chainedInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#compoundValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.compoundValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#compoundValue(I)I" _root_.tricky.TrickyIncDec.compoundValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#longDec(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyIncDec.longDec.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#longDec(J)J" _root_.tricky.TrickyIncDec.longDec [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#longInc(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyIncDec.longInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#longInc(J)J" _root_.tricky.TrickyIncDec.longInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#mixed(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.mixed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#mixed(I)I" _root_.tricky.TrickyIncDec.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#multiAssign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.multiAssign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#multiAssign(I)I" _root_.tricky.TrickyIncDec.multiAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#namesLikeTemporaries(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.namesLikeTemporaries.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#namesLikeTemporaries(I)I" _root_.tricky.TrickyIncDec.namesLikeTemporaries [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#overflowInc(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.overflowInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#overflowInc(I)I" _root_.tricky.TrickyIncDec.overflowInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#postAsValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.postAsValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#postAsValue(I)I" _root_.tricky.TrickyIncDec.postAsValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#postDec(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.postDec.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#postDec(I)I" _root_.tricky.TrickyIncDec.postDec [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#preAsValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.preAsValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#preAsValue(I)I" _root_.tricky.TrickyIncDec.preAsValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#preDec(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.preDec.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#preDec(I)I" _root_.tricky.TrickyIncDec.preDec [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyIncDec#selfInc(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyIncDec.selfInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyIncDec#selfInc(I)I" _root_.tricky.TrickyIncDec.selfInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
