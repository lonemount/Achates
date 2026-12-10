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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0" ["pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0" ["pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0") "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0") "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I:0") "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0" ["pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0") "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0") "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I:0") "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0" ["pitfall.PitEvalOrderOperandsKt#condWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0") "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0") "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#condWrite([II)I:0") "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0" ["pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0") "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0") "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I:0") "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0" ["pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0") "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0") "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J:0") "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0" ["pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0") "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0") "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#postIncElem([II)I:0") "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0" ["pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0") "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0") "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#preIncElem([II)I:0") "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0" ["pitfall.PitEvalOrderOperandsKt#productWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#productWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0" ["pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I:0") "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0" ["pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0") "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0") "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I:0") "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_active_leaf "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0" ["pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0") "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I" (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0") "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I:0") "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.aliasWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperandsKt.bothSides

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperandsKt.byteOperand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.condWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.divisorWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperandsKt.longOperand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.postIncElem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.preIncElem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.productWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.readThenWrite

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperandsKt.storeInOperand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperandsKt.writeThenRead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.aliasWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.aliasWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.aliasWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#aliasWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.aliasWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperandsKt.bothSides _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperandsKt.bothSides _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.bothSides.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#bothSides([I[I)I" _root_.pitfall.PitEvalOrderOperandsKt.bothSides [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperandsKt.byteOperand _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperandsKt.byteOperand _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.byteOperand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#byteOperand([BI)I" _root_.pitfall.PitEvalOrderOperandsKt.byteOperand [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#condWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.condWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#condWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.condWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#condWrite([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmple,op.ineg,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.condWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#condWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.condWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.divisorWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.divisorWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,op.isub,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.divisorWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#divisorWrite([II)I" _root_.pitfall.PitEvalOrderOperandsKt.divisorWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperandsKt.longOperand _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperandsKt.longOperand _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.longOperand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#longOperand([JJ)J" _root_.pitfall.PitEvalOrderOperandsKt.longOperand [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.postIncElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.postIncElem _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.postIncElem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#postIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.postIncElem [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.preIncElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.preIncElem _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.preIncElem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#preIncElem([II)I" _root_.pitfall.PitEvalOrderOperandsKt.preIncElem [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#productWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.productWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#productWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.productWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#productWrite([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.productWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#productWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.productWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.readThenWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.readThenWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.readThenWrite.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#readThenWrite([I)I" _root_.pitfall.PitEvalOrderOperandsKt.readThenWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperandsKt.storeInOperand _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperandsKt.storeInOperand _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.storeInOperand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#storeInOperand([I[II)I" _root_.pitfall.PitEvalOrderOperandsKt.storeInOperand [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperandsKt.writeThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperandsKt.writeThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitEvalOrderOperandsKt.writeThenRead.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitEvalOrderOperandsKt#writeThenRead([I)I" _root_.pitfall.PitEvalOrderOperandsKt.writeThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
