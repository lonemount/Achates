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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#minSize()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#negConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#minSize()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#negConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#lenB(I)I:0" ["spec.ArrNegSizeKt#lenB(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0") "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0") "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenB(I)I:0") "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#lenC(I)I:0" ["spec.ArrNegSizeKt#lenC(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0") "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0") "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenC(I)I:0") "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#lenI(I)I:0" ["spec.ArrNegSizeKt#lenI(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0") "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0") "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenI(I)I:0") "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#lenJ(I)I:0" ["spec.ArrNegSizeKt#lenJ(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0") "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0") "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenJ(I)I:0") "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#lenS(I)I:0" ["spec.ArrNegSizeKt#lenS(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0") "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0") "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenS(I)I:0") "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#lenZ(I)I:0" ["spec.ArrNegSizeKt#lenZ(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0") "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I" (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0") "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#lenZ(I)I:0") "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#minSize()I:0" ["spec.ArrNegSizeKt#minSize()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0") "spec.ArrNegSizeKt#minSize()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I" (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I" (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0") "spec.ArrNegSizeKt#minSize()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#minSize()I:0") "spec.ArrNegSizeKt#minSize()I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#negConst()I:0" ["spec.ArrNegSizeKt#negConst()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0") "spec.ArrNegSizeKt#negConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I" (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I" (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0") "spec.ArrNegSizeKt#negConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#negConst()I:0") "spec.ArrNegSizeKt#negConst()I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_active_leaf "active:spec.ArrNegSizeKt#sizeSum(II)I:0" ["spec.ArrNegSizeKt#sizeSum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0") "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I" (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I" (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0") "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSizeKt#sizeSum(II)I:0") "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I" _root_.spec.ArrNegSizeKt.lenB

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I" _root_.spec.ArrNegSizeKt.lenC

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I" _root_.spec.ArrNegSizeKt.lenI

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I" _root_.spec.ArrNegSizeKt.lenJ

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I" _root_.spec.ArrNegSizeKt.lenS

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I" _root_.spec.ArrNegSizeKt.lenZ

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I" _root_.spec.ArrNegSizeKt.minSize

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I" _root_.spec.ArrNegSizeKt.negConst

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I" _root_.spec.ArrNegSizeKt.sizeSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenB(I)I" _root_.spec.ArrNegSizeKt.lenB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenB(I)I" _root_.spec.ArrNegSizeKt.lenB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#lenB(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.lenB.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#lenB(I)I" _root_.spec.ArrNegSizeKt.lenB [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenC(I)I" _root_.spec.ArrNegSizeKt.lenC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenC(I)I" _root_.spec.ArrNegSizeKt.lenC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#lenC(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.lenC.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#lenC(I)I" _root_.spec.ArrNegSizeKt.lenC [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenI(I)I" _root_.spec.ArrNegSizeKt.lenI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenI(I)I" _root_.spec.ArrNegSizeKt.lenI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#lenI(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.lenI.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#lenI(I)I" _root_.spec.ArrNegSizeKt.lenI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenJ(I)I" _root_.spec.ArrNegSizeKt.lenJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenJ(I)I" _root_.spec.ArrNegSizeKt.lenJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#lenJ(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.lenJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#lenJ(I)I" _root_.spec.ArrNegSizeKt.lenJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenS(I)I" _root_.spec.ArrNegSizeKt.lenS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenS(I)I" _root_.spec.ArrNegSizeKt.lenS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#lenS(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.lenS.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#lenS(I)I" _root_.spec.ArrNegSizeKt.lenS [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenZ(I)I" _root_.spec.ArrNegSizeKt.lenZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#lenZ(I)I" _root_.spec.ArrNegSizeKt.lenZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#lenZ(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.lenZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#lenZ(I)I" _root_.spec.ArrNegSizeKt.lenZ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#minSize()I" _root_.spec.ArrNegSizeKt.minSize _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#minSize()I" _root_.spec.ArrNegSizeKt.minSize _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#minSize()I"
-- tv-kinds: expr.alen,expr.const,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.minSize.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#minSize()I" _root_.spec.ArrNegSizeKt.minSize [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#negConst()I" _root_.spec.ArrNegSizeKt.negConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#negConst()I" _root_.spec.ArrNegSizeKt.negConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#negConst()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.negConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#negConst()I" _root_.spec.ArrNegSizeKt.negConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#sizeSum(II)I" _root_.spec.ArrNegSizeKt.sizeSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSizeKt#sizeSum(II)I" _root_.spec.ArrNegSizeKt.sizeSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSizeKt#sizeSum(II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,expr.newarray,op.iadd,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSizeKt.sizeSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSizeKt#sizeSum(II)I" _root_.spec.ArrNegSizeKt.sizeSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
