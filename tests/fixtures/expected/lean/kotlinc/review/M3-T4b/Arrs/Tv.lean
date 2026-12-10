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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#bytes([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#early([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#fillTwo([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#fresh(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#rows([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#unitWrite([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ArrsKt#whenElem([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#bytes([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#early([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#fillTwo([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#fresh(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#rows([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#unitWrite([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#whenElem([II)I"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#bytes([BI)I"

achates_tv_active_leaf "active:review.ArrsKt#bytes([BI)I:0" ["review.ArrsKt#bytes([BI)I"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0") "review.ArrsKt#bytes([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#bytes([BI)I") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#bytes([BI)I" (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#bytes([BI)I" (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#bytes([BI)I"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#bytes([BI)I"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#bytes([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0") "review.ArrsKt#bytes([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#bytes([BI)I:0") "review.ArrsKt#bytes([BI)I"

achates_tv_words _root_.Ir.doc "review.ArrsKt#bytes([BI)I"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#early([II)I"

achates_tv_active_leaf "active:review.ArrsKt#early([II)I:0" ["review.ArrsKt#early([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#early([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#early([II)I:0") "review.ArrsKt#early([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#early([II)I") (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#early([II)I:0") (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#early([II)I" (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#early([II)I" (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#early([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#early([II)I"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#early([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#early([II)I:0") "review.ArrsKt#early([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#early([II)I:0") (achates_tv_active% "active:review.ArrsKt#early([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#early([II)I:0") "review.ArrsKt#early([II)I"

achates_tv_words _root_.Ir.doc "review.ArrsKt#early([II)I"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V"

achates_tv_active_leaf "active:review.ArrsKt#fillTwo([I[II)V:0" ["review.ArrsKt#fillTwo([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0") "review.ArrsKt#fillTwo([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V" (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V" (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0") "review.ArrsKt#fillTwo([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fillTwo([I[II)V:0") "review.ArrsKt#fillTwo([I[II)V"

achates_tv_words _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#fresh(I)[I"

achates_tv_active_leaf "active:review.ArrsKt#fresh(I)[I:0" ["review.ArrsKt#fresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0") "review.ArrsKt#fresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#fresh(I)[I") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#fresh(I)[I" (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#fresh(I)[I" (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#fresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#fresh(I)[I"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#fresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0") "review.ArrsKt#fresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#fresh(I)[I:0") "review.ArrsKt#fresh(I)[I"

achates_tv_words _root_.Ir.doc "review.ArrsKt#fresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#rows([[II)I"

achates_tv_active_leaf "active:review.ArrsKt#rows([[II)I:0" ["review.ArrsKt#rows([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0") "review.ArrsKt#rows([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#rows([[II)I") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#rows([[II)I" (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#rows([[II)I" (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#rows([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#rows([[II)I"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#rows([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0") "review.ArrsKt#rows([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#rows([[II)I:0") "review.ArrsKt#rows([[II)I"

achates_tv_words _root_.Ir.doc "review.ArrsKt#rows([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_active_leaf "active:review.ArrsKt#sizeOrNeg([I)I:0" ["review.ArrsKt#sizeOrNeg([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0") "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I" (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I" (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0") "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#sizeOrNeg([I)I:0") "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_words _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#unitWrite([II)V"

achates_tv_active_leaf "active:review.ArrsKt#unitWrite([II)V:0" ["review.ArrsKt#unitWrite([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0") "review.ArrsKt#unitWrite([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#unitWrite([II)V") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#unitWrite([II)V" (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#unitWrite([II)V" (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#unitWrite([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#unitWrite([II)V"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#unitWrite([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0") "review.ArrsKt#unitWrite([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#unitWrite([II)V:0") "review.ArrsKt#unitWrite([II)V"

achates_tv_words _root_.Ir.doc "review.ArrsKt#unitWrite([II)V"

achates_tv_activation_root _root_.Ir.doc "review.ArrsKt#whenElem([II)I"

achates_tv_active_leaf "active:review.ArrsKt#whenElem([II)I:0" ["review.ArrsKt#whenElem([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0") "review.ArrsKt#whenElem([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ArrsKt#whenElem([II)I") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ArrsKt#whenElem([II)I" (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ArrsKt#whenElem([II)I" (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_reads _root_.Ir.doc "review.ArrsKt#whenElem([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.ArrsKt#whenElem([II)I"

achates_tv_route_record _root_.Ir.doc "review.ArrsKt#whenElem([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0") "review.ArrsKt#whenElem([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ArrsKt#whenElem([II)I:0") "review.ArrsKt#whenElem([II)I"

achates_tv_words _root_.Ir.doc "review.ArrsKt#whenElem([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ArrsKt.early.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.ArrsKt.early.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ArrsKt.early.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ArrsKt.fillTwo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.ArrsKt.fillTwo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ArrsKt.fillTwo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ArrsKt.fresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.ArrsKt.fresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ArrsKt.fresh.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#bytes([BI)I" _root_.review.ArrsKt.bytes

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#early([II)I" _root_.review.ArrsKt.early

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V" _root_.review.ArrsKt.fillTwo

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#fresh(I)[I" _root_.review.ArrsKt.fresh

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#rows([[II)I" _root_.review.ArrsKt.rows

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I" _root_.review.ArrsKt.sizeOrNeg

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#unitWrite([II)V" _root_.review.ArrsKt.unitWrite

achates_tv_scalar_entry _root_.Ir.doc "review.ArrsKt#whenElem([II)I" _root_.review.ArrsKt.whenElem

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#bytes([BI)I" _root_.review.ArrsKt.bytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#bytes([BI)I" _root_.review.ArrsKt.bytes _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#bytes([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.ArrsKt.bytes.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#bytes([BI)I" _root_.review.ArrsKt.bytes [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#early([II)I" _root_.review.ArrsKt.early _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#early([II)I" _root_.review.ArrsKt.early _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#early([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.ArrsKt.early.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#early([II)I" _root_.review.ArrsKt.early [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#fillTwo([I[II)V" _root_.review.ArrsKt.fillTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#fillTwo([I[II)V" _root_.review.ArrsKt.fillTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#fillTwo([I[II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.ArrsKt.fillTwo.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#fillTwo([I[II)V" _root_.review.ArrsKt.fillTwo [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#fresh(I)[I" _root_.review.ArrsKt.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#fresh(I)[I" _root_.review.ArrsKt.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#fresh(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.ArrsKt.fresh.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#fresh(I)[I" _root_.review.ArrsKt.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#rows([[II)I" _root_.review.ArrsKt.rows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#rows([[II)I" _root_.review.ArrsKt.rows _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#rows([[II)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.ArrsKt.rows.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#rows([[II)I" _root_.review.ArrsKt.rows [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#sizeOrNeg([I)I" _root_.review.ArrsKt.sizeOrNeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#sizeOrNeg([I)I" _root_.review.ArrsKt.sizeOrNeg _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#sizeOrNeg([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.isnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.ArrsKt.sizeOrNeg.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#sizeOrNeg([I)I" _root_.review.ArrsKt.sizeOrNeg [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#unitWrite([II)V" _root_.review.ArrsKt.unitWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#unitWrite([II)V" _root_.review.ArrsKt.unitWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#unitWrite([II)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.ArrsKt.unitWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#unitWrite([II)V" _root_.review.ArrsKt.unitWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#whenElem([II)I" _root_.review.ArrsKt.whenElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ArrsKt#whenElem([II)I" _root_.review.ArrsKt.whenElem _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ArrsKt#whenElem([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.ArrsKt.whenElem.tv : _root_.Sem.tv _root_.Ir.doc "review.ArrsKt#whenElem([II)I" _root_.review.ArrsKt.whenElem [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
