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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_active_leaf "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0" ["ownership.OwnKtNonNullTypes#addInto([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0") "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0") "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#addInto([I[I)V:0") "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_active_leaf "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0" ["ownership.OwnKtNonNullTypes#duplicate([I)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0") "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0") "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#duplicate([I)[I:0") "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_active_leaf "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0" ["ownership.OwnKtNonNullTypes#rowSum([[II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0") "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0") "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#rowSum([[II)I:0") "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_active_leaf "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0" ["ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0") "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0") "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#setRowCell([[IIII)V:0") "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_words _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_active_leaf "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0" ["ownership.OwnKtNonNullTypes#sumTwo([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0") "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0") "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#sumTwo([I[I)I:0") "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_active_leaf "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0" ["ownership.OwnKtNonNullTypes#duplicate([I)[I", "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") "ownership.OwnKtNonNullTypes#duplicate([I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtNonNullTypes#totalOfCopy([I)I:0") "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.addInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnKtNonNullTypes.addInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.addInto.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.duplicate.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnKtNonNullTypes.duplicate.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.duplicate.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.rowSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnKtNonNullTypes.rowSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.rowSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.sumTwo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnKtNonNullTypes.sumTwo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.sumTwo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.sumTwo.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnKtNonNullTypes.sumTwo.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.sumTwo.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.totalOfCopy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnKtNonNullTypes.totalOfCopy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtNonNullTypes.totalOfCopy.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V" _root_.ownership.OwnKtNonNullTypes.addInto

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I" _root_.ownership.OwnKtNonNullTypes.duplicate

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I" _root_.ownership.OwnKtNonNullTypes.rowSum

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V" _root_.ownership.OwnKtNonNullTypes.setRowCell

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I" _root_.ownership.OwnKtNonNullTypes.sumTwo

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" _root_.ownership.OwnKtNonNullTypes.totalOfCopy

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#addInto([I[I)V" _root_.ownership.OwnKtNonNullTypes.addInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#addInto([I[I)V" _root_.ownership.OwnKtNonNullTypes.addInto _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtNonNullTypes#addInto([I[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnKtNonNullTypes.addInto.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtNonNullTypes#addInto([I[I)V" _root_.ownership.OwnKtNonNullTypes.addInto [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#duplicate([I)[I" _root_.ownership.OwnKtNonNullTypes.duplicate _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#duplicate([I)[I" _root_.ownership.OwnKtNonNullTypes.duplicate _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtNonNullTypes#duplicate([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnKtNonNullTypes.duplicate.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtNonNullTypes#duplicate([I)[I" _root_.ownership.OwnKtNonNullTypes.duplicate [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#rowSum([[II)I" _root_.ownership.OwnKtNonNullTypes.rowSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#rowSum([[II)I" _root_.ownership.OwnKtNonNullTypes.rowSum _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtNonNullTypes#rowSum([[II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnKtNonNullTypes.rowSum.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtNonNullTypes#rowSum([[II)I" _root_.ownership.OwnKtNonNullTypes.rowSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V" _root_.ownership.OwnKtNonNullTypes.setRowCell _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V" _root_.ownership.OwnKtNonNullTypes.setRowCell _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnKtNonNullTypes.setRowCell.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtNonNullTypes#setRowCell([[IIII)V" _root_.ownership.OwnKtNonNullTypes.setRowCell [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#sumTwo([I[I)I" _root_.ownership.OwnKtNonNullTypes.sumTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#sumTwo([I[I)I" _root_.ownership.OwnKtNonNullTypes.sumTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtNonNullTypes#sumTwo([I[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnKtNonNullTypes.sumTwo.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtNonNullTypes#sumTwo([I[I)I" _root_.ownership.OwnKtNonNullTypes.sumTwo [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" _root_.ownership.OwnKtNonNullTypes.totalOfCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" _root_.ownership.OwnKtNonNullTypes.totalOfCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtNonNullTypes#totalOfCopy([I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnKtNonNullTypes.totalOfCopy.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtNonNullTypes#totalOfCopy([I)I" _root_.ownership.OwnKtNonNullTypes.totalOfCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
