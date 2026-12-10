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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#$()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#f()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#f(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#f(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#z()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#𝑥()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Sort#Ａ()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#$()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#f()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#f(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#f(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#z()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#Ａ()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Sort#𝑥()I"

achates_tv_activation_root _root_.Ir.doc "review.Sort#$()I"

achates_tv_active_leaf "active:review.Sort#$()I:0" ["review.Sort#$()I"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#$()I:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#$()I:0") "review.Sort#$()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#$()I") (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#$()I:0") (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#$()I" (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#$()I" (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_reads _root_.Ir.doc "review.Sort#$()I"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#$()I"

achates_tv_route_record _root_.Ir.doc "review.Sort#$()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#$()I:0") "review.Sort#$()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#$()I:0") (achates_tv_active% "active:review.Sort#$()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#$()I:0") "review.Sort#$()I"

achates_tv_words _root_.Ir.doc "review.Sort#$()I"

achates_tv_activation_root _root_.Ir.doc "review.Sort#f()I"

achates_tv_active_leaf "active:review.Sort#f()I:0" ["review.Sort#f()I"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#f()I:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#f()I:0") "review.Sort#f()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#f()I") (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f()I:0") (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#f()I" (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#f()I" (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_reads _root_.Ir.doc "review.Sort#f()I"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#f()I"

achates_tv_route_record _root_.Ir.doc "review.Sort#f()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f()I:0") "review.Sort#f()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f()I:0") (achates_tv_active% "active:review.Sort#f()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f()I:0") "review.Sort#f()I"

achates_tv_words _root_.Ir.doc "review.Sort#f()I"

achates_tv_activation_root _root_.Ir.doc "review.Sort#f(I)I"

achates_tv_active_leaf "active:review.Sort#f(I)I:0" ["review.Sort#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#f(I)I:0") "review.Sort#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#f(I)I") (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(I)I:0") (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#f(I)I" (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#f(I)I" (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Sort#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#f(I)I"

achates_tv_route_record _root_.Ir.doc "review.Sort#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(I)I:0") "review.Sort#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(I)I:0") (achates_tv_active% "active:review.Sort#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(I)I:0") "review.Sort#f(I)I"

achates_tv_words _root_.Ir.doc "review.Sort#f(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Sort#f(II)I"

achates_tv_active_leaf "active:review.Sort#f(II)I:0" ["review.Sort#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#f(II)I:0") "review.Sort#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#f(II)I") (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(II)I:0") (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#f(II)I" (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#f(II)I" (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Sort#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#f(II)I"

achates_tv_route_record _root_.Ir.doc "review.Sort#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(II)I:0") "review.Sort#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(II)I:0") (achates_tv_active% "active:review.Sort#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(II)I:0") "review.Sort#f(II)I"

achates_tv_words _root_.Ir.doc "review.Sort#f(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Sort#f(IJ)J"

achates_tv_active_leaf "active:review.Sort#f(IJ)J:0" ["review.Sort#f(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#f(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#f(IJ)J:0") "review.Sort#f(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#f(IJ)J") (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(IJ)J:0") (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#f(IJ)J" (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#f(IJ)J" (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_reads _root_.Ir.doc "review.Sort#f(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#f(IJ)J"

achates_tv_route_record _root_.Ir.doc "review.Sort#f(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(IJ)J:0") "review.Sort#f(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(IJ)J:0") (achates_tv_active% "active:review.Sort#f(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(IJ)J:0") "review.Sort#f(IJ)J"

achates_tv_words _root_.Ir.doc "review.Sort#f(IJ)J"

achates_tv_activation_root _root_.Ir.doc "review.Sort#f(J)J"

achates_tv_active_leaf "active:review.Sort#f(J)J:0" ["review.Sort#f(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#f(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#f(J)J:0") "review.Sort#f(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#f(J)J") (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(J)J:0") (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#f(J)J" (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#f(J)J" (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_reads _root_.Ir.doc "review.Sort#f(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#f(J)J"

achates_tv_route_record _root_.Ir.doc "review.Sort#f(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(J)J:0") "review.Sort#f(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(J)J:0") (achates_tv_active% "active:review.Sort#f(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#f(J)J:0") "review.Sort#f(J)J"

achates_tv_words _root_.Ir.doc "review.Sort#f(J)J"

achates_tv_activation_root _root_.Ir.doc "review.Sort#z()I"

achates_tv_active_leaf "active:review.Sort#z()I:0" ["review.Sort#z()I"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#z()I:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#z()I:0") "review.Sort#z()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#z()I") (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#z()I:0") (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#z()I" (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#z()I" (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_reads _root_.Ir.doc "review.Sort#z()I"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#z()I"

achates_tv_route_record _root_.Ir.doc "review.Sort#z()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#z()I:0") "review.Sort#z()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#z()I:0") (achates_tv_active% "active:review.Sort#z()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#z()I:0") "review.Sort#z()I"

achates_tv_words _root_.Ir.doc "review.Sort#z()I"

achates_tv_activation_root _root_.Ir.doc "review.Sort#𝑥()I"

achates_tv_active_leaf "active:review.Sort#𝑥()I:0" ["review.Sort#𝑥()I"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#𝑥()I:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#𝑥()I:0") "review.Sort#𝑥()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#𝑥()I") (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#𝑥()I:0") (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#𝑥()I" (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#𝑥()I" (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_reads _root_.Ir.doc "review.Sort#𝑥()I"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#𝑥()I"

achates_tv_route_record _root_.Ir.doc "review.Sort#𝑥()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#𝑥()I:0") "review.Sort#𝑥()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#𝑥()I:0") (achates_tv_active% "active:review.Sort#𝑥()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#𝑥()I:0") "review.Sort#𝑥()I"

achates_tv_words _root_.Ir.doc "review.Sort#𝑥()I"

achates_tv_activation_root _root_.Ir.doc "review.Sort#Ａ()I"

achates_tv_active_leaf "active:review.Sort#Ａ()I:0" ["review.Sort#Ａ()I"]

achates_tv_order_key (achates_tv_active% "active:review.Sort#Ａ()I:0") 0

achates_tv_order (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Sort#Ａ()I:0") "review.Sort#Ａ()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Sort#Ａ()I") (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#Ａ()I:0") (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_activation_included _root_.Ir.doc "review.Sort#Ａ()I" (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Sort#Ａ()I" (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_reads _root_.Ir.doc "review.Sort#Ａ()I"

achates_tv_empty_reads _root_.Ir.doc "review.Sort#Ａ()I"

achates_tv_route_record _root_.Ir.doc "review.Sort#Ａ()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#Ａ()I:0") "review.Sort#Ａ()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#Ａ()I:0") (achates_tv_active% "active:review.Sort#Ａ()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Sort#Ａ()I:0") "review.Sort#Ａ()I"

achates_tv_words _root_.Ir.doc "review.Sort#Ａ()I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#$()I" _root_.review.«Sort».«$»

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#f()I" _root_.review.«Sort».f__I

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#f(I)I" _root_.review.«Sort».f_I_I

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#f(II)I" _root_.review.«Sort».f_II_I

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#f(IJ)J" _root_.review.«Sort».f_IJ_J

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#f(J)J" _root_.review.«Sort».f_J_J

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#z()I" _root_.review.«Sort».z

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#𝑥()I" _root_.review.«Sort».«𝑥»

achates_tv_scalar_entry _root_.Ir.doc "review.Sort#Ａ()I" _root_.review.«Sort».«Ａ»

-- tv-method: "review.Sort#$()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem review.«Sort».«$».tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#$()I" _root_.review.«Sort».«$» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#f()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem review.«Sort».f__I.tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#f()I" _root_.review.«Sort».f__I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#f(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.«Sort».f_I_I.tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#f(I)I" _root_.review.«Sort».f_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.«Sort».f_II_I.tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#f(II)I" _root_.review.«Sort».f_II_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#f(IJ)J"
-- tv-kinds: expr.load,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.«Sort».f_IJ_J.tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#f(IJ)J" _root_.review.«Sort».f_IJ_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#f(J)J"
-- tv-kinds: expr.load,place.local,stmt.return,type.J
-- tv-covered: yes
theorem review.«Sort».f_J_J.tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#f(J)J" _root_.review.«Sort».f_J_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#z()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem review.«Sort».z.tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#z()I" _root_.review.«Sort».z [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#Ａ()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem review.«Sort».«Ａ».tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#Ａ()I" _root_.review.«Sort».«Ａ» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Sort#𝑥()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem review.«Sort».«𝑥».tv : _root_.Sem.tv _root_.Ir.doc "review.Sort#𝑥()I" _root_.review.«Sort».«𝑥» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
