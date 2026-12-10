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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0" ["tricky.ArrIndexIncrementKt#chainStore([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0") "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0") "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#chainStore([II)I:0") "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0" ["tricky.ArrIndexIncrementKt#compoundPost([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0") "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0") "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#compoundPost([II)V:0") "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0" ["tricky.ArrIndexIncrementKt#fillDecreasing([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0") "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0") "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillDecreasing([I)V:0") "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0" ["tricky.ArrIndexIncrementKt#fillIncreasing([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0") "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0") "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#fillIncreasing([I)V:0") "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0" ["tricky.ArrIndexIncrementKt#pairProduct([BI)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0") "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0") "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pairProduct([BI)I:0") "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#pop([II)I:0" ["tricky.ArrIndexIncrementKt#pop([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0") "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0") "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#pop([II)I:0") "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0" ["tricky.ArrIndexIncrementKt#preSelf([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0") "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0") "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#preSelf([II)I:0") "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#push([III)I:0" ["tricky.ArrIndexIncrementKt#push([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0") "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0") "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#push([III)I:0") "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0" ["tricky.ArrIndexIncrementKt#shiftAll([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0") "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0") "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftAll([I)I:0") "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0" ["tricky.ArrIndexIncrementKt#shiftOnce([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0") "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0") "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#shiftOnce([II)I:0") "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0" ["tricky.ArrIndexIncrementKt#sumEveryOther([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0") "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0") "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#sumEveryOther([I)I:0") "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_active_leaf "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0" ["tricky.ArrIndexIncrementKt#widenInc([JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0") "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J" (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0") "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrementKt#widenInc([JI)J:0") "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.fillDecreasing.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrementKt.fillDecreasing.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.fillDecreasing.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.fillIncreasing.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrementKt.fillIncreasing.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.fillIncreasing.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.shiftAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrementKt.shiftAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.shiftAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.sumEveryOther.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrementKt.sumEveryOther.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrementKt.sumEveryOther.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I" _root_.tricky.ArrIndexIncrementKt.chainStore

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V" _root_.tricky.ArrIndexIncrementKt.compoundPost

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillDecreasing

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillIncreasing

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I" _root_.tricky.ArrIndexIncrementKt.pairProduct

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I" _root_.tricky.ArrIndexIncrementKt.pop

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I" _root_.tricky.ArrIndexIncrementKt.preSelf

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I" _root_.tricky.ArrIndexIncrementKt.push

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I" _root_.tricky.ArrIndexIncrementKt.shiftAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I" _root_.tricky.ArrIndexIncrementKt.shiftOnce

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrementKt.sumEveryOther

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J" _root_.tricky.ArrIndexIncrementKt.widenInc

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#chainStore([II)I" _root_.tricky.ArrIndexIncrementKt.chainStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#chainStore([II)I" _root_.tricky.ArrIndexIncrementKt.chainStore _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#chainStore([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.chainStore.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#chainStore([II)I" _root_.tricky.ArrIndexIncrementKt.chainStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#compoundPost([II)V" _root_.tricky.ArrIndexIncrementKt.compoundPost _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#compoundPost([II)V" _root_.tricky.ArrIndexIncrementKt.compoundPost _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#compoundPost([II)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.compoundPost.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#compoundPost([II)V" _root_.tricky.ArrIndexIncrementKt.compoundPost [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillDecreasing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillDecreasing _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#fillDecreasing([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.fillDecreasing.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillDecreasing [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillIncreasing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillIncreasing _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#fillIncreasing([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.fillIncreasing.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrementKt.fillIncreasing [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#pairProduct([BI)I" _root_.tricky.ArrIndexIncrementKt.pairProduct _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#pairProduct([BI)I" _root_.tricky.ArrIndexIncrementKt.pairProduct _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#pairProduct([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.pairProduct.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#pairProduct([BI)I" _root_.tricky.ArrIndexIncrementKt.pairProduct [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#pop([II)I" _root_.tricky.ArrIndexIncrementKt.pop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#pop([II)I" _root_.tricky.ArrIndexIncrementKt.pop _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#pop([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.pop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#pop([II)I" _root_.tricky.ArrIndexIncrementKt.pop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#preSelf([II)I" _root_.tricky.ArrIndexIncrementKt.preSelf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#preSelf([II)I" _root_.tricky.ArrIndexIncrementKt.preSelf _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#preSelf([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.preSelf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#preSelf([II)I" _root_.tricky.ArrIndexIncrementKt.preSelf [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#push([III)I" _root_.tricky.ArrIndexIncrementKt.push _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#push([III)I" _root_.tricky.ArrIndexIncrementKt.push _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#push([III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.push.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#push([III)I" _root_.tricky.ArrIndexIncrementKt.push [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#shiftAll([I)I" _root_.tricky.ArrIndexIncrementKt.shiftAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#shiftAll([I)I" _root_.tricky.ArrIndexIncrementKt.shiftAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#shiftAll([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.shiftAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftAll([I)I" _root_.tricky.ArrIndexIncrementKt.shiftAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#shiftOnce([II)I" _root_.tricky.ArrIndexIncrementKt.shiftOnce _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#shiftOnce([II)I" _root_.tricky.ArrIndexIncrementKt.shiftOnce _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#shiftOnce([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.shiftOnce.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#shiftOnce([II)I" _root_.tricky.ArrIndexIncrementKt.shiftOnce [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrementKt.sumEveryOther _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrementKt.sumEveryOther _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#sumEveryOther([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.sumEveryOther.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrementKt.sumEveryOther [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#widenInc([JI)J" _root_.tricky.ArrIndexIncrementKt.widenInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrementKt#widenInc([JI)J" _root_.tricky.ArrIndexIncrementKt.widenInc _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrementKt#widenInc([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrementKt.widenInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrementKt#widenInc([JI)J" _root_.tricky.ArrIndexIncrementKt.widenInc [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
