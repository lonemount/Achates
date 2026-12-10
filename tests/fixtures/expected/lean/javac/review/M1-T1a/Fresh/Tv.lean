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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#addPost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#addSelf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#chain3(JJJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#divAssign(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#divByL2i(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#divPost(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#divSelf(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#divThenPost(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#dupDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#ldivLate(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#lmulEmbed(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#mulEmbed(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#nestedDiv(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#postTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#remZero(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#selfPost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#shiftPost(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#twoChecks(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#widenPost(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#addPost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#addSelf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#chain3(JJJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#divAssign(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#divByL2i(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#divPost(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#divSelf(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#divThenPost(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#dupDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#ldivLate(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lmulEmbed(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#mulEmbed(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#nestedDiv(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#postTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#remZero(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#selfPost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#shiftPost(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#twoChecks(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#widenPost(I)J"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#addPost(I)I"

achates_tv_active_leaf "active:review.Fresh#addPost(I)I:0" ["review.Fresh#addPost(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#addPost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#addPost(I)I:0") "review.Fresh#addPost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#addPost(I)I") (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addPost(I)I:0") (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#addPost(I)I" (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#addPost(I)I" (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#addPost(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#addPost(I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#addPost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addPost(I)I:0") "review.Fresh#addPost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addPost(I)I:0") (achates_tv_active% "active:review.Fresh#addPost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addPost(I)I:0") "review.Fresh#addPost(I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#addPost(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#addSelf(I)I"

achates_tv_active_leaf "active:review.Fresh#addSelf(I)I:0" ["review.Fresh#addSelf(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#addSelf(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#addSelf(I)I:0") "review.Fresh#addSelf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#addSelf(I)I") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#addSelf(I)I" (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#addSelf(I)I" (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#addSelf(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#addSelf(I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#addSelf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0") "review.Fresh#addSelf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#addSelf(I)I:0") "review.Fresh#addSelf(I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#addSelf(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#chain3(JJJJ)J"

achates_tv_active_leaf "active:review.Fresh#chain3(JJJJ)J:0" ["review.Fresh#chain3(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0") "review.Fresh#chain3(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#chain3(JJJJ)J") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#chain3(JJJJ)J" (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#chain3(JJJJ)J" (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#chain3(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#chain3(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "review.Fresh#chain3(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0") "review.Fresh#chain3(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain3(JJJJ)J:0") "review.Fresh#chain3(JJJJ)J"

achates_tv_words _root_.Ir.doc "review.Fresh#chain3(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#divAssign(III)I"

achates_tv_active_leaf "active:review.Fresh#divAssign(III)I:0" ["review.Fresh#divAssign(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#divAssign(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#divAssign(III)I:0") "review.Fresh#divAssign(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#divAssign(III)I") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#divAssign(III)I" (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#divAssign(III)I" (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#divAssign(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#divAssign(III)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#divAssign(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0") "review.Fresh#divAssign(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divAssign(III)I:0") "review.Fresh#divAssign(III)I"

achates_tv_words _root_.Ir.doc "review.Fresh#divAssign(III)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#divByL2i(IJ)I"

achates_tv_active_leaf "active:review.Fresh#divByL2i(IJ)I:0" ["review.Fresh#divByL2i(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0") "review.Fresh#divByL2i(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#divByL2i(IJ)I") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#divByL2i(IJ)I" (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#divByL2i(IJ)I" (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#divByL2i(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#divByL2i(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#divByL2i(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0") "review.Fresh#divByL2i(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divByL2i(IJ)I:0") "review.Fresh#divByL2i(IJ)I"

achates_tv_words _root_.Ir.doc "review.Fresh#divByL2i(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#divPost(II)I"

achates_tv_active_leaf "active:review.Fresh#divPost(II)I:0" ["review.Fresh#divPost(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#divPost(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#divPost(II)I:0") "review.Fresh#divPost(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#divPost(II)I") (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divPost(II)I:0") (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#divPost(II)I" (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#divPost(II)I" (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#divPost(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#divPost(II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#divPost(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divPost(II)I:0") "review.Fresh#divPost(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divPost(II)I:0") (achates_tv_active% "active:review.Fresh#divPost(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divPost(II)I:0") "review.Fresh#divPost(II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#divPost(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#divSelf(II)I"

achates_tv_active_leaf "active:review.Fresh#divSelf(II)I:0" ["review.Fresh#divSelf(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#divSelf(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#divSelf(II)I:0") "review.Fresh#divSelf(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#divSelf(II)I") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#divSelf(II)I" (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#divSelf(II)I" (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#divSelf(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#divSelf(II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#divSelf(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0") "review.Fresh#divSelf(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divSelf(II)I:0") "review.Fresh#divSelf(II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#divSelf(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#divThenPost(II)I"

achates_tv_active_leaf "active:review.Fresh#divThenPost(II)I:0" ["review.Fresh#divThenPost(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0") "review.Fresh#divThenPost(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#divThenPost(II)I") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#divThenPost(II)I" (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#divThenPost(II)I" (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#divThenPost(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#divThenPost(II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#divThenPost(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0") "review.Fresh#divThenPost(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#divThenPost(II)I:0") "review.Fresh#divThenPost(II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#divThenPost(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#dupDiv(II)I"

achates_tv_active_leaf "active:review.Fresh#dupDiv(II)I:0" ["review.Fresh#dupDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0") "review.Fresh#dupDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#dupDiv(II)I") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#dupDiv(II)I" (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#dupDiv(II)I" (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#dupDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#dupDiv(II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#dupDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0") "review.Fresh#dupDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#dupDiv(II)I:0") "review.Fresh#dupDiv(II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#dupDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#ldivLate(JJ)J"

achates_tv_active_leaf "active:review.Fresh#ldivLate(JJ)J:0" ["review.Fresh#ldivLate(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0") "review.Fresh#ldivLate(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#ldivLate(JJ)J") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#ldivLate(JJ)J" (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#ldivLate(JJ)J" (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#ldivLate(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#ldivLate(JJ)J"

achates_tv_route_record _root_.Ir.doc "review.Fresh#ldivLate(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0") "review.Fresh#ldivLate(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#ldivLate(JJ)J:0") "review.Fresh#ldivLate(JJ)J"

achates_tv_words _root_.Ir.doc "review.Fresh#ldivLate(JJ)J"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#lmulEmbed(J)J"

achates_tv_active_leaf "active:review.Fresh#lmulEmbed(J)J:0" ["review.Fresh#lmulEmbed(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0") "review.Fresh#lmulEmbed(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#lmulEmbed(J)J") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#lmulEmbed(J)J" (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#lmulEmbed(J)J" (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#lmulEmbed(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#lmulEmbed(J)J"

achates_tv_route_record _root_.Ir.doc "review.Fresh#lmulEmbed(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0") "review.Fresh#lmulEmbed(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lmulEmbed(J)J:0") "review.Fresh#lmulEmbed(J)J"

achates_tv_words _root_.Ir.doc "review.Fresh#lmulEmbed(J)J"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#mulEmbed(I)I"

achates_tv_active_leaf "active:review.Fresh#mulEmbed(I)I:0" ["review.Fresh#mulEmbed(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0") "review.Fresh#mulEmbed(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#mulEmbed(I)I") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#mulEmbed(I)I" (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#mulEmbed(I)I" (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#mulEmbed(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#mulEmbed(I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#mulEmbed(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0") "review.Fresh#mulEmbed(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#mulEmbed(I)I:0") "review.Fresh#mulEmbed(I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#mulEmbed(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#nestedDiv(III)I"

achates_tv_active_leaf "active:review.Fresh#nestedDiv(III)I:0" ["review.Fresh#nestedDiv(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0") "review.Fresh#nestedDiv(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#nestedDiv(III)I") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#nestedDiv(III)I" (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#nestedDiv(III)I" (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#nestedDiv(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#nestedDiv(III)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#nestedDiv(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0") "review.Fresh#nestedDiv(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#nestedDiv(III)I:0") "review.Fresh#nestedDiv(III)I"

achates_tv_words _root_.Ir.doc "review.Fresh#nestedDiv(III)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#postTwice(I)I"

achates_tv_active_leaf "active:review.Fresh#postTwice(I)I:0" ["review.Fresh#postTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#postTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#postTwice(I)I:0") "review.Fresh#postTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#postTwice(I)I") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#postTwice(I)I" (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#postTwice(I)I" (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#postTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#postTwice(I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#postTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0") "review.Fresh#postTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postTwice(I)I:0") "review.Fresh#postTwice(I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#postTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#remZero(II)I"

achates_tv_active_leaf "active:review.Fresh#remZero(II)I:0" ["review.Fresh#remZero(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#remZero(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#remZero(II)I:0") "review.Fresh#remZero(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#remZero(II)I") (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#remZero(II)I:0") (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#remZero(II)I" (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#remZero(II)I" (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#remZero(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#remZero(II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#remZero(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#remZero(II)I:0") "review.Fresh#remZero(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#remZero(II)I:0") (achates_tv_active% "active:review.Fresh#remZero(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#remZero(II)I:0") "review.Fresh#remZero(II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#remZero(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#selfPost(I)I"

achates_tv_active_leaf "active:review.Fresh#selfPost(I)I:0" ["review.Fresh#selfPost(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#selfPost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#selfPost(I)I:0") "review.Fresh#selfPost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#selfPost(I)I") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#selfPost(I)I" (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#selfPost(I)I" (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#selfPost(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#selfPost(I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#selfPost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0") "review.Fresh#selfPost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#selfPost(I)I:0") "review.Fresh#selfPost(I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#selfPost(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#shiftPost(IJ)I"

achates_tv_active_leaf "active:review.Fresh#shiftPost(IJ)I:0" ["review.Fresh#shiftPost(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0") "review.Fresh#shiftPost(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#shiftPost(IJ)I") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#shiftPost(IJ)I" (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#shiftPost(IJ)I" (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#shiftPost(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#shiftPost(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#shiftPost(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0") "review.Fresh#shiftPost(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#shiftPost(IJ)I:0") "review.Fresh#shiftPost(IJ)I"

achates_tv_words _root_.Ir.doc "review.Fresh#shiftPost(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#twoChecks(II)I"

achates_tv_active_leaf "active:review.Fresh#twoChecks(II)I:0" ["review.Fresh#twoChecks(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0") "review.Fresh#twoChecks(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#twoChecks(II)I") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#twoChecks(II)I" (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#twoChecks(II)I" (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#twoChecks(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#twoChecks(II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#twoChecks(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0") "review.Fresh#twoChecks(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoChecks(II)I:0") "review.Fresh#twoChecks(II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#twoChecks(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#widenPost(I)J"

achates_tv_active_leaf "active:review.Fresh#widenPost(I)J:0" ["review.Fresh#widenPost(I)J"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#widenPost(I)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#widenPost(I)J:0") "review.Fresh#widenPost(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#widenPost(I)J") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#widenPost(I)J" (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#widenPost(I)J" (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#widenPost(I)J"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#widenPost(I)J"

achates_tv_route_record _root_.Ir.doc "review.Fresh#widenPost(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0") "review.Fresh#widenPost(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#widenPost(I)J:0") "review.Fresh#widenPost(I)J"

achates_tv_words _root_.Ir.doc "review.Fresh#widenPost(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#addPost(I)I" _root_.review.Fresh.addPost

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#addSelf(I)I" _root_.review.Fresh.addSelf

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#chain3(JJJJ)J" _root_.review.Fresh.chain3

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#divAssign(III)I" _root_.review.Fresh.divAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#divByL2i(IJ)I" _root_.review.Fresh.divByL2i

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#divPost(II)I" _root_.review.Fresh.divPost

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#divSelf(II)I" _root_.review.Fresh.divSelf

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#divThenPost(II)I" _root_.review.Fresh.divThenPost

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#dupDiv(II)I" _root_.review.Fresh.dupDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#ldivLate(JJ)J" _root_.review.Fresh.ldivLate

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#lmulEmbed(J)J" _root_.review.Fresh.lmulEmbed

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#mulEmbed(I)I" _root_.review.Fresh.mulEmbed

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#nestedDiv(III)I" _root_.review.Fresh.nestedDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#postTwice(I)I" _root_.review.Fresh.postTwice

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#remZero(II)I" _root_.review.Fresh.remZero

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#selfPost(I)I" _root_.review.Fresh.selfPost

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#shiftPost(IJ)I" _root_.review.Fresh.shiftPost

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#twoChecks(II)I" _root_.review.Fresh.twoChecks

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#widenPost(I)J" _root_.review.Fresh.widenPost

-- tv-method: "review.Fresh#addPost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.addPost.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#addPost(I)I" _root_.review.Fresh.addPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#addSelf(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.addSelf.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#addSelf(I)I" _root_.review.Fresh.addSelf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#chain3(JJJJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem review.Fresh.chain3.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#chain3(JJJJ)J" _root_.review.Fresh.chain3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#divAssign(III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.divAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#divAssign(III)I" _root_.review.Fresh.divAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#divByL2i(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.idiv,op.l2i,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Fresh.divByL2i.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#divByL2i(IJ)I" _root_.review.Fresh.divByL2i [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#divPost(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.divPost.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#divPost(II)I" _root_.review.Fresh.divPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#divSelf(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.divSelf.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#divSelf(II)I" _root_.review.Fresh.divSelf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#divThenPost(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.divThenPost.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#divThenPost(II)I" _root_.review.Fresh.divThenPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#dupDiv(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.dupDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#dupDiv(II)I" _root_.review.Fresh.dupDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#ldivLate(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.ldiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem review.Fresh.ldivLate.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#ldivLate(JJ)J" _root_.review.Fresh.ldivLate [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#lmulEmbed(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem review.Fresh.lmulEmbed.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#lmulEmbed(J)J" _root_.review.Fresh.lmulEmbed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#mulEmbed(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.mulEmbed.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#mulEmbed(I)I" _root_.review.Fresh.mulEmbed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#nestedDiv(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.nestedDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#nestedDiv(III)I" _root_.review.Fresh.nestedDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#postTwice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.postTwice.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#postTwice(I)I" _root_.review.Fresh.postTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#remZero(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.remZero.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#remZero(II)I" _root_.review.Fresh.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#selfPost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.selfPost.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#selfPost(I)I" _root_.review.Fresh.selfPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#shiftPost(IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ishl,op.l2i,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Fresh.shiftPost.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#shiftPost(IJ)I" _root_.review.Fresh.shiftPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#twoChecks(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Fresh.twoChecks.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#twoChecks(II)I" _root_.review.Fresh.twoChecks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Fresh#widenPost(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Fresh.widenPost.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#widenPost(I)J" _root_.review.Fresh.widenPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
