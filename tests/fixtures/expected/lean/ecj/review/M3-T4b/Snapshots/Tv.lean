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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#checkOrder([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#copyOfCopy([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#maybeNullUse([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#nullLocalTested([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#paramNullTest([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#checkOrder([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#copyOfCopy([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#maybeNullUse([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#nullLocalTested([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#paramNullTest([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_active_leaf "active:review.Snapshots#aliasTwoLocals([[I)I:0" ["review.Snapshots#aliasTwoLocals([[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0") "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I" (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I" (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0") "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#aliasTwoLocals([[I)I:0") "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#checkOrder([III)I"

achates_tv_active_leaf "active:review.Snapshots#checkOrder([III)I:0" ["review.Snapshots#checkOrder([III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0") "review.Snapshots#checkOrder([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#checkOrder([III)I") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#checkOrder([III)I" (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#checkOrder([III)I" (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#checkOrder([III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#checkOrder([III)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#checkOrder([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0") "review.Snapshots#checkOrder([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#checkOrder([III)I:0") "review.Snapshots#checkOrder([III)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#checkOrder([III)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_active_leaf "active:review.Snapshots#copyLenAfterWrite([I)I:0" ["review.Snapshots#copyLenAfterWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0") "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I" (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I" (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0") "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyLenAfterWrite([I)I:0") "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I"

achates_tv_active_leaf "active:review.Snapshots#copyOfCopy([[II)I:0" ["review.Snapshots#copyOfCopy([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0") "review.Snapshots#copyOfCopy([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I" (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I" (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0") "review.Snapshots#copyOfCopy([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#copyOfCopy([[II)I:0") "review.Snapshots#copyOfCopy([[II)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_active_leaf "active:review.Snapshots#lenInIndex([[I[I)I:0" ["review.Snapshots#lenInIndex([[I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0") "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I" (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I" (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0") "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenInIndex([[I[I)I:0") "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_active_leaf "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0" ["review.Snapshots#lenOfFreshAfterMove([[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0") "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I" (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I" (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0") "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#lenOfFreshAfterMove([[I)I:0") "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I"

achates_tv_active_leaf "active:review.Snapshots#maybeNullUse([II)I:0" ["review.Snapshots#maybeNullUse([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0") "review.Snapshots#maybeNullUse([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I" (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I" (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0") "review.Snapshots#maybeNullUse([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#maybeNullUse([II)I:0") "review.Snapshots#maybeNullUse([II)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_active_leaf "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0" ["review.Snapshots#moveThenWriteViaSlot([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0") "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I" (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I" (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0") "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#moveThenWriteViaSlot([[II)I:0") "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I"

achates_tv_active_leaf "active:review.Snapshots#nullLocalTested([II)I:0" ["review.Snapshots#nullLocalTested([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0") "review.Snapshots#nullLocalTested([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I" (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I" (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0") "review.Snapshots#nullLocalTested([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#nullLocalTested([II)I:0") "review.Snapshots#nullLocalTested([II)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#paramNullTest([II)I"

achates_tv_active_leaf "active:review.Snapshots#paramNullTest([II)I:0" ["review.Snapshots#paramNullTest([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0") "review.Snapshots#paramNullTest([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#paramNullTest([II)I") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#paramNullTest([II)I" (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#paramNullTest([II)I" (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#paramNullTest([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#paramNullTest([II)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#paramNullTest([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0") "review.Snapshots#paramNullTest([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#paramNullTest([II)I:0") "review.Snapshots#paramNullTest([II)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#paramNullTest([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_active_leaf "active:review.Snapshots#rowLenAfterWrite([[I)I:0" ["review.Snapshots#rowLenAfterWrite([[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0") "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I" (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I" (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0") "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowLenAfterWrite([[I)I:0") "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_active_leaf "active:review.Snapshots#rowOfFreshRead(I)I:0" ["review.Snapshots#rowOfFreshRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0") "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I" (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I" (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_route_record _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0") "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Snapshots#rowOfFreshRead(I)I:0") "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_words _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I" _root_.review.Snapshots.aliasTwoLocals

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#checkOrder([III)I" _root_.review.Snapshots.checkOrder

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I" _root_.review.Snapshots.copyLenAfterWrite

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I" _root_.review.Snapshots.copyOfCopy

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I" _root_.review.Snapshots.lenInIndex

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I" _root_.review.Snapshots.lenOfFreshAfterMove

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I" _root_.review.Snapshots.maybeNullUse

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I" _root_.review.Snapshots.moveThenWriteViaSlot

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I" _root_.review.Snapshots.nullLocalTested

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#paramNullTest([II)I" _root_.review.Snapshots.paramNullTest

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I" _root_.review.Snapshots.rowLenAfterWrite

achates_tv_scalar_entry _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I" _root_.review.Snapshots.rowOfFreshRead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#aliasTwoLocals([[I)I" _root_.review.Snapshots.aliasTwoLocals _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#aliasTwoLocals([[I)I" _root_.review.Snapshots.aliasTwoLocals _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#aliasTwoLocals([[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Snapshots.aliasTwoLocals.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#aliasTwoLocals([[I)I" _root_.review.Snapshots.aliasTwoLocals [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#checkOrder([III)I" _root_.review.Snapshots.checkOrder _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#checkOrder([III)I" _root_.review.Snapshots.checkOrder _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#checkOrder([III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.isub,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Snapshots.checkOrder.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#checkOrder([III)I" _root_.review.Snapshots.checkOrder [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#copyLenAfterWrite([I)I" _root_.review.Snapshots.copyLenAfterWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#copyLenAfterWrite([I)I" _root_.review.Snapshots.copyLenAfterWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#copyLenAfterWrite([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Snapshots.copyLenAfterWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#copyLenAfterWrite([I)I" _root_.review.Snapshots.copyLenAfterWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#copyOfCopy([[II)I" _root_.review.Snapshots.copyOfCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#copyOfCopy([[II)I" _root_.review.Snapshots.copyOfCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#copyOfCopy([[II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Snapshots.copyOfCopy.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#copyOfCopy([[II)I" _root_.review.Snapshots.copyOfCopy [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#lenInIndex([[I[I)I" _root_.review.Snapshots.lenInIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#lenInIndex([[I[I)I" _root_.review.Snapshots.lenInIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#lenInIndex([[I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Snapshots.lenInIndex.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#lenInIndex([[I[I)I" _root_.review.Snapshots.lenInIndex [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#lenOfFreshAfterMove([[I)I" _root_.review.Snapshots.lenOfFreshAfterMove _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#lenOfFreshAfterMove([[I)I" _root_.review.Snapshots.lenOfFreshAfterMove _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#lenOfFreshAfterMove([[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Snapshots.lenOfFreshAfterMove.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#lenOfFreshAfterMove([[I)I" _root_.review.Snapshots.lenOfFreshAfterMove [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#maybeNullUse([II)I" _root_.review.Snapshots.maybeNullUse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#maybeNullUse([II)I" _root_.review.Snapshots.maybeNullUse _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#maybeNullUse([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Snapshots.maybeNullUse.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#maybeNullUse([II)I" _root_.review.Snapshots.maybeNullUse [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#moveThenWriteViaSlot([[II)I" _root_.review.Snapshots.moveThenWriteViaSlot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#moveThenWriteViaSlot([[II)I" _root_.review.Snapshots.moveThenWriteViaSlot _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#moveThenWriteViaSlot([[II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Snapshots.moveThenWriteViaSlot.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#moveThenWriteViaSlot([[II)I" _root_.review.Snapshots.moveThenWriteViaSlot [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#nullLocalTested([II)I" _root_.review.Snapshots.nullLocalTested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#nullLocalTested([II)I" _root_.review.Snapshots.nullLocalTested _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#nullLocalTested([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,op.icmple,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Snapshots.nullLocalTested.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#nullLocalTested([II)I" _root_.review.Snapshots.nullLocalTested [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#paramNullTest([II)I" _root_.review.Snapshots.paramNullTest _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#paramNullTest([II)I" _root_.review.Snapshots.paramNullTest _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#paramNullTest([II)I"
-- tv-kinds: cond.nullcmp,expr.binop,expr.const,expr.load,op.iadd,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Snapshots.paramNullTest.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#paramNullTest([II)I" _root_.review.Snapshots.paramNullTest [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#rowLenAfterWrite([[I)I" _root_.review.Snapshots.rowLenAfterWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#rowLenAfterWrite([[I)I" _root_.review.Snapshots.rowLenAfterWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#rowLenAfterWrite([[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Snapshots.rowLenAfterWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#rowLenAfterWrite([[I)I" _root_.review.Snapshots.rowLenAfterWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#rowOfFreshRead(I)I" _root_.review.Snapshots.rowOfFreshRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Snapshots#rowOfFreshRead(I)I" _root_.review.Snapshots.rowOfFreshRead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Snapshots#rowOfFreshRead(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Snapshots.rowOfFreshRead.tv : _root_.Sem.tv _root_.Ir.doc "review.Snapshots#rowOfFreshRead(I)I" _root_.review.Snapshots.rowOfFreshRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
