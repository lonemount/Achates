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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0" ["tricky.TrickyEvalOrder#assignInOperand(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0") "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0") "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignInOperand(I)I:0") "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#assignIndex([II)I:0" ["tricky.TrickyEvalOrder#assignIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0") "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0") "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignIndex([II)I:0") "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0" ["tricky.TrickyEvalOrder#assignThenUse(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0") "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0") "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#assignThenUse(I)I:0") "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#chain(II)I:0" ["tricky.TrickyEvalOrder#chain(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0") "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0") "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#chain(II)I:0") "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#compoundArray([II)I:0" ["tricky.TrickyEvalOrder#compoundArray([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0") "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0") "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundArray([II)I:0") "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0" ["tricky.TrickyEvalOrder#compoundIndexInc([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0") "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0") "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#compoundIndexInc([II)I:0") "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0" ["tricky.TrickyEvalOrder#indexThenRhs([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0") "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0") "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#indexThenRhs([II)I:0") "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#longOrder(J)J:0" ["tricky.TrickyEvalOrder#longOrder(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0") "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J" (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J" (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0") "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#longOrder(J)J:0") "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0" ["tricky.TrickyEvalOrder#plusAssignOrder(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0") "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0") "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#plusAssignOrder(I)I:0") "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#postPost(I)I:0" ["tricky.TrickyEvalOrder#postPost(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0") "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0") "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#postPost(I)I:0") "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#prePost(I)I:0" ["tricky.TrickyEvalOrder#prePost(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0") "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0") "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#prePost(I)I:0") "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#selfAssign(I)I:0" ["tricky.TrickyEvalOrder#selfAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0") "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I" (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0") "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#selfAssign(I)I:0") "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_active_leaf "active:tricky.TrickyEvalOrder#xorChain([III)V:0" ["tricky.TrickyEvalOrder#xorChain([III)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0") "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V" (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V" (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0") "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyEvalOrder#xorChain([III)V:0") "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_words _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I" _root_.tricky.TrickyEvalOrder.assignInOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I" _root_.tricky.TrickyEvalOrder.assignIndex

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I" _root_.tricky.TrickyEvalOrder.assignThenUse

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I" _root_.tricky.TrickyEvalOrder.chain

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I" _root_.tricky.TrickyEvalOrder.compoundArray

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrder.compoundIndexInc

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrder.indexThenRhs

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J" _root_.tricky.TrickyEvalOrder.longOrder

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I" _root_.tricky.TrickyEvalOrder.plusAssignOrder

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I" _root_.tricky.TrickyEvalOrder.postPost

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I" _root_.tricky.TrickyEvalOrder.prePost

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I" _root_.tricky.TrickyEvalOrder.selfAssign

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V" _root_.tricky.TrickyEvalOrder.xorChain

-- tv-method: "tricky.TrickyEvalOrder#assignInOperand(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.assignInOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#assignInOperand(I)I" _root_.tricky.TrickyEvalOrder.assignInOperand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#assignIndex([II)I" _root_.tricky.TrickyEvalOrder.assignIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#assignIndex([II)I" _root_.tricky.TrickyEvalOrder.assignIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrder#assignIndex([II)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.assignIndex.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#assignIndex([II)I" _root_.tricky.TrickyEvalOrder.assignIndex [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrder#assignThenUse(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.assignThenUse.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#assignThenUse(I)I" _root_.tricky.TrickyEvalOrder.assignThenUse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrder#chain(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.chain.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#chain(II)I" _root_.tricky.TrickyEvalOrder.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#compoundArray([II)I" _root_.tricky.TrickyEvalOrder.compoundArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#compoundArray([II)I" _root_.tricky.TrickyEvalOrder.compoundArray _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrder#compoundArray([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.compoundArray.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#compoundArray([II)I" _root_.tricky.TrickyEvalOrder.compoundArray [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrder.compoundIndexInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrder.compoundIndexInc _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrder#compoundIndexInc([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.compoundIndexInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#compoundIndexInc([II)I" _root_.tricky.TrickyEvalOrder.compoundIndexInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrder.indexThenRhs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrder.indexThenRhs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrder#indexThenRhs([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.indexThenRhs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#indexThenRhs([II)I" _root_.tricky.TrickyEvalOrder.indexThenRhs [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrder#longOrder(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.longOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#longOrder(J)J" _root_.tricky.TrickyEvalOrder.longOrder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrder#plusAssignOrder(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.plusAssignOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#plusAssignOrder(I)I" _root_.tricky.TrickyEvalOrder.plusAssignOrder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrder#postPost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.postPost.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#postPost(I)I" _root_.tricky.TrickyEvalOrder.postPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrder#prePost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.prePost.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#prePost(I)I" _root_.tricky.TrickyEvalOrder.prePost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyEvalOrder#selfAssign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.selfAssign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#selfAssign(I)I" _root_.tricky.TrickyEvalOrder.selfAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#xorChain([III)V" _root_.tricky.TrickyEvalOrder.xorChain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyEvalOrder#xorChain([III)V" _root_.tricky.TrickyEvalOrder.xorChain _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyEvalOrder#xorChain([III)V"
-- tv-kinds: expr.binop,expr.load,op.ixor,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyEvalOrder.xorChain.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyEvalOrder#xorChain([III)V" _root_.tricky.TrickyEvalOrder.xorChain [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
