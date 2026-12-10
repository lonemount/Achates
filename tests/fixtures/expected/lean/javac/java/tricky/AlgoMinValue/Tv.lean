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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 23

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#absInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#absLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#absManual(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#negInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#negLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#shl(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#shr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#ushr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absManual(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#negInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#negLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#shl(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#shr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#ushr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I" "tricky.AlgoMinValue#absInt(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#absInt(I)I:0" ["java.lang.Math#abs(I)I", "tricky.AlgoMinValue#absInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") "tricky.AlgoMinValue#absInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") "tricky.AlgoMinValue#absInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absInt(I)I:0") "tricky.AlgoMinValue#absInt(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I" "tricky.AlgoMinValue#absIsNegative(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#absIsNegative(I)I:0" ["java.lang.Math#abs(I)I", "tricky.AlgoMinValue#absIsNegative(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegative(I)I:0") "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I" "tricky.AlgoMinValue#absIsNegativeLong(J)I" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0" ["java.lang.Math#abs(J)J", "tricky.AlgoMinValue#absIsNegativeLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I" (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I" (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absIsNegativeLong(J)I:0") "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J" "tricky.AlgoMinValue#absLong(J)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#absLong(J)J:0" ["java.lang.Math#abs(J)J", "tricky.AlgoMinValue#absLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") "tricky.AlgoMinValue#absLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") "tricky.AlgoMinValue#absLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absLong(J)J:0") "tricky.AlgoMinValue#absLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#absManual(I)I:0" ["tricky.AlgoMinValue#absManual(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0") "tricky.AlgoMinValue#absManual(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0") "tricky.AlgoMinValue#absManual(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#absManual(I)I:0") "tricky.AlgoMinValue#absManual(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#div(II)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#div(II)I:0" ["tricky.AlgoMinValue#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0") "tricky.AlgoMinValue#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#div(II)I") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#div(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#div(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#div(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0") "tricky.AlgoMinValue#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#div(II)I:0") "tricky.AlgoMinValue#div(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#div(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#divLong(JJ)J:0" ["tricky.AlgoMinValue#divLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0") "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J" (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J" (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0") "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divLong(JJ)J:0") "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#divMinusOne(I)I:0" ["tricky.AlgoMinValue#divMinusOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0") "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0") "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOne(I)I:0") "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0" ["tricky.AlgoMinValue#divMinusOneLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0") "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0") "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divMinusOneLong(J)J:0") "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#divRemCheck(II)I:0" ["tricky.AlgoMinValue#divRemCheck(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0") "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0") "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#divRemCheck(II)I:0") "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#negInt(I)I:0" ["tricky.AlgoMinValue#negInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0") "tricky.AlgoMinValue#negInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0") "tricky.AlgoMinValue#negInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negInt(I)I:0") "tricky.AlgoMinValue#negInt(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#negLong(J)J:0" ["tricky.AlgoMinValue#negLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0") "tricky.AlgoMinValue#negLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0") "tricky.AlgoMinValue#negLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negLong(J)J:0") "tricky.AlgoMinValue#negLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#negNegSame(I)I:0" ["tricky.AlgoMinValue#negNegSame(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0") "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0") "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#negNegSame(I)I:0") "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#rem(II)I:0" ["tricky.AlgoMinValue#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0") "tricky.AlgoMinValue#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0") "tricky.AlgoMinValue#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#rem(II)I:0") "tricky.AlgoMinValue#rem(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#remLong(JJ)J:0" ["tricky.AlgoMinValue#remLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0") "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J" (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J" (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0") "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#remLong(JJ)J:0") "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#shl(II)I:0" ["tricky.AlgoMinValue#shl(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0") "tricky.AlgoMinValue#shl(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0") "tricky.AlgoMinValue#shl(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shl(II)I:0") "tricky.AlgoMinValue#shl(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#shlByLong(JJ)J:0" ["tricky.AlgoMinValue#shlByLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0") "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J" (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J" (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0") "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlByLong(JJ)J:0") "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#shlLong(JI)J:0" ["tricky.AlgoMinValue#shlLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0") "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J" (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J" (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0") "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlLong(JI)J:0") "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#shlWide(I)I:0" ["tricky.AlgoMinValue#shlWide(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0") "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I" (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0") "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shlWide(I)I:0") "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#shr(II)I:0" ["tricky.AlgoMinValue#shr(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0") "tricky.AlgoMinValue#shr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0") "tricky.AlgoMinValue#shr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shr(II)I:0") "tricky.AlgoMinValue#shr(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#shrLong(JI)J:0" ["tricky.AlgoMinValue#shrLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0") "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J" (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J" (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0") "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#shrLong(JI)J:0") "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I"

achates_tv_active_leaf "active:tricky.AlgoMinValue#ushr(II)I:0" ["tricky.AlgoMinValue#ushr(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0") "tricky.AlgoMinValue#ushr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I" (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0") "tricky.AlgoMinValue#ushr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushr(II)I:0") "tricky.AlgoMinValue#ushr(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#ushrLong(JI)J:0" ["tricky.AlgoMinValue#ushrLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0") "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J" (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J" (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0") "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrLong(JI)J:0") "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_active_leaf "active:tricky.AlgoMinValue#ushrWide(J)J:0" ["tricky.AlgoMinValue#ushrWide(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0") "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J" (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0") "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoMinValue#ushrWide(J)J:0") "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I" _root_.tricky.AlgoMinValue.absInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I" _root_.tricky.AlgoMinValue.absIsNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I" _root_.tricky.AlgoMinValue.absIsNegativeLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J" _root_.tricky.AlgoMinValue.absLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I" _root_.tricky.AlgoMinValue.absManual

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#div(II)I" _root_.tricky.AlgoMinValue.div

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J" _root_.tricky.AlgoMinValue.divLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I" _root_.tricky.AlgoMinValue.divMinusOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J" _root_.tricky.AlgoMinValue.divMinusOneLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I" _root_.tricky.AlgoMinValue.divRemCheck

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I" _root_.tricky.AlgoMinValue.negInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J" _root_.tricky.AlgoMinValue.negLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I" _root_.tricky.AlgoMinValue.negNegSame

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I" _root_.tricky.AlgoMinValue.rem

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J" _root_.tricky.AlgoMinValue.remLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I" _root_.tricky.AlgoMinValue.shl

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J" _root_.tricky.AlgoMinValue.shlByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J" _root_.tricky.AlgoMinValue.shlLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I" _root_.tricky.AlgoMinValue.shlWide

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I" _root_.tricky.AlgoMinValue.shr

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J" _root_.tricky.AlgoMinValue.shrLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I" _root_.tricky.AlgoMinValue.ushr

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J" _root_.tricky.AlgoMinValue.ushrLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J" _root_.tricky.AlgoMinValue.ushrWide

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absInt(I)I" _root_.tricky.AlgoMinValue.absInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absInt(I)I" _root_.tricky.AlgoMinValue.absInt _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoMinValue#absInt(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.absInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#absInt(I)I" _root_.tricky.AlgoMinValue.absInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absIsNegative(I)I" _root_.tricky.AlgoMinValue.absIsNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absIsNegative(I)I" _root_.tricky.AlgoMinValue.absIsNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoMinValue#absIsNegative(I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.absIsNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#absIsNegative(I)I" _root_.tricky.AlgoMinValue.absIsNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absIsNegativeLong(J)I" _root_.tricky.AlgoMinValue.absIsNegativeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absIsNegativeLong(J)I" _root_.tricky.AlgoMinValue.absIsNegativeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoMinValue#absIsNegativeLong(J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.absIsNegativeLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#absIsNegativeLong(J)I" _root_.tricky.AlgoMinValue.absIsNegativeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absLong(J)J" _root_.tricky.AlgoMinValue.absLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoMinValue#absLong(J)J" _root_.tricky.AlgoMinValue.absLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoMinValue#absLong(J)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.absLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#absLong(J)J" _root_.tricky.AlgoMinValue.absLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#absManual(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.absManual.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#absManual(I)I" _root_.tricky.AlgoMinValue.absManual [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.div.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#div(II)I" _root_.tricky.AlgoMinValue.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#divLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.divLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#divLong(JJ)J" _root_.tricky.AlgoMinValue.divLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#divMinusOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.divMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#divMinusOne(I)I" _root_.tricky.AlgoMinValue.divMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#divMinusOneLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.divMinusOneLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#divMinusOneLong(J)J" _root_.tricky.AlgoMinValue.divMinusOneLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#divRemCheck(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.imul,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.divRemCheck.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#divRemCheck(II)I" _root_.tricky.AlgoMinValue.divRemCheck [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#negInt(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.negInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#negInt(I)I" _root_.tricky.AlgoMinValue.negInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#negLong(J)J"
-- tv-kinds: expr.load,expr.unop,op.lneg,place.local,stmt.return,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.negLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#negLong(J)J" _root_.tricky.AlgoMinValue.negLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#negNegSame(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpne,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.negNegSame.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#negNegSame(I)I" _root_.tricky.AlgoMinValue.negNegSame [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#rem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.rem.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#rem(II)I" _root_.tricky.AlgoMinValue.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#remLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.remLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#remLong(JJ)J" _root_.tricky.AlgoMinValue.remLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#shl(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.shl.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#shl(II)I" _root_.tricky.AlgoMinValue.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#shlByLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lshl,place.local,stmt.return,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.shlByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#shlByLong(JJ)J" _root_.tricky.AlgoMinValue.shlByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#shlLong(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.shlLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#shlLong(JI)J" _root_.tricky.AlgoMinValue.shlLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#shlWide(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.shlWide.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#shlWide(I)I" _root_.tricky.AlgoMinValue.shlWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#shr(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.shr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#shr(II)I" _root_.tricky.AlgoMinValue.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#shrLong(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.shrLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#shrLong(JI)J" _root_.tricky.AlgoMinValue.shrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#ushr(II)I"
-- tv-kinds: expr.binop,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoMinValue.ushr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#ushr(II)I" _root_.tricky.AlgoMinValue.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#ushrLong(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.ushrLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#ushrLong(JI)J" _root_.tricky.AlgoMinValue.ushrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoMinValue#ushrWide(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoMinValue.ushrWide.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoMinValue#ushrWide(J)J" _root_.tricky.AlgoMinValue.ushrWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
