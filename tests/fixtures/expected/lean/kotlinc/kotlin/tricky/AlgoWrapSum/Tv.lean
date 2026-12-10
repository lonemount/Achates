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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#powInt(II)I:0" ["tricky.AlgoWrapSumKt#powInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0") "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0") "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powInt(II)I:0") "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#powLong(JI)J:0" ["tricky.AlgoWrapSumKt#powLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0") "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0") "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#powLong(JI)J:0") "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#product([I)I:0" ["tricky.AlgoWrapSumKt#product([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0") "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0") "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#product([I)I:0") "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#productLong([J)J:0" ["tricky.AlgoWrapSumKt#productLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0") "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0") "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#productLong([J)J:0") "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#sum([I)I:0" ["tricky.AlgoWrapSumKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0") "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0") "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sum([I)I:0") "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#sumLong([J)J:0" ["tricky.AlgoWrapSumKt#sumLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0") "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0") "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumLong([J)J:0") "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0" ["tricky.AlgoWrapSumKt#sumSquares(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0") "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0") "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumSquares(I)I:0") "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_active_leaf "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0" ["tricky.AlgoWrapSumKt#sumWiden([I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0") "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J" (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0") "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoWrapSumKt#sumWiden([I)J:0") "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.powInt.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.powInt.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.powInt.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.powLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.powLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.powLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.product.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.product.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.product.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.productLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.productLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.productLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.sumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sumLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sumSquares.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.sumSquares.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sumSquares.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sumWiden.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoWrapSumKt.sumWiden.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoWrapSumKt.sumWiden.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I" _root_.tricky.AlgoWrapSumKt.powInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J" _root_.tricky.AlgoWrapSumKt.powLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I" _root_.tricky.AlgoWrapSumKt.product

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J" _root_.tricky.AlgoWrapSumKt.productLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I" _root_.tricky.AlgoWrapSumKt.sum

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J" _root_.tricky.AlgoWrapSumKt.sumLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I" _root_.tricky.AlgoWrapSumKt.sumSquares

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J" _root_.tricky.AlgoWrapSumKt.sumWiden

-- tv-method: "tricky.AlgoWrapSumKt#powInt(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.powInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#powInt(II)I" _root_.tricky.AlgoWrapSumKt.powInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoWrapSumKt#powLong(JI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.lmul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.powLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#powLong(JI)J" _root_.tricky.AlgoWrapSumKt.powLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#product([I)I" _root_.tricky.AlgoWrapSumKt.product _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#product([I)I" _root_.tricky.AlgoWrapSumKt.product _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoWrapSumKt#product([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.product.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#product([I)I" _root_.tricky.AlgoWrapSumKt.product [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#productLong([J)J" _root_.tricky.AlgoWrapSumKt.productLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#productLong([J)J" _root_.tricky.AlgoWrapSumKt.productLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoWrapSumKt#productLong([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.lmul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.productLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#productLong([J)J" _root_.tricky.AlgoWrapSumKt.productLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sum([I)I" _root_.tricky.AlgoWrapSumKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sum([I)I" _root_.tricky.AlgoWrapSumKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoWrapSumKt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#sum([I)I" _root_.tricky.AlgoWrapSumKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sumLong([J)J" _root_.tricky.AlgoWrapSumKt.sumLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sumLong([J)J" _root_.tricky.AlgoWrapSumKt.sumLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoWrapSumKt#sumLong([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.sumLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#sumLong([J)J" _root_.tricky.AlgoWrapSumKt.sumLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoWrapSumKt#sumSquares(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.sumSquares.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#sumSquares(I)I" _root_.tricky.AlgoWrapSumKt.sumSquares [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sumWiden([I)J" _root_.tricky.AlgoWrapSumKt.sumWiden _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoWrapSumKt#sumWiden([I)J" _root_.tricky.AlgoWrapSumKt.sumWiden _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoWrapSumKt#sumWiden([I)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoWrapSumKt.sumWiden.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoWrapSumKt#sumWiden([I)J" _root_.tricky.AlgoWrapSumKt.sumWiden [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
