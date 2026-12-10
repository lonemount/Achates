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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0" ["pitfall.PitEvalOrderOperands#aliasWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0") "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0") "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#aliasWrite([I)I:0") "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0" ["pitfall.PitEvalOrderOperands#bothSides([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0") "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0") "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#bothSides([I[I)I:0") "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0" ["pitfall.PitEvalOrderOperands#byteOperand([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0") "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0") "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#byteOperand([BI)I:0") "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0" ["pitfall.PitEvalOrderOperands#condWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0") "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0") "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#condWrite([II)I:0") "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0" ["pitfall.PitEvalOrderOperands#divisorWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0") "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0") "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#divisorWrite([II)I:0") "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0" ["pitfall.PitEvalOrderOperands#longOperand([JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0") "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0") "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#longOperand([JJ)J:0") "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0" ["pitfall.PitEvalOrderOperands#postIncElem([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0") "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0") "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#postIncElem([II)I:0") "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0" ["pitfall.PitEvalOrderOperands#preIncElem([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0") "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0") "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#preIncElem([II)I:0") "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0" ["pitfall.PitEvalOrderOperands#productWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0") "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0") "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#productWrite([I)I:0") "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0" ["pitfall.PitEvalOrderOperands#readThenWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0") "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0") "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#readThenWrite([I)I:0") "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0" ["pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0") "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0") "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#storeInOperand([I[II)I:0") "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0" ["pitfall.PitEvalOrderOperands#writeThenRead([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0") "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0") "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperands#writeThenRead([I)I:0") "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperands.aliasWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperands.bothSides

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperands.byteOperand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I" _root_.pitfall.PitEvalOrderOperands.condWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperands.divisorWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperands.longOperand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.postIncElem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.preIncElem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I" _root_.pitfall.PitEvalOrderOperands.productWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperands.readThenWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperands.storeInOperand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperands.writeThenRead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperands.aliasWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperands.aliasWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#aliasWrite([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.aliasWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperands.aliasWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperands.bothSides _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperands.bothSides _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#bothSides([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.bothSides.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperands.bothSides [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperands.byteOperand _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperands.byteOperand _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#byteOperand([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.byteOperand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperands.byteOperand [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#condWrite([II)I" _root_.pitfall.PitEvalOrderOperands.condWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#condWrite([II)I" _root_.pitfall.PitEvalOrderOperands.condWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#condWrite([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmple,op.ineg,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.condWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#condWrite([II)I" _root_.pitfall.PitEvalOrderOperands.condWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperands.divisorWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperands.divisorWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#divisorWrite([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,op.isub,place.elem,place.local,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.divisorWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperands.divisorWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperands.longOperand _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperands.longOperand _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#longOperand([JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.longOperand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperands.longOperand [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.postIncElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.postIncElem _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#postIncElem([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.postIncElem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.postIncElem [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.preIncElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.preIncElem _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#preIncElem([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.preIncElem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperands.preIncElem [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#productWrite([I)I" _root_.pitfall.PitEvalOrderOperands.productWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#productWrite([I)I" _root_.pitfall.PitEvalOrderOperands.productWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#productWrite([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.productWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#productWrite([I)I" _root_.pitfall.PitEvalOrderOperands.productWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperands.readThenWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperands.readThenWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#readThenWrite([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.readThenWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperands.readThenWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperands.storeInOperand _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperands.storeInOperand _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.storeInOperand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperands.storeInOperand [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperands.writeThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperands#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperands.writeThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperands#writeThenRead([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperands.writeThenRead.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperands#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperands.writeThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
