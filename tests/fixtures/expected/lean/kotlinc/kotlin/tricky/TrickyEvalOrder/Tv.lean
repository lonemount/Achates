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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0" ["tricky.TrickyEvalOrderKt#assignInOperand(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0") "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0") "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignInOperand(I)I:0") "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0" ["tricky.TrickyEvalOrderKt#assignIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0") "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0") "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignIndex([II)I:0") "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0" ["tricky.TrickyEvalOrderKt#assignThenUse(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0") "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0") "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#assignThenUse(I)I:0") "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#chain(II)I:0" ["tricky.TrickyEvalOrderKt#chain(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0") "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0") "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#chain(II)I:0") "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0" ["tricky.TrickyEvalOrderKt#compoundArray([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0") "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0") "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundArray([II)I:0") "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0" ["tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0") "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0") "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#compoundIndexInc([II)I:0") "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0" ["tricky.TrickyEvalOrderKt#indexThenRhs([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0") "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0") "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#indexThenRhs([II)I:0") "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0" ["tricky.TrickyEvalOrderKt#longOrder(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0") "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0") "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#longOrder(J)J:0") "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0" ["tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0") "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0") "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#plusAssignOrder(I)I:0") "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#postPost(I)I:0" ["tricky.TrickyEvalOrderKt#postPost(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0") "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0") "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#postPost(I)I:0") "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#prePost(I)I:0" ["tricky.TrickyEvalOrderKt#prePost(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0") "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0") "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#prePost(I)I:0") "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0" ["tricky.TrickyEvalOrderKt#selfAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0") "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0") "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#selfAssign(I)I:0") "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_active_leaf "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0" ["tricky.TrickyEvalOrderKt#xorChain([III)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0") "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V" (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0") "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrderKt#xorChain([III)V:0") "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I" _root_.tricky.TrickyEvalOrderKt.assignInOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I" _root_.tricky.TrickyEvalOrderKt.assignIndex

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I" _root_.tricky.TrickyEvalOrderKt.assignThenUse

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I" _root_.tricky.TrickyEvalOrderKt.chain

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I" _root_.tricky.TrickyEvalOrderKt.compoundArray

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrderKt.compoundIndexInc

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrderKt.indexThenRhs

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J" _root_.tricky.TrickyEvalOrderKt.longOrder

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I" _root_.tricky.TrickyEvalOrderKt.plusAssignOrder

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I" _root_.tricky.TrickyEvalOrderKt.postPost

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I" _root_.tricky.TrickyEvalOrderKt.prePost

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I" _root_.tricky.TrickyEvalOrderKt.selfAssign

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V" _root_.tricky.TrickyEvalOrderKt.xorChain

-- tv-method: "tricky.TrickyEvalOrderKt#assignInOperand(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.assignInOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignInOperand(I)I" _root_.tricky.TrickyEvalOrderKt.assignInOperand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#assignIndex([II)I" _root_.tricky.TrickyEvalOrderKt.assignIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#assignIndex([II)I" _root_.tricky.TrickyEvalOrderKt.assignIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrderKt#assignIndex([II)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.assignIndex.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignIndex([II)I" _root_.tricky.TrickyEvalOrderKt.assignIndex [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrderKt#assignThenUse(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.assignThenUse.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#assignThenUse(I)I" _root_.tricky.TrickyEvalOrderKt.assignThenUse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrderKt#chain(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.chain.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#chain(II)I" _root_.tricky.TrickyEvalOrderKt.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#compoundArray([II)I" _root_.tricky.TrickyEvalOrderKt.compoundArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#compoundArray([II)I" _root_.tricky.TrickyEvalOrderKt.compoundArray _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrderKt#compoundArray([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.compoundArray.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundArray([II)I" _root_.tricky.TrickyEvalOrderKt.compoundArray [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrderKt.compoundIndexInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrderKt.compoundIndexInc _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.compoundIndexInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrderKt.compoundIndexInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrderKt.indexThenRhs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrderKt.indexThenRhs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrderKt#indexThenRhs([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.indexThenRhs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrderKt.indexThenRhs [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrderKt#longOrder(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.longOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#longOrder(J)J" _root_.tricky.TrickyEvalOrderKt.longOrder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.plusAssignOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I" _root_.tricky.TrickyEvalOrderKt.plusAssignOrder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrderKt#postPost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.postPost.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#postPost(I)I" _root_.tricky.TrickyEvalOrderKt.postPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrderKt#prePost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.prePost.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#prePost(I)I" _root_.tricky.TrickyEvalOrderKt.prePost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrderKt#selfAssign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.selfAssign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#selfAssign(I)I" _root_.tricky.TrickyEvalOrderKt.selfAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#xorChain([III)V" _root_.tricky.TrickyEvalOrderKt.xorChain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrderKt#xorChain([III)V" _root_.tricky.TrickyEvalOrderKt.xorChain _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrderKt#xorChain([III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrderKt.xorChain.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrderKt#xorChain([III)V" _root_.tricky.TrickyEvalOrderKt.xorChain [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
