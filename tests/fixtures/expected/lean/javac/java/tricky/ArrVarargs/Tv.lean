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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#add([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#addFresh([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#bump(I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#callBump(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#callNone()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#callThree(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrVarargs#sum([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#add([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#addFresh([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#bump(I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callBump(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callNone()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callThree(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V"

achates_tv_active_leaf "active:tricky.ArrVarargs#add([I[I)V:0" ["tricky.ArrVarargs#add([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0") "tricky.ArrVarargs#add([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V" (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V" (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0") "tricky.ArrVarargs#add([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#add([I[I)V:0") "tricky.ArrVarargs#add([I[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V" "tricky.ArrVarargs#add([I[I)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V" "tricky.ArrVarargs#addFresh([II)V" "tricky.ArrVarargs#add([I[I)V"

achates_tv_active_leaf "active:tricky.ArrVarargs#addFresh([II)V:0" ["tricky.ArrVarargs#add([I[I)V", "tricky.ArrVarargs#addFresh([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") "tricky.ArrVarargs#add([I[I)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") "tricky.ArrVarargs#addFresh([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V" (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V" (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") "tricky.ArrVarargs#add([I[I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") "tricky.ArrVarargs#addFresh([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#addFresh([II)V:0") "tricky.ArrVarargs#addFresh([II)V"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I"

achates_tv_active_leaf "active:tricky.ArrVarargs#bump(I[I)I:0" ["tricky.ArrVarargs#bump(I[I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0") "tricky.ArrVarargs#bump(I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I" (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I" (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0") "tricky.ArrVarargs#bump(I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#bump(I[I)I:0") "tricky.ArrVarargs#bump(I[I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I" "tricky.ArrVarargs#bump(I[I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I" "tricky.ArrVarargs#callBump(III)I" "tricky.ArrVarargs#bump(I[I)I"

achates_tv_active_leaf "active:tricky.ArrVarargs#callBump(III)I:0" ["tricky.ArrVarargs#bump(I[I)I", "tricky.ArrVarargs#callBump(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") "tricky.ArrVarargs#bump(I[I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") "tricky.ArrVarargs#callBump(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I" (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I" (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") "tricky.ArrVarargs#bump(I[I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") "tricky.ArrVarargs#callBump(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callBump(III)I:0") "tricky.ArrVarargs#callBump(III)I"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#callNone()I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ArrVarargs#callNone()I" "tricky.ArrVarargs#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ArrVarargs#callNone()I" "tricky.ArrVarargs#callNone()I" "tricky.ArrVarargs#sum([I)I"

achates_tv_active_leaf "active:tricky.ArrVarargs#callNone()I:0" ["tricky.ArrVarargs#callNone()I", "tricky.ArrVarargs#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") "tricky.ArrVarargs#callNone()I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#callNone()I") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#sum([I)I") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#callNone()I" (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#callNone()I" (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#callNone()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#callNone()I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#callNone()I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") "tricky.ArrVarargs#callNone()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callNone()I:0") "tricky.ArrVarargs#callNone()I"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#callNone()I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I" "tricky.ArrVarargs#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I" "tricky.ArrVarargs#callPassArray([I)I" "tricky.ArrVarargs#sum([I)I"

achates_tv_active_leaf "active:tricky.ArrVarargs#callPassArray([I)I:0" ["tricky.ArrVarargs#callPassArray([I)I", "tricky.ArrVarargs#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#sum([I)I") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I" (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I" (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callPassArray([I)I:0") "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I" "tricky.ArrVarargs#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I" "tricky.ArrVarargs#callThree(III)I" "tricky.ArrVarargs#sum([I)I"

achates_tv_active_leaf "active:tricky.ArrVarargs#callThree(III)I:0" ["tricky.ArrVarargs#callThree(III)I", "tricky.ArrVarargs#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") "tricky.ArrVarargs#callThree(III)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#sum([I)I") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I" (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I" (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") "tricky.ArrVarargs#callThree(III)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#callThree(III)I:0") "tricky.ArrVarargs#callThree(III)I"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrVarargs#sum([I)I"

achates_tv_active_leaf "active:tricky.ArrVarargs#sum([I)I:0" ["tricky.ArrVarargs#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrVarargs#sum([I)I") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrVarargs#sum([I)I" (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrVarargs#sum([I)I" (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrVarargs#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrVarargs#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrVarargs#sum([I)I:0") "tricky.ArrVarargs#sum([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrVarargs#sum([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrVarargs.add.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrVarargs.add.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrVarargs.add.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrVarargs.bump.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrVarargs.bump.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrVarargs.bump.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrVarargs.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrVarargs.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrVarargs.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V" _root_.tricky.ArrVarargs.add

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V" _root_.tricky.ArrVarargs.addFresh

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I" _root_.tricky.ArrVarargs.bump

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I" _root_.tricky.ArrVarargs.callBump

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#callNone()I" _root_.tricky.ArrVarargs.callNone

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I" _root_.tricky.ArrVarargs.callPassArray

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I" _root_.tricky.ArrVarargs.callThree

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrVarargs#sum([I)I" _root_.tricky.ArrVarargs.sum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#add([I[I)V" _root_.tricky.ArrVarargs.add _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#add([I[I)V" _root_.tricky.ArrVarargs.add _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#add([I[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrVarargs.add.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#add([I[I)V" _root_.tricky.ArrVarargs.add [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#addFresh([II)V" _root_.tricky.ArrVarargs.addFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#addFresh([II)V" _root_.tricky.ArrVarargs.addFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#addFresh([II)V"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrVarargs.addFresh.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#addFresh([II)V" _root_.tricky.ArrVarargs.addFresh [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#bump(I[I)I" _root_.tricky.ArrVarargs.bump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#bump(I[I)I" _root_.tricky.ArrVarargs.bump _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#bump(I[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrVarargs.bump.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#bump(I[I)I" _root_.tricky.ArrVarargs.bump [1] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callBump(III)I" _root_.tricky.ArrVarargs.callBump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callBump(III)I" _root_.tricky.ArrVarargs.callBump _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#callBump(III)I"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrVarargs.callBump.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#callBump(III)I" _root_.tricky.ArrVarargs.callBump [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#sum([I)I" _root_.tricky.ArrVarargs.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#sum([I)I" _root_.tricky.ArrVarargs.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrVarargs.sum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#sum([I)I" _root_.tricky.ArrVarargs.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callNone()I" _root_.tricky.ArrVarargs.callNone _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callNone()I" _root_.tricky.ArrVarargs.callNone _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#callNone()I"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrVarargs.callNone.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#callNone()I" _root_.tricky.ArrVarargs.callNone [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callPassArray([I)I" _root_.tricky.ArrVarargs.callPassArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callPassArray([I)I" _root_.tricky.ArrVarargs.callPassArray _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#callPassArray([I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrVarargs.callPassArray.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#callPassArray([I)I" _root_.tricky.ArrVarargs.callPassArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callThree(III)I" _root_.tricky.ArrVarargs.callThree _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrVarargs#callThree(III)I" _root_.tricky.ArrVarargs.callThree _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrVarargs#callThree(III)I"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrVarargs.callThree.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrVarargs#callThree(III)I" _root_.tricky.ArrVarargs.callThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
