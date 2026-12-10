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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#three()[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#three()[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0" ["tricky.KtIntArrayOfKt#boolLitCount(Z)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0") "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0") "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#boolLitCount(Z)I:0") "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0" ["tricky.KtIntArrayOfKt#byteLit(I)[B"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0") "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B" (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B" (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0") "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLit(I)[B:0") "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0" ["tricky.KtIntArrayOfKt#byteLitSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0") "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0") "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#byteLitSum(I)I:0") "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0" ["tricky.KtIntArrayOfKt#charLitSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0") "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0") "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#charLitSum(I)I:0") "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#emptyLen()I:0" ["tricky.KtIntArrayOfKt#emptyLen()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0") "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0") "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLen()I:0") "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#emptyLit()[I:0" ["tricky.KtIntArrayOfKt#emptyLit()[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0") "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0") "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#emptyLit()[I:0") "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0" ["tricky.KtIntArrayOfKt#fromParams(II)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0") "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0") "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParams(II)[I:0") "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0" ["tricky.KtIntArrayOfKt#fromParamsSum(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0") "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0") "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#fromParamsSum(II)I:0") "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#litBig(I)I:0" ["tricky.KtIntArrayOfKt#litBig(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0") "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0") "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litBig(I)I:0") "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0" ["tricky.KtIntArrayOfKt#litIndexed(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0") "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0") "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexed(I)I:0") "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0" ["tricky.KtIntArrayOfKt#litIndexedLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0") "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0") "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litIndexedLong(I)J:0") "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#litLength(I)I:0" ["tricky.KtIntArrayOfKt#litLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0") "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0") "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litLength(I)I:0") "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0" ["tricky.KtIntArrayOfKt#litOrder(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0") "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0") "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litOrder(I)[I:0") "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0" ["tricky.KtIntArrayOfKt#litThenWrite(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0") "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0") "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#litThenWrite(I)I:0") "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#longLit(J)[J:0" ["tricky.KtIntArrayOfKt#longLit(J)[J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0") "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J" (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J" (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0") "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLit(J)[J:0") "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0" ["tricky.KtIntArrayOfKt#longLitSum(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0") "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J" (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J" (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0") "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#longLitSum(J)J:0") "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0" ["tricky.KtIntArrayOfKt#oneElement(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0") "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0") "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#oneElement(I)[I:0") "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0" ["tricky.KtIntArrayOfKt#shortLitSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0") "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0") "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#shortLitSum(I)I:0") "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#three()[I:0" ["tricky.KtIntArrayOfKt#three()[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0") "tricky.KtIntArrayOfKt#three()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0") "tricky.KtIntArrayOfKt#three()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#three()[I:0") "tricky.KtIntArrayOfKt#three()[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_active_leaf "active:tricky.KtIntArrayOfKt#threeSum()I:0" ["tricky.KtIntArrayOfKt#threeSum()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0") "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I" (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0") "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayOfKt#threeSum()I:0") "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayOfKt.boolLitCount.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I" _root_.tricky.KtIntArrayOfKt.boolLitCount

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B" _root_.tricky.KtIntArrayOfKt.byteLit

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I" _root_.tricky.KtIntArrayOfKt.byteLitSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I" _root_.tricky.KtIntArrayOfKt.charLitSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I" _root_.tricky.KtIntArrayOfKt.emptyLen

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I" _root_.tricky.KtIntArrayOfKt.emptyLit

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I" _root_.tricky.KtIntArrayOfKt.fromParams

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I" _root_.tricky.KtIntArrayOfKt.fromParamsSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I" _root_.tricky.KtIntArrayOfKt.litBig

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I" _root_.tricky.KtIntArrayOfKt.litIndexed

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J" _root_.tricky.KtIntArrayOfKt.litIndexedLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I" _root_.tricky.KtIntArrayOfKt.litLength

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I" _root_.tricky.KtIntArrayOfKt.litOrder

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I" _root_.tricky.KtIntArrayOfKt.litThenWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J" _root_.tricky.KtIntArrayOfKt.longLit

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J" _root_.tricky.KtIntArrayOfKt.longLitSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I" _root_.tricky.KtIntArrayOfKt.oneElement

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I" _root_.tricky.KtIntArrayOfKt.shortLitSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I" _root_.tricky.KtIntArrayOfKt.three

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I" _root_.tricky.KtIntArrayOfKt.threeSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#boolLitCount(Z)I" _root_.tricky.KtIntArrayOfKt.boolLitCount _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#boolLitCount(Z)I" _root_.tricky.KtIntArrayOfKt.boolLitCount _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#boolLitCount(Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmpne,op.ofBool,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.boolLitCount.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#boolLitCount(Z)I" _root_.tricky.KtIntArrayOfKt.boolLitCount [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#byteLit(I)[B" _root_.tricky.KtIntArrayOfKt.byteLit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#byteLit(I)[B" _root_.tricky.KtIntArrayOfKt.byteLit _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#byteLit(I)[B"
-- tv-kinds: expr.const,expr.conv,expr.load,expr.newarray,op.i2b,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.byteLit.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLit(I)[B" _root_.tricky.KtIntArrayOfKt.byteLit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#byteLitSum(I)I" _root_.tricky.KtIntArrayOfKt.byteLitSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#byteLitSum(I)I" _root_.tricky.KtIntArrayOfKt.byteLitSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#byteLitSum(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.byteLitSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#byteLitSum(I)I" _root_.tricky.KtIntArrayOfKt.byteLitSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#charLitSum(I)I" _root_.tricky.KtIntArrayOfKt.charLitSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#charLitSum(I)I" _root_.tricky.KtIntArrayOfKt.charLitSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#charLitSum(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2c,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.charLitSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#charLitSum(I)I" _root_.tricky.KtIntArrayOfKt.charLitSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#emptyLen()I" _root_.tricky.KtIntArrayOfKt.emptyLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#emptyLen()I" _root_.tricky.KtIntArrayOfKt.emptyLen _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#emptyLen()I"
-- tv-kinds: expr.alen,expr.const,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.emptyLen.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLen()I" _root_.tricky.KtIntArrayOfKt.emptyLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#emptyLit()[I" _root_.tricky.KtIntArrayOfKt.emptyLit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#emptyLit()[I" _root_.tricky.KtIntArrayOfKt.emptyLit _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#emptyLit()[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.emptyLit.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#emptyLit()[I" _root_.tricky.KtIntArrayOfKt.emptyLit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#fromParams(II)[I" _root_.tricky.KtIntArrayOfKt.fromParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#fromParams(II)[I" _root_.tricky.KtIntArrayOfKt.fromParams _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#fromParams(II)[I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.fromParams.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParams(II)[I" _root_.tricky.KtIntArrayOfKt.fromParams [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#fromParamsSum(II)I" _root_.tricky.KtIntArrayOfKt.fromParamsSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#fromParamsSum(II)I" _root_.tricky.KtIntArrayOfKt.fromParamsSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#fromParamsSum(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.fromParamsSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#fromParamsSum(II)I" _root_.tricky.KtIntArrayOfKt.fromParamsSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litBig(I)I" _root_.tricky.KtIntArrayOfKt.litBig _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litBig(I)I" _root_.tricky.KtIntArrayOfKt.litBig _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#litBig(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.litBig.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#litBig(I)I" _root_.tricky.KtIntArrayOfKt.litBig [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litIndexed(I)I" _root_.tricky.KtIntArrayOfKt.litIndexed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litIndexed(I)I" _root_.tricky.KtIntArrayOfKt.litIndexed _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#litIndexed(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.litIndexed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexed(I)I" _root_.tricky.KtIntArrayOfKt.litIndexed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litIndexedLong(I)J" _root_.tricky.KtIntArrayOfKt.litIndexedLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litIndexedLong(I)J" _root_.tricky.KtIntArrayOfKt.litIndexedLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#litIndexedLong(I)J"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.litIndexedLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#litIndexedLong(I)J" _root_.tricky.KtIntArrayOfKt.litIndexedLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litLength(I)I" _root_.tricky.KtIntArrayOfKt.litLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litLength(I)I" _root_.tricky.KtIntArrayOfKt.litLength _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#litLength(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.litLength.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#litLength(I)I" _root_.tricky.KtIntArrayOfKt.litLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litOrder(I)[I" _root_.tricky.KtIntArrayOfKt.litOrder _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litOrder(I)[I" _root_.tricky.KtIntArrayOfKt.litOrder _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#litOrder(I)[I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.litOrder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#litOrder(I)[I" _root_.tricky.KtIntArrayOfKt.litOrder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litThenWrite(I)I" _root_.tricky.KtIntArrayOfKt.litThenWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#litThenWrite(I)I" _root_.tricky.KtIntArrayOfKt.litThenWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#litThenWrite(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.litThenWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#litThenWrite(I)I" _root_.tricky.KtIntArrayOfKt.litThenWrite [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#longLit(J)[J" _root_.tricky.KtIntArrayOfKt.longLit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#longLit(J)[J" _root_.tricky.KtIntArrayOfKt.longLit _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#longLit(J)[J"
-- tv-kinds: expr.const,expr.load,expr.newarray,expr.unop,op.lneg,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.longLit.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#longLit(J)[J" _root_.tricky.KtIntArrayOfKt.longLit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#longLitSum(J)J" _root_.tricky.KtIntArrayOfKt.longLitSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#longLitSum(J)J" _root_.tricky.KtIntArrayOfKt.longLitSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#longLitSum(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.ladd,op.lmul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.longLitSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#longLitSum(J)J" _root_.tricky.KtIntArrayOfKt.longLitSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#oneElement(I)[I" _root_.tricky.KtIntArrayOfKt.oneElement _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#oneElement(I)[I" _root_.tricky.KtIntArrayOfKt.oneElement _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#oneElement(I)[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.oneElement.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#oneElement(I)[I" _root_.tricky.KtIntArrayOfKt.oneElement [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#shortLitSum(I)I" _root_.tricky.KtIntArrayOfKt.shortLitSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#shortLitSum(I)I" _root_.tricky.KtIntArrayOfKt.shortLitSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#shortLitSum(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2s,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.shortLitSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#shortLitSum(I)I" _root_.tricky.KtIntArrayOfKt.shortLitSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#three()[I" _root_.tricky.KtIntArrayOfKt.three _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#three()[I" _root_.tricky.KtIntArrayOfKt.three _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#three()[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.three.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#three()[I" _root_.tricky.KtIntArrayOfKt.three [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#threeSum()I" _root_.tricky.KtIntArrayOfKt.threeSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayOfKt#threeSum()I" _root_.tricky.KtIntArrayOfKt.threeSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayOfKt#threeSum()I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayOfKt.threeSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayOfKt#threeSum()I" _root_.tricky.KtIntArrayOfKt.threeSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
