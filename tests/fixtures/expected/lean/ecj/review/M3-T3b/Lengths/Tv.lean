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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Lengths#copy([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Lengths#deadArmWrite([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Lengths#moveOnly([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Lengths#onlyTested([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Lengths#rowOfFresh(I)[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#copy([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#deadArmWrite([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#moveOnly([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#onlyTested([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#rowOfFresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Lengths#copy([I)[I"

achates_tv_active_leaf "active:review.Lengths#copy([I)[I:0" ["review.Lengths#copy([I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Lengths#copy([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Lengths#copy([I)[I:0") "review.Lengths#copy([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Lengths#copy([I)[I") (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#copy([I)[I:0") (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Lengths#copy([I)[I" (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Lengths#copy([I)[I" (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Lengths#copy([I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Lengths#copy([I)[I"

achates_tv_route_record _root_.Ir.doc "review.Lengths#copy([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#copy([I)[I:0") "review.Lengths#copy([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#copy([I)[I:0") (achates_tv_active% "active:review.Lengths#copy([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#copy([I)[I:0") "review.Lengths#copy([I)[I"

achates_tv_words _root_.Ir.doc "review.Lengths#copy([I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V"

achates_tv_active_leaf "active:review.Lengths#deadArmWrite([I[I)V:0" ["review.Lengths#deadArmWrite([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0") "review.Lengths#deadArmWrite([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V" (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V" (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0") "review.Lengths#deadArmWrite([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#deadArmWrite([I[I)V:0") "review.Lengths#deadArmWrite([I[I)V"

achates_tv_words _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_active_leaf "active:review.Lengths#lenThenReassign([[I[I[I)V:0" ["review.Lengths#lenThenReassign([[I[I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0") "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V" (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V" (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0") "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#lenThenReassign([[I[I[I)V:0") "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_words _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Lengths#moveOnly([[III)V"

achates_tv_active_leaf "active:review.Lengths#moveOnly([[III)V:0" ["review.Lengths#moveOnly([[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0") "review.Lengths#moveOnly([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Lengths#moveOnly([[III)V") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Lengths#moveOnly([[III)V" (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Lengths#moveOnly([[III)V" (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_reads _root_.Ir.doc "review.Lengths#moveOnly([[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.Lengths#moveOnly([[III)V"

achates_tv_route_record _root_.Ir.doc "review.Lengths#moveOnly([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0") "review.Lengths#moveOnly([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#moveOnly([[III)V:0") "review.Lengths#moveOnly([[III)V"

achates_tv_words _root_.Ir.doc "review.Lengths#moveOnly([[III)V"

achates_tv_activation_root _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_active_leaf "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0" ["review.Lengths#movedIntoFreshThenReturned(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0") "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I" (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I" (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_route_record _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0") "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#movedIntoFreshThenReturned(I)[I:0") "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_words _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Lengths#onlyTested([II)I"

achates_tv_active_leaf "active:review.Lengths#onlyTested([II)I:0" ["review.Lengths#onlyTested([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0") "review.Lengths#onlyTested([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Lengths#onlyTested([II)I") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Lengths#onlyTested([II)I" (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Lengths#onlyTested([II)I" (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Lengths#onlyTested([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Lengths#onlyTested([II)I"

achates_tv_route_record _root_.Ir.doc "review.Lengths#onlyTested([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0") "review.Lengths#onlyTested([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#onlyTested([II)I:0") "review.Lengths#onlyTested([II)I"

achates_tv_words _root_.Ir.doc "review.Lengths#onlyTested([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I"

achates_tv_active_leaf "active:review.Lengths#rowOfFresh(I)[I:0" ["review.Lengths#rowOfFresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0") "review.Lengths#rowOfFresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I" (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I" (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I"

achates_tv_route_record _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0") "review.Lengths#rowOfFresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Lengths#rowOfFresh(I)[I:0") "review.Lengths#rowOfFresh(I)[I"

achates_tv_words _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Lengths.copy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Lengths.copy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Lengths.copy.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Lengths#copy([I)[I" _root_.review.Lengths.copy

achates_tv_scalar_entry _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V" _root_.review.Lengths.deadArmWrite

achates_tv_scalar_entry _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V" _root_.review.Lengths.lenThenReassign

achates_tv_scalar_entry _root_.Ir.doc "review.Lengths#moveOnly([[III)V" _root_.review.Lengths.moveOnly

achates_tv_scalar_entry _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I" _root_.review.Lengths.movedIntoFreshThenReturned

achates_tv_scalar_entry _root_.Ir.doc "review.Lengths#onlyTested([II)I" _root_.review.Lengths.onlyTested

achates_tv_scalar_entry _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I" _root_.review.Lengths.rowOfFresh

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#copy([I)[I" _root_.review.Lengths.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#copy([I)[I" _root_.review.Lengths.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Lengths#copy([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Lengths.copy.tv : _root_.Sem.tv _root_.Ir.doc "review.Lengths#copy([I)[I" _root_.review.Lengths.copy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#deadArmWrite([I[I)V" _root_.review.Lengths.deadArmWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#deadArmWrite([I[I)V" _root_.review.Lengths.deadArmWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Lengths#deadArmWrite([I[I)V"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Lengths.deadArmWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.Lengths#deadArmWrite([I[I)V" _root_.review.Lengths.deadArmWrite [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#lenThenReassign([[I[I[I)V" _root_.review.Lengths.lenThenReassign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#lenThenReassign([[I[I[I)V" _root_.review.Lengths.lenThenReassign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Lengths#lenThenReassign([[I[I[I)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Lengths.lenThenReassign.tv : _root_.Sem.tv _root_.Ir.doc "review.Lengths#lenThenReassign([[I[I[I)V" _root_.review.Lengths.lenThenReassign [0, 2] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#moveOnly([[III)V" _root_.review.Lengths.moveOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#moveOnly([[III)V" _root_.review.Lengths.moveOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Lengths#moveOnly([[III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Lengths.moveOnly.tv : _root_.Sem.tv _root_.Ir.doc "review.Lengths#moveOnly([[III)V" _root_.review.Lengths.moveOnly [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#movedIntoFreshThenReturned(I)[I" _root_.review.Lengths.movedIntoFreshThenReturned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#movedIntoFreshThenReturned(I)[I" _root_.review.Lengths.movedIntoFreshThenReturned _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Lengths#movedIntoFreshThenReturned(I)[I"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Lengths.movedIntoFreshThenReturned.tv : _root_.Sem.tv _root_.Ir.doc "review.Lengths#movedIntoFreshThenReturned(I)[I" _root_.review.Lengths.movedIntoFreshThenReturned [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#onlyTested([II)I" _root_.review.Lengths.onlyTested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#onlyTested([II)I" _root_.review.Lengths.onlyTested _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Lengths#onlyTested([II)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Lengths.onlyTested.tv : _root_.Sem.tv _root_.Ir.doc "review.Lengths#onlyTested([II)I" _root_.review.Lengths.onlyTested [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#rowOfFresh(I)[I" _root_.review.Lengths.rowOfFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Lengths#rowOfFresh(I)[I" _root_.review.Lengths.rowOfFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Lengths#rowOfFresh(I)[I"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Lengths.rowOfFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.Lengths#rowOfFresh(I)[I" _root_.review.Lengths.rowOfFresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
