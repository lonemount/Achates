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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 21

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 22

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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 22 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#argOrder(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#argStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#asSelector(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#boolCallee(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#coparity(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#cyc1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#cyc2(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#dropLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#g(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#h(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#inCondition(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#isPos(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#lg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#parity(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#rec(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#two(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#useZ(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#viaJdk(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#viaVia(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls2#zp(Z)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#argOrder(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#argStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#asSelector(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#boolCallee(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#coparity(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#cyc1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#cyc2(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#dropLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#g(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#h(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#inCondition(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#isPos(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#lg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#parity(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#rec(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#two(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#useZ(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#viaJdk(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#viaVia(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#zp(Z)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#argOrder(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#argOrder(II)I" "review.Calls2#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#argOrder(II)I" "review.Calls2#argOrder(II)I" "review.Calls2#g(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#argOrder(II)I" "review.Calls2#h(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#argOrder(II)I" "review.Calls2#argOrder(II)I" "review.Calls2#h(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#argOrder(II)I" "review.Calls2#two(II)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#argOrder(II)I" "review.Calls2#argOrder(II)I" "review.Calls2#two(II)I"

achates_tv_active_leaf "active:review.Calls2#argOrder(II)I:0" ["review.Calls2#argOrder(II)I", "review.Calls2#g(I)I", "review.Calls2#h(I)I", "review.Calls2#two(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") 2

achates_tv_order_key (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#argOrder(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#h(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#two(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#argOrder(II)I") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#g(I)I") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#h(I)I") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#two(II)I") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#argOrder(II)I" (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#argOrder(II)I" (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#argOrder(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#argOrder(II)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#argOrder(II)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#g(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#h(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#two(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#argOrder(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#h(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#two(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argOrder(II)I:0") "review.Calls2#argOrder(II)I"

achates_tv_words _root_.Ir.doc "review.Calls2#argOrder(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#argStore(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#argStore(I)I" "review.Calls2#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#argStore(I)I" "review.Calls2#argStore(I)I" "review.Calls2#g(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#argStore(I)I" "review.Calls2#two(II)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#argStore(I)I" "review.Calls2#argStore(I)I" "review.Calls2#two(II)I"

achates_tv_active_leaf "active:review.Calls2#argStore(I)I:0" ["review.Calls2#argStore(I)I", "review.Calls2#g(I)I", "review.Calls2#two(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#argStore(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#argStore(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Calls2#argStore(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#argStore(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#argStore(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#argStore(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#argStore(I)I:0") "review.Calls2#argStore(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#argStore(I)I:0") "review.Calls2#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#argStore(I)I:0") "review.Calls2#two(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#argStore(I)I") (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#g(I)I") (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#two(II)I") (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0") (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#argStore(I)I" (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#argStore(I)I" (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#argStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#argStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#argStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0") "review.Calls2#argStore(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0") "review.Calls2#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0") "review.Calls2#two(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0") (achates_tv_active% "active:review.Calls2#argStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#argStore(I)I:0") "review.Calls2#argStore(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#argStore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#asSelector(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#asSelector(I)I" "review.Calls2#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#asSelector(I)I" "review.Calls2#asSelector(I)I" "review.Calls2#g(I)I"

achates_tv_active_leaf "active:review.Calls2#asSelector(I)I:0" ["review.Calls2#asSelector(I)I", "review.Calls2#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") "review.Calls2#asSelector(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") "review.Calls2#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#asSelector(I)I") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#g(I)I") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#asSelector(I)I" (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#asSelector(I)I" (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#asSelector(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#asSelector(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#asSelector(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") "review.Calls2#asSelector(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") "review.Calls2#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#asSelector(I)I:0") "review.Calls2#asSelector(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#asSelector(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#boolCallee(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#boolCallee(I)I" "review.Calls2#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#boolCallee(I)I" "review.Calls2#boolCallee(I)I" "review.Calls2#isPos(I)Z"

achates_tv_active_leaf "active:review.Calls2#boolCallee(I)I:0" ["review.Calls2#boolCallee(I)I", "review.Calls2#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") "review.Calls2#boolCallee(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") "review.Calls2#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#boolCallee(I)I") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#isPos(I)Z") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#boolCallee(I)I" (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#boolCallee(I)I" (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#boolCallee(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#boolCallee(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#boolCallee(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") "review.Calls2#boolCallee(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") "review.Calls2#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#boolCallee(I)I:0") "review.Calls2#boolCallee(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#boolCallee(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#coparity(I)Z"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#coparity(I)Z" "review.Calls2#parity(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#coparity(I)Z" "review.Calls2#coparity(I)Z" "review.Calls2#parity(I)Z"

achates_tv_active_leaf "active:review.Calls2#coparity(I)Z:0" ["review.Calls2#coparity(I)Z", "review.Calls2#parity(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") "review.Calls2#coparity(I)Z"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") "review.Calls2#parity(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#coparity(I)Z") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#parity(I)Z") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#coparity(I)Z" (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#coparity(I)Z" (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#coparity(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#coparity(I)Z"

achates_tv_route_record _root_.Ir.doc "review.Calls2#coparity(I)Z"

achates_tv_route_record _root_.Ir.doc "review.Calls2#parity(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") "review.Calls2#coparity(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") "review.Calls2#parity(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") "review.Calls2#coparity(I)Z"

achates_tv_words _root_.Ir.doc "review.Calls2#coparity(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#cyc1(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#cyc1(I)I" "review.Calls2#cyc2(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#cyc1(I)I" "review.Calls2#cyc1(I)I" "review.Calls2#cyc2(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#cyc2(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#cyc1(I)I" "review.Calls2#cyc2(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:review.Calls2#cyc1(I)I:0" ["java.lang.Math#abs(I)I", "review.Calls2#cyc1(I)I", "review.Calls2#cyc2(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "review.Calls2#cyc1(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "review.Calls2#cyc2(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#cyc1(I)I") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#cyc2(I)I") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#cyc1(I)I" (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#cyc1(I)I" (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#cyc1(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#cyc1(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#cyc1(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#cyc2(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "review.Calls2#cyc1(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "review.Calls2#cyc2(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "review.Calls2#cyc1(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#cyc1(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#cyc2(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#cyc2(I)I" "review.Calls2#cyc2(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#cyc2(I)I" "review.Calls2#cyc1(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#cyc2(I)I" "review.Calls2#cyc2(I)I" "review.Calls2#cyc1(I)I"

achates_tv_activation_included _root_.Ir.doc "review.Calls2#cyc2(I)I" (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#cyc2(I)I" (achates_tv_active% "active:review.Calls2#cyc1(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#cyc2(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#cyc2(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#cyc1(I)I:0") "review.Calls2#cyc2(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#cyc2(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#dropLong(J)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#dropLong(J)I" "review.Calls2#lg(J)J"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#dropLong(J)I" "review.Calls2#dropLong(J)I" "review.Calls2#lg(J)J"

achates_tv_active_leaf "active:review.Calls2#dropLong(J)I:0" ["review.Calls2#dropLong(J)I", "review.Calls2#lg(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") "review.Calls2#dropLong(J)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") "review.Calls2#lg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#dropLong(J)I") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#lg(J)J") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#dropLong(J)I" (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#dropLong(J)I" (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#dropLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#dropLong(J)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#dropLong(J)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#lg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") "review.Calls2#dropLong(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") "review.Calls2#lg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#dropLong(J)I:0") "review.Calls2#dropLong(J)I"

achates_tv_words _root_.Ir.doc "review.Calls2#dropLong(J)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#g(I)I"

achates_tv_active_leaf "active:review.Calls2#g(I)I:0" ["review.Calls2#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#g(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#g(I)I:0") "review.Calls2#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#g(I)I") (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#g(I)I:0") (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#g(I)I" (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#g(I)I" (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#g(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#g(I)I:0") "review.Calls2#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#g(I)I:0") (achates_tv_active% "active:review.Calls2#g(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#g(I)I:0") "review.Calls2#g(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#g(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#h(I)I"

achates_tv_active_leaf "active:review.Calls2#h(I)I:0" ["review.Calls2#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#h(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#h(I)I:0") "review.Calls2#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#h(I)I") (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#h(I)I:0") (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#h(I)I" (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#h(I)I" (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#h(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#h(I)I:0") "review.Calls2#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#h(I)I:0") (achates_tv_active% "active:review.Calls2#h(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#h(I)I:0") "review.Calls2#h(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#h(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#inCondition(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#inCondition(I)I" "review.Calls2#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#inCondition(I)I" "review.Calls2#inCondition(I)I" "review.Calls2#g(I)I"

achates_tv_active_leaf "active:review.Calls2#inCondition(I)I:0" ["review.Calls2#g(I)I", "review.Calls2#inCondition(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") "review.Calls2#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") "review.Calls2#inCondition(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#g(I)I") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#inCondition(I)I") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#inCondition(I)I" (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#inCondition(I)I" (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#inCondition(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#inCondition(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#inCondition(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") "review.Calls2#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") "review.Calls2#inCondition(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#inCondition(I)I:0") "review.Calls2#inCondition(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#inCondition(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#isPos(I)Z"

achates_tv_active_leaf "active:review.Calls2#isPos(I)Z:0" ["review.Calls2#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#isPos(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#isPos(I)Z:0") "review.Calls2#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#isPos(I)Z") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#isPos(I)Z" (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#isPos(I)Z" (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#isPos(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0") "review.Calls2#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#isPos(I)Z:0") "review.Calls2#isPos(I)Z"

achates_tv_words _root_.Ir.doc "review.Calls2#isPos(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#lg(J)J"

achates_tv_active_leaf "active:review.Calls2#lg(J)J:0" ["review.Calls2#lg(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#lg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#lg(J)J:0") "review.Calls2#lg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#lg(J)J") (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#lg(J)J:0") (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#lg(J)J" (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#lg(J)J" (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#lg(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#lg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#lg(J)J:0") "review.Calls2#lg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#lg(J)J:0") (achates_tv_active% "active:review.Calls2#lg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#lg(J)J:0") "review.Calls2#lg(J)J"

achates_tv_words _root_.Ir.doc "review.Calls2#lg(J)J"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#parity(I)Z"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#parity(I)Z" "review.Calls2#coparity(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#parity(I)Z" "review.Calls2#parity(I)Z" "review.Calls2#coparity(I)Z"

achates_tv_activation_included _root_.Ir.doc "review.Calls2#parity(I)Z" (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#parity(I)Z" (achates_tv_active% "active:review.Calls2#coparity(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#parity(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#parity(I)Z"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#coparity(I)Z:0") "review.Calls2#parity(I)Z"

achates_tv_words _root_.Ir.doc "review.Calls2#parity(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#rec(I)I"

achates_tv_active_leaf "active:review.Calls2#rec(I)I:0" ["review.Calls2#rec(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#rec(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#rec(I)I:0") "review.Calls2#rec(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#rec(I)I") (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#rec(I)I:0") (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#rec(I)I" (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#rec(I)I" (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#rec(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#rec(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#rec(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#rec(I)I:0") "review.Calls2#rec(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#rec(I)I:0") (achates_tv_active% "active:review.Calls2#rec(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#rec(I)I:0") "review.Calls2#rec(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#rec(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#two(II)I"

achates_tv_active_leaf "active:review.Calls2#two(II)I:0" ["review.Calls2#two(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#two(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#two(II)I:0") "review.Calls2#two(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#two(II)I") (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#two(II)I:0") (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#two(II)I" (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#two(II)I" (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#two(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#two(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#two(II)I:0") "review.Calls2#two(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#two(II)I:0") (achates_tv_active% "active:review.Calls2#two(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#two(II)I:0") "review.Calls2#two(II)I"

achates_tv_words _root_.Ir.doc "review.Calls2#two(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#useZ(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#useZ(I)I" "review.Calls2#zp(Z)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#useZ(I)I" "review.Calls2#useZ(I)I" "review.Calls2#zp(Z)I"

achates_tv_active_leaf "active:review.Calls2#useZ(I)I:0" ["review.Calls2#useZ(I)I", "review.Calls2#zp(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#useZ(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#useZ(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#useZ(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#useZ(I)I:0") "review.Calls2#useZ(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#useZ(I)I:0") "review.Calls2#zp(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#useZ(I)I") (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#zp(Z)I") (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#useZ(I)I:0") (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#useZ(I)I" (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#useZ(I)I" (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#useZ(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#useZ(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#useZ(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#zp(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#useZ(I)I:0") "review.Calls2#useZ(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#useZ(I)I:0") "review.Calls2#zp(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#useZ(I)I:0") (achates_tv_active% "active:review.Calls2#useZ(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#useZ(I)I:0") "review.Calls2#useZ(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#useZ(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#viaJdk(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#viaJdk(I)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#viaJdk(I)I" "review.Calls2#viaJdk(I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:review.Calls2#viaJdk(I)I:0" ["java.lang.Math#max(II)I", "review.Calls2#viaJdk(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") "review.Calls2#viaJdk(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#viaJdk(I)I") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#viaJdk(I)I" (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#viaJdk(I)I" (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#viaJdk(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#viaJdk(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#viaJdk(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") "review.Calls2#viaJdk(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaJdk(I)I:0") "review.Calls2#viaJdk(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#viaJdk(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#viaVia(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls2#viaVia(I)I" "review.Calls2#viaJdk(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#viaVia(I)I" "review.Calls2#viaVia(I)I" "review.Calls2#viaJdk(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls2#viaVia(I)I" "review.Calls2#viaJdk(I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:review.Calls2#viaVia(I)I:0" ["java.lang.Math#max(II)I", "review.Calls2#viaJdk(I)I", "review.Calls2#viaVia(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") "review.Calls2#viaJdk(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") "review.Calls2#viaVia(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#viaJdk(I)I") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#viaVia(I)I") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#viaVia(I)I" (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#viaVia(I)I" (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#viaVia(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#viaVia(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls2#viaVia(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") "review.Calls2#viaJdk(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") "review.Calls2#viaVia(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#viaVia(I)I:0") "review.Calls2#viaVia(I)I"

achates_tv_words _root_.Ir.doc "review.Calls2#viaVia(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls2#zp(Z)I"

achates_tv_active_leaf "active:review.Calls2#zp(Z)I:0" ["review.Calls2#zp(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls2#zp(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls2#zp(Z)I:0") "review.Calls2#zp(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls2#zp(Z)I") (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#zp(Z)I:0") (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls2#zp(Z)I" (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls2#zp(Z)I" (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls2#zp(Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls2#zp(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#zp(Z)I:0") "review.Calls2#zp(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#zp(Z)I:0") (achates_tv_active% "active:review.Calls2#zp(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls2#zp(Z)I:0") "review.Calls2#zp(Z)I"

achates_tv_words _root_.Ir.doc "review.Calls2#zp(Z)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.coparity "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.parity "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2 "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc1 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.cyc2 "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.inCondition.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Calls2.inCondition.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.inCondition.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.rec "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Calls2.rec
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls2.rec

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method5") _root_.review.Calls2.coparity "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method6") _root_.review.Calls2.cyc1 "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method7") _root_.review.Calls2.cyc2 "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method15") _root_.review.Calls2.parity "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method16") _root_.review.Calls2.rec "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#argOrder(II)I" _root_.review.Calls2.argOrder

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#argStore(I)I" _root_.review.Calls2.argStore

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#asSelector(I)I" _root_.review.Calls2.asSelector

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#boolCallee(I)I" _root_.review.Calls2.boolCallee

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#coparity(I)Z" _root_.review.Calls2.coparity

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#cyc1(I)I" _root_.review.Calls2.cyc1

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#cyc2(I)I" _root_.review.Calls2.cyc2

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#dropLong(J)I" _root_.review.Calls2.dropLong

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#g(I)I" _root_.review.Calls2.g

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#h(I)I" _root_.review.Calls2.h

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#inCondition(I)I" _root_.review.Calls2.inCondition

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#isPos(I)Z" _root_.review.Calls2.isPos

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#lg(J)J" _root_.review.Calls2.lg

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#parity(I)Z" _root_.review.Calls2.parity

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#rec(I)I" _root_.review.Calls2.rec

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#two(II)I" _root_.review.Calls2.two

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#useZ(I)I" _root_.review.Calls2.useZ

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#viaJdk(I)I" _root_.review.Calls2.viaJdk

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#viaVia(I)I" _root_.review.Calls2.viaVia

achates_tv_scalar_entry _root_.Ir.doc "review.Calls2#zp(Z)I" _root_.review.Calls2.zp

-- tv-method: "review.Calls2#h(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.h.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#h(I)I" _root_.review.Calls2.h [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#g(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.g.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#g(I)I" _root_.review.Calls2.g [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#two(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.two.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#two(II)I" _root_.review.Calls2.two [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#argOrder(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.argOrder.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#argOrder(II)I" _root_.review.Calls2.argOrder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#argStore(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.argStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#argStore(I)I" _root_.review.Calls2.argStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#asSelector(I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Calls2.asSelector.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#asSelector(I)I" _root_.review.Calls2.asSelector [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#isPos(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Calls2.isPos.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#isPos(I)Z" _root_.review.Calls2.isPos [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#boolCallee(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,expr.unop,op.icmpeq,op.icmpne,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.boolCallee.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#boolCallee(I)I" _root_.review.Calls2.boolCallee [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#coparity(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Calls2.coparity.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#coparity(I)Z" _root_.review.Calls2.coparity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#parity(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Calls2.parity.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#parity(I)Z" _root_.review.Calls2.parity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#cyc1(I)I" _root_.review.Calls2.cyc1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#cyc1(I)I" _root_.review.Calls2.cyc1 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls2#cyc1(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.cyc1.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#cyc1(I)I" _root_.review.Calls2.cyc1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#cyc2(I)I" _root_.review.Calls2.cyc2 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#cyc2(I)I" _root_.review.Calls2.cyc2 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls2#cyc2(I)I"
-- tv-kinds: call.jdk,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.cyc2.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#cyc2(I)I" _root_.review.Calls2.cyc2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#lg(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem review.Calls2.lg.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#lg(J)J" _root_.review.Calls2.lg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#dropLong(J)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.l2i,place.local,stmt.call,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Calls2.dropLong.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#dropLong(J)I" _root_.review.Calls2.dropLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#inCondition(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.inCondition.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#inCondition(I)I" _root_.review.Calls2.inCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#rec(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.rec.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#rec(I)I" _root_.review.Calls2.rec [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#zp(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Calls2.zp.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#zp(Z)I" _root_.review.Calls2.zp [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls2#useZ(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.useZ.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#useZ(I)I" _root_.review.Calls2.useZ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#viaJdk(I)I" _root_.review.Calls2.viaJdk _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#viaJdk(I)I" _root_.review.Calls2.viaJdk _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls2#viaJdk(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.viaJdk.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#viaJdk(I)I" _root_.review.Calls2.viaJdk [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#viaVia(I)I" _root_.review.Calls2.viaVia _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls2#viaVia(I)I" _root_.review.Calls2.viaVia _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls2#viaVia(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls2.viaVia.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls2#viaVia(I)I" _root_.review.Calls2.viaVia [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
