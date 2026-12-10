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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0" ["tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0") "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0") "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z:0") "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0" ["tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0") "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0") "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#exclusive(ZZ)Z:0") "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_active_leaf "active:tricky.ShortCircuitMixedKt#ladder(I)I:0" ["tricky.ShortCircuitMixedKt#ladder(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0") "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0") "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#ladder(I)I:0") "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0" ["tricky.ShortCircuitMixedKt#longMix(JJI)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0") "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0") "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#longMix(JJI)Z:0") "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0" ["tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0") "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0") "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z:0") "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_active_leaf "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0" ["tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0") "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0") "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#mixedCondition(IIII)I:0") "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_active_leaf "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0" ["tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0") "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I" (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0") "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I:0") "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z" _root_.tricky.ShortCircuitMixedKt.deMorgan

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z" _root_.tricky.ShortCircuitMixedKt.exclusive

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I" _root_.tricky.ShortCircuitMixedKt.ladder

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z" _root_.tricky.ShortCircuitMixedKt.longMix

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z" _root_.tricky.ShortCircuitMixedKt.mixed

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I" _root_.tricky.ShortCircuitMixedKt.mixedCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I" _root_.tricky.ShortCircuitMixedKt.parenthesised

-- tv-method: "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitMixedKt.deMorgan.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z" _root_.tricky.ShortCircuitMixedKt.deMorgan [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitMixedKt.exclusive.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z" _root_.tricky.ShortCircuitMixedKt.exclusive [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitMixedKt#ladder(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.icmplt,op.icmpne,place.local,stmt.block,stmt.break,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitMixedKt.ladder.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitMixedKt#ladder(I)I" _root_.tricky.ShortCircuitMixedKt.ladder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitMixedKt#longMix(JJI)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.icmplt,op.lcmp,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitMixedKt.longMix.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitMixedKt#longMix(JJI)Z" _root_.tricky.ShortCircuitMixedKt.longMix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitMixedKt.mixed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z" _root_.tricky.ShortCircuitMixedKt.mixed [] [(.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,op.icmple,place.local,stmt.block,stmt.break,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitMixedKt.mixedCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I" _root_.tricky.ShortCircuitMixedKt.mixedCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitMixedKt.parenthesised.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I" _root_.tricky.ShortCircuitMixedKt.parenthesised [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
