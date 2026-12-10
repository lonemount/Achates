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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#addJoin(Z[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#bit([ZII)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#charIndex([IC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#deep([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#longIndex([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#loopSwitch([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#switchElem([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#valueJoin(Z[IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#whileNull([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#addJoin(Z[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#bit([ZII)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#charIndex([IC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#deep([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#longIndex([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#loopSwitch([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#switchElem([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#valueJoin(Z[IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#whileNull([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#addJoin(Z[II)V"

achates_tv_active_leaf "active:review.Guards#addJoin(Z[II)V:0" ["review.Guards#addJoin(Z[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0") "review.Guards#addJoin(Z[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#addJoin(Z[II)V") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#addJoin(Z[II)V" (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#addJoin(Z[II)V" (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Guards#addJoin(Z[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#addJoin(Z[II)V"

achates_tv_route_record _root_.Ir.doc "review.Guards#addJoin(Z[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0") "review.Guards#addJoin(Z[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#addJoin(Z[II)V:0") "review.Guards#addJoin(Z[II)V"

achates_tv_words _root_.Ir.doc "review.Guards#addJoin(Z[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Guards#bit([ZII)Z"

achates_tv_active_leaf "active:review.Guards#bit([ZII)Z:0" ["review.Guards#bit([ZII)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#bit([ZII)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#bit([ZII)Z:0") "review.Guards#bit([ZII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#bit([ZII)Z") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#bit([ZII)Z" (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#bit([ZII)Z" (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_reads _root_.Ir.doc "review.Guards#bit([ZII)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#bit([ZII)Z"

achates_tv_route_record _root_.Ir.doc "review.Guards#bit([ZII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0") "review.Guards#bit([ZII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bit([ZII)Z:0") "review.Guards#bit([ZII)Z"

achates_tv_words _root_.Ir.doc "review.Guards#bit([ZII)Z"

achates_tv_activation_root _root_.Ir.doc "review.Guards#charIndex([IC)I"

achates_tv_active_leaf "active:review.Guards#charIndex([IC)I:0" ["review.Guards#charIndex([IC)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#charIndex([IC)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#charIndex([IC)I:0") "review.Guards#charIndex([IC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#charIndex([IC)I") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#charIndex([IC)I" (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#charIndex([IC)I" (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#charIndex([IC)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#charIndex([IC)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#charIndex([IC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0") "review.Guards#charIndex([IC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#charIndex([IC)I:0") "review.Guards#charIndex([IC)I"

achates_tv_words _root_.Ir.doc "review.Guards#charIndex([IC)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#deep([III)I"

achates_tv_active_leaf "active:review.Guards#deep([III)I:0" ["review.Guards#deep([III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#deep([III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#deep([III)I:0") "review.Guards#deep([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#deep([III)I") (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#deep([III)I:0") (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#deep([III)I" (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#deep([III)I" (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#deep([III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#deep([III)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#deep([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#deep([III)I:0") "review.Guards#deep([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#deep([III)I:0") (achates_tv_active% "active:review.Guards#deep([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#deep([III)I:0") "review.Guards#deep([III)I"

achates_tv_words _root_.Ir.doc "review.Guards#deep([III)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#longIndex([IJ)I"

achates_tv_active_leaf "active:review.Guards#longIndex([IJ)I:0" ["review.Guards#longIndex([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0") "review.Guards#longIndex([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#longIndex([IJ)I") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#longIndex([IJ)I" (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#longIndex([IJ)I" (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#longIndex([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#longIndex([IJ)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#longIndex([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0") "review.Guards#longIndex([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#longIndex([IJ)I:0") "review.Guards#longIndex([IJ)I"

achates_tv_words _root_.Ir.doc "review.Guards#longIndex([IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#loopSwitch([II)I"

achates_tv_active_leaf "active:review.Guards#loopSwitch([II)I:0" ["review.Guards#loopSwitch([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0") "review.Guards#loopSwitch([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#loopSwitch([II)I") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#loopSwitch([II)I" (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#loopSwitch([II)I" (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#loopSwitch([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#loopSwitch([II)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#loopSwitch([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0") "review.Guards#loopSwitch([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#loopSwitch([II)I:0") "review.Guards#loopSwitch([II)I"

achates_tv_words _root_.Ir.doc "review.Guards#loopSwitch([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#switchElem([II)I"

achates_tv_active_leaf "active:review.Guards#switchElem([II)I:0" ["review.Guards#switchElem([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#switchElem([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#switchElem([II)I:0") "review.Guards#switchElem([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#switchElem([II)I") (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#switchElem([II)I:0") (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#switchElem([II)I" (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#switchElem([II)I" (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#switchElem([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#switchElem([II)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#switchElem([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#switchElem([II)I:0") "review.Guards#switchElem([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#switchElem([II)I:0") (achates_tv_active% "active:review.Guards#switchElem([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#switchElem([II)I:0") "review.Guards#switchElem([II)I"

achates_tv_words _root_.Ir.doc "review.Guards#switchElem([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V"

achates_tv_active_leaf "active:review.Guards#valueJoin(Z[IIII)V:0" ["review.Guards#valueJoin(Z[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0") "review.Guards#valueJoin(Z[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V" (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V" (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_reads _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V"

achates_tv_route_record _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0") "review.Guards#valueJoin(Z[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#valueJoin(Z[IIII)V:0") "review.Guards#valueJoin(Z[IIII)V"

achates_tv_words _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V"

achates_tv_activation_root _root_.Ir.doc "review.Guards#whileNull([I)I"

achates_tv_active_leaf "active:review.Guards#whileNull([I)I:0" ["review.Guards#whileNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#whileNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#whileNull([I)I:0") "review.Guards#whileNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#whileNull([I)I") (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#whileNull([I)I:0") (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#whileNull([I)I" (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#whileNull([I)I" (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#whileNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#whileNull([I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#whileNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#whileNull([I)I:0") "review.Guards#whileNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#whileNull([I)I:0") (achates_tv_active% "active:review.Guards#whileNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#whileNull([I)I:0") "review.Guards#whileNull([I)I"

achates_tv_words _root_.Ir.doc "review.Guards#whileNull([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.loopSwitch.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.whileNull.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Guards.whileNull.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.whileNull.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#addJoin(Z[II)V" _root_.review.Guards.addJoin

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#bit([ZII)Z" _root_.review.Guards.bit

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#charIndex([IC)I" _root_.review.Guards.charIndex

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#deep([III)I" _root_.review.Guards.deep

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#longIndex([IJ)I" _root_.review.Guards.longIndex

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#loopSwitch([II)I" _root_.review.Guards.loopSwitch

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#switchElem([II)I" _root_.review.Guards.switchElem

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V" _root_.review.Guards.valueJoin

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#whileNull([I)I" _root_.review.Guards.whileNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#addJoin(Z[II)V" _root_.review.Guards.addJoin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#addJoin(Z[II)V" _root_.review.Guards.addJoin _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#addJoin(Z[II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Guards.addJoin.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#addJoin(Z[II)V" _root_.review.Guards.addJoin [1] [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#bit([ZII)Z" _root_.review.Guards.bit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#bit([ZII)Z" _root_.review.Guards.bit _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#bit([ZII)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Guards.bit.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#bit([ZII)Z" _root_.review.Guards.bit [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#charIndex([IC)I" _root_.review.Guards.charIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#charIndex([IC)I" _root_.review.Guards.charIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#charIndex([IC)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem review.Guards.charIndex.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#charIndex([IC)I" _root_.review.Guards.charIndex [] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#deep([III)I" _root_.review.Guards.deep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#deep([III)I" _root_.review.Guards.deep _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#deep([III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.outlined,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Guards.deep.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#deep([III)I" _root_.review.Guards.deep [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#longIndex([IJ)I" _root_.review.Guards.longIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#longIndex([IJ)I" _root_.review.Guards.longIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#longIndex([IJ)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.Guards.longIndex.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#longIndex([IJ)I" _root_.review.Guards.longIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#loopSwitch([II)I" _root_.review.Guards.loopSwitch _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#loopSwitch([II)I" _root_.review.Guards.loopSwitch _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#loopSwitch([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,stmt.switch,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Guards.loopSwitch.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#loopSwitch([II)I" _root_.review.Guards.loopSwitch [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#switchElem([II)I" _root_.review.Guards.switchElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#switchElem([II)I" _root_.review.Guards.switchElem _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#switchElem([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.switch,type.I,type.arr
-- tv-covered: yes
theorem review.Guards.switchElem.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#switchElem([II)I" _root_.review.Guards.switchElem [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#valueJoin(Z[IIII)V" _root_.review.Guards.valueJoin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#valueJoin(Z[IIII)V" _root_.review.Guards.valueJoin _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#valueJoin(Z[IIII)V"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Guards.valueJoin.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#valueJoin(Z[IIII)V" _root_.review.Guards.valueJoin [1] [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#whileNull([I)I" _root_.review.Guards.whileNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#whileNull([I)I" _root_.review.Guards.whileNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Guards#whileNull([I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isnull,place.local,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Guards.whileNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#whileNull([I)I" _root_.review.Guards.whileNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
