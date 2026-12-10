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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#lenB(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#lenC(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#lenI(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#lenJ(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#lenS(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#lenZ(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#minSize()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#negConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNegSize#sizeSum(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenB(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenC(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenI(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenJ(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenS(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenZ(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#minSize()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#negConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#sizeSum(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#lenB(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#lenB(I)I:0" ["spec.ArrNegSize#lenB(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0") "spec.ArrNegSize#lenB(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#lenB(I)I") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#lenB(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#lenB(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#lenB(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#lenB(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#lenB(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0") "spec.ArrNegSize#lenB(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenB(I)I:0") "spec.ArrNegSize#lenB(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#lenB(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#lenC(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#lenC(I)I:0" ["spec.ArrNegSize#lenC(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0") "spec.ArrNegSize#lenC(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#lenC(I)I") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#lenC(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#lenC(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#lenC(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#lenC(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#lenC(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0") "spec.ArrNegSize#lenC(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenC(I)I:0") "spec.ArrNegSize#lenC(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#lenC(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#lenI(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#lenI(I)I:0" ["spec.ArrNegSize#lenI(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0") "spec.ArrNegSize#lenI(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#lenI(I)I") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#lenI(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#lenI(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#lenI(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#lenI(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#lenI(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0") "spec.ArrNegSize#lenI(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenI(I)I:0") "spec.ArrNegSize#lenI(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#lenI(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#lenJ(I)I:0" ["spec.ArrNegSize#lenJ(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0") "spec.ArrNegSize#lenJ(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0") "spec.ArrNegSize#lenJ(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenJ(I)I:0") "spec.ArrNegSize#lenJ(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#lenS(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#lenS(I)I:0" ["spec.ArrNegSize#lenS(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0") "spec.ArrNegSize#lenS(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#lenS(I)I") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#lenS(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#lenS(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#lenS(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#lenS(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#lenS(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0") "spec.ArrNegSize#lenS(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenS(I)I:0") "spec.ArrNegSize#lenS(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#lenS(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#lenZ(I)I:0" ["spec.ArrNegSize#lenZ(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0") "spec.ArrNegSize#lenZ(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I" (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0") "spec.ArrNegSize#lenZ(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#lenZ(I)I:0") "spec.ArrNegSize#lenZ(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#minSize()I"

achates_tv_active_leaf "active:spec.ArrNegSize#minSize()I:0" ["spec.ArrNegSize#minSize()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0") "spec.ArrNegSize#minSize()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#minSize()I") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#minSize()I" (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#minSize()I" (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#minSize()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#minSize()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#minSize()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0") "spec.ArrNegSize#minSize()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#minSize()I:0") "spec.ArrNegSize#minSize()I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#minSize()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_active_leaf "active:spec.ArrNegSize#multiNegBoth(II)I:0" ["spec.ArrNegSize#multiNegBoth(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0") "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I" (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I" (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0") "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegBoth(II)I:0") "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#multiNegInner(I)I:0" ["spec.ArrNegSize#multiNegInner(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0") "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I" (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I" (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0") "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegInner(I)I:0") "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_active_leaf "active:spec.ArrNegSize#multiNegOuter(I)I:0" ["spec.ArrNegSize#multiNegOuter(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0") "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I" (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I" (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0") "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#multiNegOuter(I)I:0") "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#negConst()I"

achates_tv_active_leaf "active:spec.ArrNegSize#negConst()I:0" ["spec.ArrNegSize#negConst()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0") "spec.ArrNegSize#negConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#negConst()I") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#negConst()I" (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#negConst()I" (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#negConst()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#negConst()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#negConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0") "spec.ArrNegSize#negConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#negConst()I:0") "spec.ArrNegSize#negConst()I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#negConst()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I"

achates_tv_active_leaf "active:spec.ArrNegSize#sizeSum(II)I:0" ["spec.ArrNegSize#sizeSum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0") "spec.ArrNegSize#sizeSum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I" (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I" (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0") "spec.ArrNegSize#sizeSum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNegSize#sizeSum(II)I:0") "spec.ArrNegSize#sizeSum(II)I"

achates_tv_words _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#lenB(I)I" _root_.spec.ArrNegSize.lenB

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#lenC(I)I" _root_.spec.ArrNegSize.lenC

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#lenI(I)I" _root_.spec.ArrNegSize.lenI

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I" _root_.spec.ArrNegSize.lenJ

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#lenS(I)I" _root_.spec.ArrNegSize.lenS

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I" _root_.spec.ArrNegSize.lenZ

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#minSize()I" _root_.spec.ArrNegSize.minSize

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I" _root_.spec.ArrNegSize.multiNegBoth

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I" _root_.spec.ArrNegSize.multiNegInner

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I" _root_.spec.ArrNegSize.multiNegOuter

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#negConst()I" _root_.spec.ArrNegSize.negConst

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I" _root_.spec.ArrNegSize.sizeSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenB(I)I" _root_.spec.ArrNegSize.lenB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenB(I)I" _root_.spec.ArrNegSize.lenB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#lenB(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.lenB.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#lenB(I)I" _root_.spec.ArrNegSize.lenB [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenC(I)I" _root_.spec.ArrNegSize.lenC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenC(I)I" _root_.spec.ArrNegSize.lenC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#lenC(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.lenC.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#lenC(I)I" _root_.spec.ArrNegSize.lenC [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenI(I)I" _root_.spec.ArrNegSize.lenI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenI(I)I" _root_.spec.ArrNegSize.lenI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#lenI(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.lenI.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#lenI(I)I" _root_.spec.ArrNegSize.lenI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenJ(I)I" _root_.spec.ArrNegSize.lenJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenJ(I)I" _root_.spec.ArrNegSize.lenJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#lenJ(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.lenJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#lenJ(I)I" _root_.spec.ArrNegSize.lenJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenS(I)I" _root_.spec.ArrNegSize.lenS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenS(I)I" _root_.spec.ArrNegSize.lenS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#lenS(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.lenS.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#lenS(I)I" _root_.spec.ArrNegSize.lenS [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenZ(I)I" _root_.spec.ArrNegSize.lenZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#lenZ(I)I" _root_.spec.ArrNegSize.lenZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#lenZ(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.lenZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#lenZ(I)I" _root_.spec.ArrNegSize.lenZ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#minSize()I" _root_.spec.ArrNegSize.minSize _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#minSize()I" _root_.spec.ArrNegSize.minSize _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#minSize()I"
-- tv-kinds: expr.alen,expr.const,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.minSize.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#minSize()I" _root_.spec.ArrNegSize.minSize [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegBoth(II)I" _root_.spec.ArrNegSize.multiNegBoth _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegBoth(II)I" _root_.spec.ArrNegSize.multiNegBoth _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#multiNegBoth(II)I"
-- tv-kinds: expr.alen,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.multiNegBoth.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#multiNegBoth(II)I" _root_.spec.ArrNegSize.multiNegBoth [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegInner(I)I" _root_.spec.ArrNegSize.multiNegInner _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegInner(I)I" _root_.spec.ArrNegSize.multiNegInner _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#multiNegInner(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.multiNegInner.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#multiNegInner(I)I" _root_.spec.ArrNegSize.multiNegInner [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegOuter(I)I" _root_.spec.ArrNegSize.multiNegOuter _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#multiNegOuter(I)I" _root_.spec.ArrNegSize.multiNegOuter _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#multiNegOuter(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.multiNegOuter.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#multiNegOuter(I)I" _root_.spec.ArrNegSize.multiNegOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#negConst()I" _root_.spec.ArrNegSize.negConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#negConst()I" _root_.spec.ArrNegSize.negConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#negConst()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.negConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#negConst()I" _root_.spec.ArrNegSize.negConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#sizeSum(II)I" _root_.spec.ArrNegSize.sizeSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNegSize#sizeSum(II)I" _root_.spec.ArrNegSize.sizeSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNegSize#sizeSum(II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,expr.newarray,op.iadd,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNegSize.sizeSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNegSize#sizeSum(II)I" _root_.spec.ArrNegSize.sizeSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
