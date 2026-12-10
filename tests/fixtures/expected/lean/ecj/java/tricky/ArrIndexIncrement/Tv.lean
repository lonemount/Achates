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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#push([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#push([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#chainStore([II)I:0" ["tricky.ArrIndexIncrement#chainStore([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0") "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0") "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#chainStore([II)I:0") "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#compoundPost([II)V:0" ["tricky.ArrIndexIncrement#compoundPost([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0") "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V" (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V" (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0") "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#compoundPost([II)V:0") "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0" ["tricky.ArrIndexIncrement#fillDecreasing([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0") "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0") "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillDecreasing([I)V:0") "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0" ["tricky.ArrIndexIncrement#fillIncreasing([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0") "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V" (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0") "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#fillIncreasing([I)V:0") "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0" ["tricky.ArrIndexIncrement#pairProduct([BI)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0") "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0") "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pairProduct([BI)I:0") "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#pop([II)I:0" ["tricky.ArrIndexIncrement#pop([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0") "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0") "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#pop([II)I:0") "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#preSelf([II)I:0" ["tricky.ArrIndexIncrement#preSelf([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0") "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0") "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#preSelf([II)I:0") "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#push([III)I:0" ["tricky.ArrIndexIncrement#push([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0") "tricky.ArrIndexIncrement#push([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0") "tricky.ArrIndexIncrement#push([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#push([III)I:0") "tricky.ArrIndexIncrement#push([III)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#shiftAll([I)I:0" ["tricky.ArrIndexIncrement#shiftAll([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0") "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0") "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftAll([I)I:0") "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0" ["tricky.ArrIndexIncrement#shiftOnce([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0") "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0") "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#shiftOnce([II)I:0") "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0" ["tricky.ArrIndexIncrement#sumEveryOther([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0") "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I" (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0") "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#sumEveryOther([I)I:0") "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_active_leaf "active:tricky.ArrIndexIncrement#widenInc([JI)J:0" ["tricky.ArrIndexIncrement#widenInc([JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0") "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J" (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J" (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0") "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrIndexIncrement#widenInc([JI)J:0") "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_words _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.fillDecreasing.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrement.fillDecreasing.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.fillDecreasing.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.fillIncreasing.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrement.fillIncreasing.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.fillIncreasing.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.shiftAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrement.shiftAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.shiftAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.sumEveryOther.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrIndexIncrement.sumEveryOther.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrIndexIncrement.sumEveryOther.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I" _root_.tricky.ArrIndexIncrement.chainStore

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V" _root_.tricky.ArrIndexIncrement.compoundPost

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrement.fillDecreasing

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrement.fillIncreasing

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I" _root_.tricky.ArrIndexIncrement.pairProduct

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I" _root_.tricky.ArrIndexIncrement.pop

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I" _root_.tricky.ArrIndexIncrement.preSelf

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I" _root_.tricky.ArrIndexIncrement.push

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I" _root_.tricky.ArrIndexIncrement.shiftAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I" _root_.tricky.ArrIndexIncrement.shiftOnce

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrement.sumEveryOther

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J" _root_.tricky.ArrIndexIncrement.widenInc

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#chainStore([II)I" _root_.tricky.ArrIndexIncrement.chainStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#chainStore([II)I" _root_.tricky.ArrIndexIncrement.chainStore _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#chainStore([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.chainStore.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#chainStore([II)I" _root_.tricky.ArrIndexIncrement.chainStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#compoundPost([II)V" _root_.tricky.ArrIndexIncrement.compoundPost _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#compoundPost([II)V" _root_.tricky.ArrIndexIncrement.compoundPost _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#compoundPost([II)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.compoundPost.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#compoundPost([II)V" _root_.tricky.ArrIndexIncrement.compoundPost [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrement.fillDecreasing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrement.fillDecreasing _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#fillDecreasing([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.fillDecreasing.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#fillDecreasing([I)V" _root_.tricky.ArrIndexIncrement.fillDecreasing [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrement.fillIncreasing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrement.fillIncreasing _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#fillIncreasing([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.fillIncreasing.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#fillIncreasing([I)V" _root_.tricky.ArrIndexIncrement.fillIncreasing [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#pairProduct([BI)I" _root_.tricky.ArrIndexIncrement.pairProduct _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#pairProduct([BI)I" _root_.tricky.ArrIndexIncrement.pairProduct _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#pairProduct([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.pairProduct.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#pairProduct([BI)I" _root_.tricky.ArrIndexIncrement.pairProduct [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#pop([II)I" _root_.tricky.ArrIndexIncrement.pop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#pop([II)I" _root_.tricky.ArrIndexIncrement.pop _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#pop([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.pop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#pop([II)I" _root_.tricky.ArrIndexIncrement.pop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#preSelf([II)I" _root_.tricky.ArrIndexIncrement.preSelf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#preSelf([II)I" _root_.tricky.ArrIndexIncrement.preSelf _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#preSelf([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.preSelf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#preSelf([II)I" _root_.tricky.ArrIndexIncrement.preSelf [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#push([III)I" _root_.tricky.ArrIndexIncrement.push _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#push([III)I" _root_.tricky.ArrIndexIncrement.push _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#push([III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.push.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#push([III)I" _root_.tricky.ArrIndexIncrement.push [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#shiftAll([I)I" _root_.tricky.ArrIndexIncrement.shiftAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#shiftAll([I)I" _root_.tricky.ArrIndexIncrement.shiftAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#shiftAll([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.shiftAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#shiftAll([I)I" _root_.tricky.ArrIndexIncrement.shiftAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#shiftOnce([II)I" _root_.tricky.ArrIndexIncrement.shiftOnce _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#shiftOnce([II)I" _root_.tricky.ArrIndexIncrement.shiftOnce _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#shiftOnce([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.shiftOnce.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#shiftOnce([II)I" _root_.tricky.ArrIndexIncrement.shiftOnce [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrement.sumEveryOther _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrement.sumEveryOther _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#sumEveryOther([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.sumEveryOther.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#sumEveryOther([I)I" _root_.tricky.ArrIndexIncrement.sumEveryOther [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#widenInc([JI)J" _root_.tricky.ArrIndexIncrement.widenInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrIndexIncrement#widenInc([JI)J" _root_.tricky.ArrIndexIncrement.widenInc _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrIndexIncrement#widenInc([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.ArrIndexIncrement.widenInc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrIndexIncrement#widenInc([JI)J" _root_.tricky.ArrIndexIncrement.widenInc [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
