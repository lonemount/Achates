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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#copyBound([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#dup2ArrayIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#dup2X1Row([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#dup2X2Form1([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#dup2X2Long([JIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#dupArray([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#dupRowStore([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#dupX2Value([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#elemIsNotPending([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#lenAfterStore([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#lenFresh([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#lenTwiceSame([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#pop2ArrayIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#rowThenNull([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stack#swapArrays([I[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#copyBound([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2ArrayIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X1Row([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X2Form1([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X2Long([JIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupArray([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupRowStore([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupX2Value([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#elemIsNotPending([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenAfterStore([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenFresh([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenTwiceSame([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#pop2ArrayIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#rowThenNull([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#swapArrays([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#copyBound([II)I"

achates_tv_active_leaf "active:review.Stack#copyBound([II)I:0" ["review.Stack#copyBound([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#copyBound([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#copyBound([II)I:0") "review.Stack#copyBound([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#copyBound([II)I") (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#copyBound([II)I:0") (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#copyBound([II)I" (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#copyBound([II)I" (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#copyBound([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#copyBound([II)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#copyBound([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#copyBound([II)I:0") "review.Stack#copyBound([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#copyBound([II)I:0") (achates_tv_active% "active:review.Stack#copyBound([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#copyBound([II)I:0") "review.Stack#copyBound([II)I"

achates_tv_words _root_.Ir.doc "review.Stack#copyBound([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I"

achates_tv_active_leaf "active:review.Stack#dup2ArrayIndex([II)I:0" ["review.Stack#dup2ArrayIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0") "review.Stack#dup2ArrayIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I" (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I" (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0") "review.Stack#dup2ArrayIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2ArrayIndex([II)I:0") "review.Stack#dup2ArrayIndex([II)I"

achates_tv_words _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#dup2X1Row([[II)I"

achates_tv_active_leaf "active:review.Stack#dup2X1Row([[II)I:0" ["review.Stack#dup2X1Row([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0") "review.Stack#dup2X1Row([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#dup2X1Row([[II)I") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#dup2X1Row([[II)I" (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#dup2X1Row([[II)I" (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#dup2X1Row([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#dup2X1Row([[II)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#dup2X1Row([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0") "review.Stack#dup2X1Row([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X1Row([[II)I:0") "review.Stack#dup2X1Row([[II)I"

achates_tv_words _root_.Ir.doc "review.Stack#dup2X1Row([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I"

achates_tv_active_leaf "active:review.Stack#dup2X2Form1([I[II)I:0" ["review.Stack#dup2X2Form1([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0") "review.Stack#dup2X2Form1([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I" (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I" (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0") "review.Stack#dup2X2Form1([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Form1([I[II)I:0") "review.Stack#dup2X2Form1([I[II)I"

achates_tv_words _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J"

achates_tv_active_leaf "active:review.Stack#dup2X2Long([JIJ)J:0" ["review.Stack#dup2X2Long([JIJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0") "review.Stack#dup2X2Long([JIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J" (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J" (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_reads _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J"

achates_tv_route_record _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0") "review.Stack#dup2X2Long([JIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dup2X2Long([JIJ)J:0") "review.Stack#dup2X2Long([JIJ)J"

achates_tv_words _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J"

achates_tv_activation_root _root_.Ir.doc "review.Stack#dupArray([I)I"

achates_tv_active_leaf "active:review.Stack#dupArray([I)I:0" ["review.Stack#dupArray([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#dupArray([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#dupArray([I)I:0") "review.Stack#dupArray([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#dupArray([I)I") (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupArray([I)I:0") (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#dupArray([I)I" (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#dupArray([I)I" (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#dupArray([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#dupArray([I)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#dupArray([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupArray([I)I:0") "review.Stack#dupArray([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupArray([I)I:0") (achates_tv_active% "active:review.Stack#dupArray([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupArray([I)I:0") "review.Stack#dupArray([I)I"

achates_tv_words _root_.Ir.doc "review.Stack#dupArray([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#dupRowStore([[III)V"

achates_tv_active_leaf "active:review.Stack#dupRowStore([[III)V:0" ["review.Stack#dupRowStore([[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0") "review.Stack#dupRowStore([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#dupRowStore([[III)V") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#dupRowStore([[III)V" (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#dupRowStore([[III)V" (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_reads _root_.Ir.doc "review.Stack#dupRowStore([[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#dupRowStore([[III)V"

achates_tv_route_record _root_.Ir.doc "review.Stack#dupRowStore([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0") "review.Stack#dupRowStore([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupRowStore([[III)V:0") "review.Stack#dupRowStore([[III)V"

achates_tv_words _root_.Ir.doc "review.Stack#dupRowStore([[III)V"

achates_tv_activation_root _root_.Ir.doc "review.Stack#dupX2Value([III)I"

achates_tv_active_leaf "active:review.Stack#dupX2Value([III)I:0" ["review.Stack#dupX2Value([III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0") "review.Stack#dupX2Value([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#dupX2Value([III)I") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#dupX2Value([III)I" (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#dupX2Value([III)I" (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#dupX2Value([III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#dupX2Value([III)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#dupX2Value([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0") "review.Stack#dupX2Value([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#dupX2Value([III)I:0") "review.Stack#dupX2Value([III)I"

achates_tv_words _root_.Ir.doc "review.Stack#dupX2Value([III)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#elemIsNotPending([II)I"

achates_tv_active_leaf "active:review.Stack#elemIsNotPending([II)I:0" ["review.Stack#elemIsNotPending([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0") "review.Stack#elemIsNotPending([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#elemIsNotPending([II)I") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#elemIsNotPending([II)I" (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#elemIsNotPending([II)I" (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#elemIsNotPending([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#elemIsNotPending([II)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#elemIsNotPending([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0") "review.Stack#elemIsNotPending([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#elemIsNotPending([II)I:0") "review.Stack#elemIsNotPending([II)I"

achates_tv_words _root_.Ir.doc "review.Stack#elemIsNotPending([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#lenAfterStore([I)I"

achates_tv_active_leaf "active:review.Stack#lenAfterStore([I)I:0" ["review.Stack#lenAfterStore([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0") "review.Stack#lenAfterStore([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#lenAfterStore([I)I") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#lenAfterStore([I)I" (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#lenAfterStore([I)I" (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#lenAfterStore([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#lenAfterStore([I)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#lenAfterStore([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0") "review.Stack#lenAfterStore([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenAfterStore([I)I:0") "review.Stack#lenAfterStore([I)I"

achates_tv_words _root_.Ir.doc "review.Stack#lenAfterStore([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#lenFresh([I[I)I"

achates_tv_active_leaf "active:review.Stack#lenFresh([I[I)I:0" ["review.Stack#lenFresh([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0") "review.Stack#lenFresh([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#lenFresh([I[I)I") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#lenFresh([I[I)I" (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#lenFresh([I[I)I" (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#lenFresh([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#lenFresh([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#lenFresh([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0") "review.Stack#lenFresh([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenFresh([I[I)I:0") "review.Stack#lenFresh([I[I)I"

achates_tv_words _root_.Ir.doc "review.Stack#lenFresh([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#lenTwiceSame([I)I"

achates_tv_active_leaf "active:review.Stack#lenTwiceSame([I)I:0" ["review.Stack#lenTwiceSame([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0") "review.Stack#lenTwiceSame([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#lenTwiceSame([I)I") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#lenTwiceSame([I)I" (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#lenTwiceSame([I)I" (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#lenTwiceSame([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#lenTwiceSame([I)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#lenTwiceSame([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0") "review.Stack#lenTwiceSame([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#lenTwiceSame([I)I:0") "review.Stack#lenTwiceSame([I)I"

achates_tv_words _root_.Ir.doc "review.Stack#lenTwiceSame([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I"

achates_tv_active_leaf "active:review.Stack#pop2ArrayIndex([II)I:0" ["review.Stack#pop2ArrayIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0") "review.Stack#pop2ArrayIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I" (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I" (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0") "review.Stack#pop2ArrayIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#pop2ArrayIndex([II)I:0") "review.Stack#pop2ArrayIndex([II)I"

achates_tv_words _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#rowThenNull([[II)I"

achates_tv_active_leaf "active:review.Stack#rowThenNull([[II)I:0" ["review.Stack#rowThenNull([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0") "review.Stack#rowThenNull([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#rowThenNull([[II)I") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#rowThenNull([[II)I" (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#rowThenNull([[II)I" (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#rowThenNull([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#rowThenNull([[II)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#rowThenNull([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0") "review.Stack#rowThenNull([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#rowThenNull([[II)I:0") "review.Stack#rowThenNull([[II)I"

achates_tv_words _root_.Ir.doc "review.Stack#rowThenNull([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stack#swapArrays([I[I)I"

achates_tv_active_leaf "active:review.Stack#swapArrays([I[I)I:0" ["review.Stack#swapArrays([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0") "review.Stack#swapArrays([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stack#swapArrays([I[I)I") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stack#swapArrays([I[I)I" (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stack#swapArrays([I[I)I" (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stack#swapArrays([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stack#swapArrays([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Stack#swapArrays([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0") "review.Stack#swapArrays([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stack#swapArrays([I[I)I:0") "review.Stack#swapArrays([I[I)I"

achates_tv_words _root_.Ir.doc "review.Stack#swapArrays([I[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#copyBound([II)I" _root_.review.Stack.copyBound

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I" _root_.review.Stack.dup2ArrayIndex

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#dup2X1Row([[II)I" _root_.review.Stack.dup2X1Row

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I" _root_.review.Stack.dup2X2Form1

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J" _root_.review.Stack.dup2X2Long

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#dupArray([I)I" _root_.review.Stack.dupArray

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#dupRowStore([[III)V" _root_.review.Stack.dupRowStore

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#dupX2Value([III)I" _root_.review.Stack.dupX2Value

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#elemIsNotPending([II)I" _root_.review.Stack.elemIsNotPending

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#lenAfterStore([I)I" _root_.review.Stack.lenAfterStore

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#lenFresh([I[I)I" _root_.review.Stack.lenFresh

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#lenTwiceSame([I)I" _root_.review.Stack.lenTwiceSame

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I" _root_.review.Stack.pop2ArrayIndex

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#rowThenNull([[II)I" _root_.review.Stack.rowThenNull

achates_tv_scalar_entry _root_.Ir.doc "review.Stack#swapArrays([I[I)I" _root_.review.Stack.swapArrays

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#copyBound([II)I" _root_.review.Stack.copyBound _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#copyBound([II)I" _root_.review.Stack.copyBound _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#copyBound([II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.copyBound.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#copyBound([II)I" _root_.review.Stack.copyBound [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2ArrayIndex([II)I" _root_.review.Stack.dup2ArrayIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2ArrayIndex([II)I" _root_.review.Stack.dup2ArrayIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#dup2ArrayIndex([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stack.dup2ArrayIndex.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#dup2ArrayIndex([II)I" _root_.review.Stack.dup2ArrayIndex [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X1Row([[II)I" _root_.review.Stack.dup2X1Row _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X1Row([[II)I" _root_.review.Stack.dup2X1Row _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#dup2X1Row([[II)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.dup2X1Row.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#dup2X1Row([[II)I" _root_.review.Stack.dup2X1Row [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X2Form1([I[II)I" _root_.review.Stack.dup2X2Form1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X2Form1([I[II)I" _root_.review.Stack.dup2X2Form1 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#dup2X2Form1([I[II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stack.dup2X2Form1.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#dup2X2Form1([I[II)I" _root_.review.Stack.dup2X2Form1 [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X2Long([JIJ)J" _root_.review.Stack.dup2X2Long _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dup2X2Long([JIJ)J" _root_.review.Stack.dup2X2Long _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#dup2X2Long([JIJ)J"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stack.dup2X2Long.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#dup2X2Long([JIJ)J" _root_.review.Stack.dup2X2Long [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupArray([I)I" _root_.review.Stack.dupArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupArray([I)I" _root_.review.Stack.dupArray _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#dupArray([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.dupArray.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#dupArray([I)I" _root_.review.Stack.dupArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupRowStore([[III)V" _root_.review.Stack.dupRowStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupRowStore([[III)V" _root_.review.Stack.dupRowStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#dupRowStore([[III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stack.dupRowStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#dupRowStore([[III)V" _root_.review.Stack.dupRowStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupX2Value([III)I" _root_.review.Stack.dupX2Value _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#dupX2Value([III)I" _root_.review.Stack.dupX2Value _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#dupX2Value([III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stack.dupX2Value.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#dupX2Value([III)I" _root_.review.Stack.dupX2Value [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#elemIsNotPending([II)I" _root_.review.Stack.elemIsNotPending _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#elemIsNotPending([II)I" _root_.review.Stack.elemIsNotPending _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#elemIsNotPending([II)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stack.elemIsNotPending.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#elemIsNotPending([II)I" _root_.review.Stack.elemIsNotPending [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenAfterStore([I)I" _root_.review.Stack.lenAfterStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenAfterStore([I)I" _root_.review.Stack.lenAfterStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#lenAfterStore([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.lenAfterStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#lenAfterStore([I)I" _root_.review.Stack.lenAfterStore [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenFresh([I[I)I" _root_.review.Stack.lenFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenFresh([I[I)I" _root_.review.Stack.lenFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#lenFresh([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.lenFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#lenFresh([I[I)I" _root_.review.Stack.lenFresh [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenTwiceSame([I)I" _root_.review.Stack.lenTwiceSame _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#lenTwiceSame([I)I" _root_.review.Stack.lenTwiceSame _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#lenTwiceSame([I)I"
-- tv-kinds: expr.alen,expr.binop,op.imul,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.lenTwiceSame.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#lenTwiceSame([I)I" _root_.review.Stack.lenTwiceSame [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#pop2ArrayIndex([II)I" _root_.review.Stack.pop2ArrayIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#pop2ArrayIndex([II)I" _root_.review.Stack.pop2ArrayIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#pop2ArrayIndex([II)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.pop2ArrayIndex.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#pop2ArrayIndex([II)I" _root_.review.Stack.pop2ArrayIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#rowThenNull([[II)I" _root_.review.Stack.rowThenNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#rowThenNull([[II)I" _root_.review.Stack.rowThenNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#rowThenNull([[II)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.rowThenNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#rowThenNull([[II)I" _root_.review.Stack.rowThenNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#swapArrays([I[I)I" _root_.review.Stack.swapArrays _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stack#swapArrays([I[I)I" _root_.review.Stack.swapArrays _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stack#swapArrays([I[I)I"
-- tv-kinds: expr.alen,expr.binop,op.isub,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stack.swapArrays.tv : _root_.Sem.tv _root_.Ir.doc "review.Stack#swapArrays([I[I)I" _root_.review.Stack.swapArrays [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
