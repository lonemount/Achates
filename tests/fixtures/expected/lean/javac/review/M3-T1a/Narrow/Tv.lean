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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#boolArr([ZIZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#boolArrInt([ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#byteArr([BII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#chained(I)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#charArr([CII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#charLoop(CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#cmp(SS)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#fromArr([II)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#inc(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#longOf(B)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#mixed(BCSZ)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#noCast(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#plus(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#retLong(J)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#shortArr([SII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#upper(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#widenAll(BSC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#zRet(I)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolArr([ZIZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolArrInt([ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteArr([BII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#chained(I)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charArr([CII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charLoop(CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#cmp(SS)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#fromArr([II)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#inc(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#longOf(B)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#mixed(BCSZ)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#noCast(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#plus(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#retLong(J)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortArr([SII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#upper(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#widenAll(BSC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#zRet(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z"

achates_tv_active_leaf "active:review.Narrow#boolArr([ZIZ)Z:0" ["review.Narrow#boolArr([ZIZ)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0") "review.Narrow#boolArr([ZIZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z" (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z" (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z"

achates_tv_route_record _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0") "review.Narrow#boolArr([ZIZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArr([ZIZ)Z:0") "review.Narrow#boolArr([ZIZ)Z"

achates_tv_words _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I"

achates_tv_active_leaf "active:review.Narrow#boolArrInt([ZI)I:0" ["review.Narrow#boolArrInt([ZI)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0") "review.Narrow#boolArrInt([ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I" (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I" (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0") "review.Narrow#boolArrInt([ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolArrInt([ZI)I:0") "review.Narrow#boolArrInt([ZI)I"

achates_tv_words _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#byteArr([BII)I"

achates_tv_active_leaf "active:review.Narrow#byteArr([BII)I:0" ["review.Narrow#byteArr([BII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0") "review.Narrow#byteArr([BII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#byteArr([BII)I") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#byteArr([BII)I" (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#byteArr([BII)I" (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#byteArr([BII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#byteArr([BII)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#byteArr([BII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0") "review.Narrow#byteArr([BII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteArr([BII)I:0") "review.Narrow#byteArr([BII)I"

achates_tv_words _root_.Ir.doc "review.Narrow#byteArr([BII)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#chained(I)C"

achates_tv_active_leaf "active:review.Narrow#chained(I)C:0" ["review.Narrow#chained(I)C"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#chained(I)C:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#chained(I)C:0") "review.Narrow#chained(I)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#chained(I)C") (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#chained(I)C:0") (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#chained(I)C" (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#chained(I)C" (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#chained(I)C"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#chained(I)C"

achates_tv_route_record _root_.Ir.doc "review.Narrow#chained(I)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#chained(I)C:0") "review.Narrow#chained(I)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#chained(I)C:0") (achates_tv_active% "active:review.Narrow#chained(I)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#chained(I)C:0") "review.Narrow#chained(I)C"

achates_tv_words _root_.Ir.doc "review.Narrow#chained(I)C"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#charArr([CII)I"

achates_tv_active_leaf "active:review.Narrow#charArr([CII)I:0" ["review.Narrow#charArr([CII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#charArr([CII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#charArr([CII)I:0") "review.Narrow#charArr([CII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#charArr([CII)I") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#charArr([CII)I" (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#charArr([CII)I" (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#charArr([CII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#charArr([CII)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#charArr([CII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0") "review.Narrow#charArr([CII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charArr([CII)I:0") "review.Narrow#charArr([CII)I"

achates_tv_words _root_.Ir.doc "review.Narrow#charArr([CII)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#charLoop(CI)I"

achates_tv_active_leaf "active:review.Narrow#charLoop(CI)I:0" ["review.Narrow#charLoop(CI)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0") "review.Narrow#charLoop(CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#charLoop(CI)I") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#charLoop(CI)I" (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#charLoop(CI)I" (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#charLoop(CI)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#charLoop(CI)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#charLoop(CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0") "review.Narrow#charLoop(CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charLoop(CI)I:0") "review.Narrow#charLoop(CI)I"

achates_tv_words _root_.Ir.doc "review.Narrow#charLoop(CI)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#cmp(SS)S"

achates_tv_active_leaf "active:review.Narrow#cmp(SS)S:0" ["review.Narrow#cmp(SS)S"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#cmp(SS)S:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#cmp(SS)S:0") "review.Narrow#cmp(SS)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#cmp(SS)S") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#cmp(SS)S" (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#cmp(SS)S" (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#cmp(SS)S"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#cmp(SS)S"

achates_tv_route_record _root_.Ir.doc "review.Narrow#cmp(SS)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0") "review.Narrow#cmp(SS)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cmp(SS)S:0") "review.Narrow#cmp(SS)S"

achates_tv_words _root_.Ir.doc "review.Narrow#cmp(SS)S"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#fromArr([II)B"

achates_tv_active_leaf "active:review.Narrow#fromArr([II)B:0" ["review.Narrow#fromArr([II)B"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#fromArr([II)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#fromArr([II)B:0") "review.Narrow#fromArr([II)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#fromArr([II)B") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#fromArr([II)B" (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#fromArr([II)B" (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#fromArr([II)B"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#fromArr([II)B"

achates_tv_route_record _root_.Ir.doc "review.Narrow#fromArr([II)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0") "review.Narrow#fromArr([II)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#fromArr([II)B:0") "review.Narrow#fromArr([II)B"

achates_tv_words _root_.Ir.doc "review.Narrow#fromArr([II)B"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#inc(B)B"

achates_tv_active_leaf "active:review.Narrow#inc(B)B:0" ["review.Narrow#inc(B)B"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#inc(B)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#inc(B)B:0") "review.Narrow#inc(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#inc(B)B") (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#inc(B)B:0") (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#inc(B)B" (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#inc(B)B" (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#inc(B)B"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#inc(B)B"

achates_tv_route_record _root_.Ir.doc "review.Narrow#inc(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#inc(B)B:0") "review.Narrow#inc(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#inc(B)B:0") (achates_tv_active% "active:review.Narrow#inc(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#inc(B)B:0") "review.Narrow#inc(B)B"

achates_tv_words _root_.Ir.doc "review.Narrow#inc(B)B"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#longOf(B)J"

achates_tv_active_leaf "active:review.Narrow#longOf(B)J:0" ["review.Narrow#longOf(B)J"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#longOf(B)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#longOf(B)J:0") "review.Narrow#longOf(B)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#longOf(B)J") (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longOf(B)J:0") (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#longOf(B)J" (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#longOf(B)J" (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#longOf(B)J"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#longOf(B)J"

achates_tv_route_record _root_.Ir.doc "review.Narrow#longOf(B)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longOf(B)J:0") "review.Narrow#longOf(B)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longOf(B)J:0") (achates_tv_active% "active:review.Narrow#longOf(B)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longOf(B)J:0") "review.Narrow#longOf(B)J"

achates_tv_words _root_.Ir.doc "review.Narrow#longOf(B)J"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#mixed(BCSZ)S"

achates_tv_active_leaf "active:review.Narrow#mixed(BCSZ)S:0" ["review.Narrow#mixed(BCSZ)S"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0") "review.Narrow#mixed(BCSZ)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#mixed(BCSZ)S") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#mixed(BCSZ)S" (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#mixed(BCSZ)S" (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#mixed(BCSZ)S"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#mixed(BCSZ)S"

achates_tv_route_record _root_.Ir.doc "review.Narrow#mixed(BCSZ)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0") "review.Narrow#mixed(BCSZ)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(BCSZ)S:0") "review.Narrow#mixed(BCSZ)S"

achates_tv_words _root_.Ir.doc "review.Narrow#mixed(BCSZ)S"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#noCast(B)B"

achates_tv_active_leaf "active:review.Narrow#noCast(B)B:0" ["review.Narrow#noCast(B)B"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#noCast(B)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#noCast(B)B:0") "review.Narrow#noCast(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#noCast(B)B") (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#noCast(B)B:0") (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#noCast(B)B" (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#noCast(B)B" (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#noCast(B)B"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#noCast(B)B"

achates_tv_route_record _root_.Ir.doc "review.Narrow#noCast(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#noCast(B)B:0") "review.Narrow#noCast(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#noCast(B)B:0") (achates_tv_active% "active:review.Narrow#noCast(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#noCast(B)B:0") "review.Narrow#noCast(B)B"

achates_tv_words _root_.Ir.doc "review.Narrow#noCast(B)B"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#plus(B)B"

achates_tv_active_leaf "active:review.Narrow#plus(B)B:0" ["review.Narrow#plus(B)B"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#plus(B)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#plus(B)B:0") "review.Narrow#plus(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#plus(B)B") (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#plus(B)B:0") (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#plus(B)B" (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#plus(B)B" (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#plus(B)B"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#plus(B)B"

achates_tv_route_record _root_.Ir.doc "review.Narrow#plus(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#plus(B)B:0") "review.Narrow#plus(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#plus(B)B:0") (achates_tv_active% "active:review.Narrow#plus(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#plus(B)B:0") "review.Narrow#plus(B)B"

achates_tv_words _root_.Ir.doc "review.Narrow#plus(B)B"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#retLong(J)B"

achates_tv_active_leaf "active:review.Narrow#retLong(J)B:0" ["review.Narrow#retLong(J)B"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#retLong(J)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#retLong(J)B:0") "review.Narrow#retLong(J)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#retLong(J)B") (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#retLong(J)B:0") (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#retLong(J)B" (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#retLong(J)B" (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#retLong(J)B"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#retLong(J)B"

achates_tv_route_record _root_.Ir.doc "review.Narrow#retLong(J)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#retLong(J)B:0") "review.Narrow#retLong(J)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#retLong(J)B:0") (achates_tv_active% "active:review.Narrow#retLong(J)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#retLong(J)B:0") "review.Narrow#retLong(J)B"

achates_tv_words _root_.Ir.doc "review.Narrow#retLong(J)B"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#shortArr([SII)I"

achates_tv_active_leaf "active:review.Narrow#shortArr([SII)I:0" ["review.Narrow#shortArr([SII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0") "review.Narrow#shortArr([SII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#shortArr([SII)I") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#shortArr([SII)I" (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#shortArr([SII)I" (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#shortArr([SII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#shortArr([SII)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#shortArr([SII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0") "review.Narrow#shortArr([SII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortArr([SII)I:0") "review.Narrow#shortArr([SII)I"

achates_tv_words _root_.Ir.doc "review.Narrow#shortArr([SII)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#upper(C)C"

achates_tv_active_leaf "active:review.Narrow#upper(C)C:0" ["review.Narrow#upper(C)C"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#upper(C)C:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#upper(C)C:0") "review.Narrow#upper(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#upper(C)C") (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#upper(C)C:0") (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#upper(C)C" (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#upper(C)C" (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#upper(C)C"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#upper(C)C"

achates_tv_route_record _root_.Ir.doc "review.Narrow#upper(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#upper(C)C:0") "review.Narrow#upper(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#upper(C)C:0") (achates_tv_active% "active:review.Narrow#upper(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#upper(C)C:0") "review.Narrow#upper(C)C"

achates_tv_words _root_.Ir.doc "review.Narrow#upper(C)C"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#widenAll(BSC)I"

achates_tv_active_leaf "active:review.Narrow#widenAll(BSC)I:0" ["review.Narrow#widenAll(BSC)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0") "review.Narrow#widenAll(BSC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#widenAll(BSC)I") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#widenAll(BSC)I" (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#widenAll(BSC)I" (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#widenAll(BSC)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#widenAll(BSC)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#widenAll(BSC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0") "review.Narrow#widenAll(BSC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#widenAll(BSC)I:0") "review.Narrow#widenAll(BSC)I"

achates_tv_words _root_.Ir.doc "review.Narrow#widenAll(BSC)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#zRet(I)Z"

achates_tv_active_leaf "active:review.Narrow#zRet(I)Z:0" ["review.Narrow#zRet(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#zRet(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#zRet(I)Z:0") "review.Narrow#zRet(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#zRet(I)Z") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#zRet(I)Z" (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#zRet(I)Z" (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#zRet(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#zRet(I)Z"

achates_tv_route_record _root_.Ir.doc "review.Narrow#zRet(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0") "review.Narrow#zRet(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#zRet(I)Z:0") "review.Narrow#zRet(I)Z"

achates_tv_words _root_.Ir.doc "review.Narrow#zRet(I)Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.charLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Narrow.charLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.charLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z" _root_.review.Narrow.boolArr

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I" _root_.review.Narrow.boolArrInt

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#byteArr([BII)I" _root_.review.Narrow.byteArr

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#chained(I)C" _root_.review.Narrow.chained

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#charArr([CII)I" _root_.review.Narrow.charArr

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#charLoop(CI)I" _root_.review.Narrow.charLoop

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#cmp(SS)S" _root_.review.Narrow.cmp

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#fromArr([II)B" _root_.review.Narrow.fromArr

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#inc(B)B" _root_.review.Narrow.inc

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#longOf(B)J" _root_.review.Narrow.longOf

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#mixed(BCSZ)S" _root_.review.Narrow.mixed

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#noCast(B)B" _root_.review.Narrow.noCast

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#plus(B)B" _root_.review.Narrow.plus

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#retLong(J)B" _root_.review.Narrow.retLong

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#shortArr([SII)I" _root_.review.Narrow.shortArr

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#upper(C)C" _root_.review.Narrow.upper

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#widenAll(BSC)I" _root_.review.Narrow.widenAll

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#zRet(I)Z" _root_.review.Narrow.zRet

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolArr([ZIZ)Z" _root_.review.Narrow.boolArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolArr([ZIZ)Z" _root_.review.Narrow.boolArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#boolArr([ZIZ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpne,op.ofBool,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.boolArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#boolArr([ZIZ)Z" _root_.review.Narrow.boolArr [0] [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolArrInt([ZI)I" _root_.review.Narrow.boolArrInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolArrInt([ZI)I" _root_.review.Narrow.boolArrInt _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#boolArrInt([ZI)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Narrow.boolArrInt.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#boolArrInt([ZI)I" _root_.review.Narrow.boolArrInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteArr([BII)I" _root_.review.Narrow.byteArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteArr([BII)I" _root_.review.Narrow.byteArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#byteArr([BII)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.byteArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#byteArr([BII)I" _root_.review.Narrow.byteArr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#chained(I)C"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,op.toChar,place.local,stmt.return,type.C,type.I
-- tv-covered: yes
theorem review.Narrow.chained.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#chained(I)C" _root_.review.Narrow.chained [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charArr([CII)I" _root_.review.Narrow.charArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charArr([CII)I" _root_.review.Narrow.charArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#charArr([CII)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.charArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#charArr([CII)I" _root_.review.Narrow.charArr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#charLoop(CI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.ofChar,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.C,type.I
-- tv-covered: yes
theorem review.Narrow.charLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#charLoop(CI)I" _root_.review.Narrow.charLoop [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#cmp(SS)S"
-- tv-kinds: cond.cmp,expr.conv,expr.load,op.icmpge,op.ofShort,op.toShort,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.S
-- tv-covered: yes
theorem review.Narrow.cmp.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#cmp(SS)S" _root_.review.Narrow.cmp [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#fromArr([II)B" _root_.review.Narrow.fromArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#fromArr([II)B" _root_.review.Narrow.fromArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#fromArr([II)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.toByte,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem review.Narrow.fromArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#fromArr([II)B" _root_.review.Narrow.fromArr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#inc(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Narrow.inc.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#inc(B)B" _root_.review.Narrow.inc [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#longOf(B)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I,type.J
-- tv-covered: yes
theorem review.Narrow.longOf.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#longOf(B)J" _root_.review.Narrow.longOf [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#mixed(BCSZ)S"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpeq,op.isub,op.ofBool,op.ofByte,op.ofChar,op.ofShort,op.toShort,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.C,type.I,type.S,type.Z
-- tv-covered: yes
theorem review.Narrow.mixed.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#mixed(BCSZ)S" _root_.review.Narrow.mixed [] [(.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#noCast(B)B"
-- tv-kinds: expr.conv,expr.load,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Narrow.noCast.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#noCast(B)B" _root_.review.Narrow.noCast [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#plus(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Narrow.plus.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#plus(B)B" _root_.review.Narrow.plus [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#retLong(J)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,op.toByte,place.local,stmt.return,type.B,type.J
-- tv-covered: yes
theorem review.Narrow.retLong.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#retLong(J)B" _root_.review.Narrow.retLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortArr([SII)I" _root_.review.Narrow.shortArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortArr([SII)I" _root_.review.Narrow.shortArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#shortArr([SII)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.shortArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#shortArr([SII)I" _root_.review.Narrow.shortArr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#upper(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iand,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem review.Narrow.upper.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#upper(C)C" _root_.review.Narrow.upper [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#widenAll(BSC)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.imul,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem review.Narrow.widenAll.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#widenAll(BSC)I" _root_.review.Narrow.widenAll [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#zRet(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Narrow.zRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#zRet(I)Z" _root_.review.Narrow.zRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
